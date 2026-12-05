import CloudKit
import Foundation
import UIKit

/// The vault's place in the person's iCloud: the app's zone in its CloudKit
/// private database, as the core asks for it (crates/remote/src/icloud.rs).
/// The core calls from its sync thread and waits: each call blocks until
/// CloudKit answers, so never from the main thread.
///
/// A record per file of the engine's, named by its path; its bytes in
/// `data`, or past what a record holds in `asset`. A save over a record is
/// conditional on the version the core saw (its archived system fields), a
/// new one on there being none: CloudKit refuses either with
/// `serverRecordChanged` when another device saved first.
final class CloudKitStore: ICloudStore, @unchecked Sendable {
    static let containerId = "iCloud.com.hivepaas.shellwing"
    /// The private database's subscription: a silent push when anything in
    /// it changes (CloudNotices).
    static let subscriptionId = "shellwing-changes"
    private static let recordType = "File"
    /// A record holds about 1 MB in all: past this, the file is an asset.
    private static let inlineLimit = 700_000

    private let container = CKContainer(identifier: containerId)
    private var db: CKDatabase { container.privateCloudDatabase }
    private let zone = CKRecordZone.ID(zoneName: "shellwing", ownerName: CKCurrentUserDefaultName)

    private func id(_ name: String) -> CKRecord.ID { CKRecord.ID(recordName: name, zoneID: zone) }

    // MARK: ICloudStore

    func account() throws -> String {
        try wait {
            let status = try await self.container.accountStatus()
            guard status == .available else { throw Self.signedOut(status) }
            return try await self.container.userRecordID().recordName
        }
    }

    func changes(token: Data?) throws -> CloudChanges? {
        let since = token.flatMap {
            try? NSKeyedUnarchiver.unarchivedObject(ofClass: CKServerChangeToken.self, from: $0)
        }
        return try wait {
            do {
                let r = try await self.retrying {
                    try await self.db.recordZoneChanges(inZoneWith: self.zone, since: since)
                }
                var changed: [CloudFile] = []
                for (_, result) in r.modificationResultsByID {
                    let record = try result.get().record
                    changed.append(CloudFile(
                        name: record.recordID.recordName,
                        version: Self.version(of: record),
                        data: try Self.bytes(of: record)
                    ))
                }
                return CloudChanges(
                    changed: changed,
                    deleted: r.deletions.map(\.recordID.recordName),
                    token: try NSKeyedArchiver.archivedData(withRootObject: r.changeToken, requiringSecureCoding: true),
                    more: r.moreComing
                )
            } catch let e as CKError where e.code == .changeTokenExpired {
                return nil
            } catch let e as CKError where e.code == .zoneNotFound {
                // No zone yet: nothing there. One that went (iCloud's data
                // reset) is asked about from nothing.
                if since != nil { return nil }
                return CloudChanges(changed: [], deleted: [], token: Data(), more: false)
            }
        }
    }

    func save(name: String, data: Data, expect: CloudExpect) throws -> CloudSaved {
        try wait {
            let record: CKRecord
            switch expect {
            case .version(let version):
                record = try Self.record(from: version.fields)
            case .any, .absent:
                record = CKRecord(recordType: Self.recordType, recordID: self.id(name))
            }
            let policy: CKModifyRecordsOperation.RecordSavePolicy = expect == .any ? .allKeys : .ifServerRecordUnchanged
            do {
                return .done(version: try await self.saving(record, data, policy))
            } catch let e as CKError where e.code == .serverRecordChanged {
                guard expect == .any, let theirs = e.serverRecord else { return .changed }
                // Written over whatever is there: over theirs, then.
                return .done(version: try await self.saving(theirs, data, .ifServerRecordUnchanged))
            }
        }
    }

    func saveAll(files: [CloudSave]) throws -> [CloudSaved] {
        var answers = [CloudSaved?](repeating: nil, count: files.count)
        // Written over whatever is there (none in a sync): on its own.
        for (i, f) in files.enumerated() where f.expect == .any {
            answers[i] = try save(name: f.name, data: f.data, expect: f.expect)
        }
        let batched = files.indices.filter { files[$0].expect != .any }
        if !batched.isEmpty {
            let these = batched.map { files[$0] }
            let saved = try wait { try await self.savingAll(these) }
            for (i, s) in zip(batched, saved) { answers[i] = s }
        }
        return answers.map { $0! }
    }

    func delete(name: String) throws {
        try wait {
            do {
                _ = try await self.retrying { try await self.db.deleteRecord(withID: self.id(name)) }
            } catch let e as CKError where e.code == .unknownItem || e.code == .zoneNotFound {
                // Gone already.
            }
        }
    }

    func watch() throws {
        try wait {
            let subscription = CKDatabaseSubscription(subscriptionID: Self.subscriptionId)
            let info = CKSubscription.NotificationInfo()
            // Silent: it wakes the app, and shows nothing.
            info.shouldSendContentAvailable = true
            subscription.notificationInfo = info
            _ = try await self.retrying { try await self.db.save(subscription) }
        }
        DispatchQueue.main.async { UIApplication.shared.registerForRemoteNotifications() }
    }

    // MARK: CloudKit

    /// Saves `record` holding `data`, making the zone first if there is
    /// none: its new version.
    private func saving(
        _ record: CKRecord,
        _ data: Data,
        _ policy: CKModifyRecordsOperation.RecordSavePolicy
    ) async throws -> CloudVersion {
        let asset = try Self.fill(record, data)
        defer { if let asset { try? FileManager.default.removeItem(at: asset) } }
        let save = {
            let (saved, _) = try await self.db.modifyRecords(
                saving: [record], deleting: [], savePolicy: policy, atomically: false
            )
            guard let result = saved[record.recordID] else { throw CKError(.internalError) }
            return Self.version(of: try result.get())
        }
        do {
            return try await retrying(save)
        } catch let e as CKError where e.code == .zoneNotFound {
            _ = try await db.modifyRecordZones(saving: [CKRecordZone(zoneID: zone)], deleting: [])
            return try await retrying(save)
        }
    }

    /// New records and saves over a version, in one request, each answered
    /// apart; the zone made first if there is none.
    private func savingAll(_ files: [CloudSave]) async throws -> [CloudSaved] {
        var assets: [URL] = []
        defer { for url in assets { try? FileManager.default.removeItem(at: url) } }
        var records: [CKRecord] = []
        for f in files {
            let record: CKRecord
            if case .version(let version) = f.expect {
                record = try Self.record(from: version.fields)
            } else {
                record = CKRecord(recordType: Self.recordType, recordID: id(f.name))
            }
            if let url = try Self.fill(record, f.data) { assets.append(url) }
            records.append(record)
        }
        var answers = [CloudSaved?](repeating: nil, count: files.count)
        var todo = Array(records.indices)
        var zoneMade = false
        while !todo.isEmpty {
            let these = todo.map { records[$0] }
            let (saved, _) = try await retrying {
                try await self.db.modifyRecords(
                    saving: these, deleting: [], savePolicy: .ifServerRecordUnchanged, atomically: false
                )
            }
            var again: [Int] = []
            for i in todo {
                guard let result = saved[records[i].recordID] else { throw CKError(.internalError) }
                switch result {
                case .success(let record):
                    answers[i] = .done(version: Self.version(of: record))
                case .failure(let e as CKError) where e.code == .serverRecordChanged:
                    answers[i] = .changed
                case .failure(let e as CKError) where e.code == .zoneNotFound && !zoneMade:
                    again.append(i)
                case .failure(let e):
                    throw e
                }
            }
            if !again.isEmpty {
                _ = try await db.modifyRecordZones(saving: [CKRecordZone(zoneID: zone)], deleting: [])
                zoneMade = true
            }
            todo = again
        }
        return answers.map { $0! }
    }

    /// Puts `data` in `record`: its bytes, or past what a record holds an
    /// asset of a file written for it, to remove once saved.
    private static func fill(_ record: CKRecord, _ data: Data) throws -> URL? {
        if data.count > inlineLimit {
            let url = FileManager.default.temporaryDirectory.appendingPathComponent("cloudkit-\(UUID().uuidString)")
            try data.write(to: url)
            record["asset"] = CKAsset(fileURL: url)
            record["data"] = nil
            return url
        }
        record["data"] = data
        record["asset"] = nil
        return nil
    }

    /// Asks again after what CloudKit says to wait, while it is busy or
    /// the network comes and goes: three times at most.
    private func retrying<T>(_ work: () async throws -> T) async throws -> T {
        var tries = 0
        while true {
            do {
                return try await work()
            } catch let e as CKError where tries < 3 && Self.passing(e) {
                tries += 1
                let seconds = e.retryAfterSeconds ?? Double(tries)
                try await Task.sleep(nanoseconds: UInt64(seconds * 1_000_000_000))
            }
        }
    }

    private static func passing(_ e: CKError) -> Bool {
        [.networkFailure, .networkUnavailable, .serviceUnavailable, .requestRateLimited, .zoneBusy]
            .contains(e.code)
    }

    private static func version(of record: CKRecord) -> CloudVersion {
        let coder = NSKeyedArchiver(requiringSecureCoding: true)
        record.encodeSystemFields(with: coder)
        coder.finishEncoding()
        return CloudVersion(tag: record.recordChangeTag ?? "", fields: coder.encodedData)
    }

    private static func record(from fields: Data) throws -> CKRecord {
        let coder = try NSKeyedUnarchiver(forReadingFrom: fields)
        coder.requiresSecureCoding = true
        defer { coder.finishDecoding() }
        guard let record = CKRecord(coder: coder) else {
            throw MobileError.Failed("a sync record's version could not be read")
        }
        return record
    }

    private static func bytes(of record: CKRecord) throws -> Data {
        if let data = record["data"] as? Data { return data }
        if let url = (record["asset"] as? CKAsset)?.fileURL { return try Data(contentsOf: url) }
        return Data()
    }

    private static func signedOut(_ status: CKAccountStatus) -> MobileError {
        switch status {
        case .restricted:
            return .Failed(tr("iCloud is restricted on this device."))
        case .temporarilyUnavailable:
            return .Failed(tr("iCloud is not available right now: check that you are signed in, in the Settings app."))
        default:
            return .Failed(tr("This device is not signed in to iCloud: sign in in the Settings app, then try again."))
        }
    }

    /// Runs `work` and waits for it on this (the core's) thread. CloudKit's
    /// errors go to the core as their messages.
    private func wait<T>(_ work: @escaping () async throws -> T) throws -> T {
        let box = ResultBox<T>()
        let done = DispatchSemaphore(value: 0)
        Task.detached {
            do { box.result = .success(try await work()) } catch { box.result = .failure(error) }
            done.signal()
        }
        done.wait()
        switch box.result! {
        case .success(let v): return v
        case .failure(let e as MobileError): throw e
        case .failure(let e as CKError): throw MobileError.Failed(e.localizedDescription)
        case .failure(let e): throw MobileError.Failed("\(e)")
        }
    }
}

/// What a task gave, handed back to the thread that waited for it.
private final class ResultBox<T>: @unchecked Sendable {
    var result: Result<T, Error>?
}
