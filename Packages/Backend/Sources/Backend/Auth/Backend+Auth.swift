//
//  Backend+Auth.swift
//  Backend
//
//  Created by Balaji Udayakumar on 12/18/26.
//

import Foundation
import Supabase

extension Backend {
    public var userChanges: AsyncStream<BackendUser?> {
        AsyncStream { continuation in
            let task = Task {
                for await (_, session) in client.auth.authStateChanges {
                    continuation.yield(session.map {
                        BackendUser(id: $0.user.id, email: $0.user.email)
                    })
                }
                continuation.finish()
            }
            continuation.onTermination = { _ in task.cancel() }
        }
    }

    public func signIn(email: String, password: String) async throws(BackendError) {
        do {
            _ = try await client.auth.signIn(email: email, password: password)
        } catch {
            throw BackendError(error)
        }
    }

    public func signUp(email: String, password: String) async throws(BackendError) {
        do {
            _ = try await client.auth.signUp(email: email, password: password)
        } catch {
            throw BackendError(error)
        }
    }

    public func signOut() async throws(BackendError) {
        do {
            try await client.auth.signOut()
        } catch {
            throw BackendError(error)
        }
    }
}
