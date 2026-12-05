import CloudKit
import UIKit

/// iCloud's silent pushes that the private database changed, from the
/// subscription `CloudKitStore.watch` saves: each has the core ask iCloud
/// again and sync at once, instead of at the minute's sync.
final class CloudNotices: NSObject, UIApplicationDelegate {
    /// The core, once made (AppModel).
    static weak var core: Shellwing?

    func application(
        _ application: UIApplication,
        didReceiveRemoteNotification userInfo: [AnyHashable: Any]
    ) async -> UIBackgroundFetchResult {
        guard let note = CKNotification(fromRemoteNotificationDictionary: userInfo),
              note.subscriptionID == CloudKitStore.subscriptionId
        else { return .noData }
        icloudChanged()
        guard let core = Self.core else { return .noData }
        // In the background iOS gives the app about 30 seconds.
        let synced = await Task.detached { core.syncAndWait(seconds: 25) }.value
        return synced ? .newData : .failed
    }
}
