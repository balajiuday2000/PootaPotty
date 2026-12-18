//
//  PootaPottyApp.swift
//  PootaPotty
//
//  Created by Balaji Udayakumar on 12/17/26.
//

import Account
import SwiftUI

@main
struct PootaPottyApp: App {
    @State private var accountStore: AccountStore = AccountStore(
        url: AppConfiguration.supabaseURL,
        key: AppConfiguration.supabasePublishableKey
    )

    var body: some Scene {
        WindowGroup {
            RootView(accountStore: accountStore)
        }
    }
}
