//
//  AccountView.swift
//  Account
//
//  Created by Balaji Udayakumar on 12/18/26.
//

import Foundation
import SwiftUI

public struct AccountView: View {
    private let accountStore: AccountStore
    @State private var isConfirmingSignOut = false

    public init(accountStore: AccountStore) {
        self.accountStore = accountStore
    }

    public var body: some View {
        NavigationStack {
            List {
                if case .signedIn(let account) = accountStore.accountState,
                   let email = account.email {
                    Section("Signed in as") {
                        Text(email)
                    }
                }
                
                Section {
                    Button(role: .destructive) {
                        isConfirmingSignOut = true
                    } label: {
                        Text("Sign Out")
                    }
                }
                .confirmationDialog(
                    "Sign out of this device?",
                    isPresented: $isConfirmingSignOut,
                    titleVisibility: .visible
                ) {
                    Button(role: .destructive) {
                        Task { await accountStore.signOut() }
                    } label: {
                        Text("Sign Out")
                    }
                }
            }
            .navigationTitle("Account")
        }
    }
}
