package com.hivepaas.shellwing

import android.accounts.Account
import android.app.PendingIntent
import android.content.Context
import android.content.Intent
import com.google.android.gms.auth.api.identity.AuthorizationRequest
import com.google.android.gms.auth.api.identity.AuthorizationResult
import com.google.android.gms.auth.api.identity.ClearTokenRequest
import com.google.android.gms.auth.api.identity.Identity
import com.google.android.gms.auth.api.identity.RevokeAccessRequest
import com.google.android.gms.common.api.Scope
import com.google.android.gms.tasks.Tasks
import com.hivepaas.shellwing.core.GoogleTokens
import com.hivepaas.shellwing.core.MobileException
import java.util.concurrent.TimeUnit

/**
 * Google Drive on Android (docs/design/sync.md, Google Drive): signing in
 * is Google Play services' AuthorizationClient, which gives access tokens,
 * not a refresh token. The core asks for one whenever it needs one
 * ([Tokens]); once allowed, it answers without showing anything, the app in
 * the background too.
 */
object GoogleDrive {
    /** The only scope asked for: the app's own hidden folder. */
    const val SCOPE = "https://www.googleapis.com/auth/drive.appdata"

    /** `account`: the place's, so that a phone with several never asks which. */
    fun request(account: String? = null): AuthorizationRequest {
        val b = AuthorizationRequest.builder().setRequestedScopes(listOf(Scope(SCOPE)))
        if (!account.isNullOrEmpty()) b.setAccount(Account(account, "com.google"))
        return b.build()
    }

    /** What signing in on screen came to. */
    sealed interface Answer {
        data class Token(val token: String) : Answer
        /** The account chooser and the consent screen, to show. */
        data class Ask(val intent: PendingIntent) : Answer
    }

    fun answer(r: AuthorizationResult): Answer {
        if (r.hasResolution()) return Answer.Ask(r.pendingIntent!!)
        if (r.grantedScopes.none { it == SCOPE }) throw notAllowed()
        return Answer.Token(r.accessToken ?: throw notAllowed())
    }

    /** Asks, on screen: a token at once if allowed before, else what to show. */
    fun signIn(context: Context, onAnswer: (Answer) -> Unit, onFailed: (Exception) -> Unit) {
        Identity.getAuthorizationClient(context).authorize(request())
            .addOnSuccessListener { r ->
                try {
                    onAnswer(answer(r))
                } catch (e: Exception) {
                    onFailed(e)
                }
            }
            .addOnFailureListener(onFailed)
    }

    /** The token the consent screen gave. */
    fun fromIntent(context: Context, data: Intent?): String {
        val r = Identity.getAuthorizationClient(context).getAuthorizationResultFromIntent(data)
        return (answer(r) as? Answer.Token)?.token ?: throw notAllowed()
    }

    private fun notAllowed() = MobileException.Failed(
        tr("shellwing was not allowed its folder in Google Drive: sign in again and leave its box ticked"),
    )

    /**
     * Takes back what this phone was allowed, on stopping sync: its tokens
     * stop working. Unreachable, it stays allowed (Google Account › Security
     * takes it back); syncing stops all the same.
     */
    fun revoke(context: Context, account: String) {
        if (account.isEmpty()) return
        val request = RevokeAccessRequest.builder()
            .setAccount(Account(account, "com.google"))
            .setScopes(listOf(Scope(SCOPE)))
            .build()
        Identity.getAuthorizationClient(context).revokeAccess(request)
    }

    /** The core's tokens, asked without the screen. */
    class Tokens(context: Context) : GoogleTokens {
        private val app = context.applicationContext
        /** The token last given: Drive refusing it, it is cleared, not given again. */
        @Volatile private var last: String? = null

        override fun accessToken(account: String, again: Boolean): String {
            val client = Identity.getAuthorizationClient(app)
            val refused = last
            if (again && refused != null) {
                runCatching {
                    Tasks.await(client.clearToken(ClearTokenRequest.builder().setToken(refused).build()), 20, TimeUnit.SECONDS)
                }
            }
            val r = try {
                Tasks.await(client.authorize(request(account)), 30, TimeUnit.SECONDS)
            } catch (e: Exception) {
                throw MobileException.Failed(tr("Google did not give a token: {e}", "e" to e.said()))
            }
            if (r.hasResolution()) {
                throw MobileException.Failed(tr("Google wants you to sign in again: Settings › Sync"))
            }
            return (r.accessToken ?: throw notAllowed()).also { last = it }
        }
    }
}
