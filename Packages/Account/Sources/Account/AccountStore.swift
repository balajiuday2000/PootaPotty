// The Swift Programming Language
// https://docs.swift.org/swift-book


import Backend
import Foundation

@MainActor
@Observable
public final class AccountStore {
    public enum AccountState: Equatable {
        case loading
        case signedOut
        case signedIn(Account)
    }
    
    public private(set) var accountState: AccountState = .loading
    private let backend: Backend
    
    @ObservationIgnored private var listener: Task<Void, Never>?
    
    public init(url: URL, key: String) {
        self.backend = Backend(url: url, key: key)
        listener = Task { [weak self, backend] in
            for await user in backend.userChanges {
                self?.update(with: user)
            }
        }
    }

    private func update(with user: BackendUser?) {
        if let user {
            accountState = .signedIn(Account(id: user.id, email: user.email))
        } else {
            accountState = .signedOut
        }
    }

    func signIn(email: String, password: String) async throws(AccountError) {
        do {
            try await backend.signIn(email: email, password: password)
        } catch {
            throw AccountError(error)
        }
    }

    func signUp(email: String, password: String) async throws(AccountError) {
        do {
            try await backend.signUp(email: email, password: password)
        } catch {
            throw AccountError(error)
        }
    }

    func signOut() async {
        try? await backend.signOut()
    }
}
