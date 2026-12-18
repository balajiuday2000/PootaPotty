//
//  ContentView.swift
//  PootaPotty
//
//  Created by Balaji Udayakumar on 12/17/26.
//

import Account
import SwiftUI

struct RootView: View {
    let accountStore: AccountStore

    var body: some View {
        switch accountStore.accountState {
        case .loading:
            ProgressView()
        case .signedIn(_):
            AccountView(accountStore: accountStore)
        case .signedOut:
            SignInUpView(accountStore: accountStore)
        }
    }
}
