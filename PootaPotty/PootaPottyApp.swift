//
//  PootaPottyApp.swift
//  PootaPotty
//
//  Created by Balaji Udayakumar on 12/17/26.
//

import Account
import Backend
import SwiftUI

@main
struct PootaPottyApp: App {
    private let backend: Backend
    @State private var accountStore: AccountStore
    
    init() {
        self.backend = Backend(
            url: AppConfiguration.supabaseURL,
            key: AppConfiguration.supabasePublishableKey
        )
        self._accountStore = State(initialValue: AccountStore(backend: backend))
    }
    var body: some Scene {
        WindowGroup {
            ContentView()
        }
    }
}
