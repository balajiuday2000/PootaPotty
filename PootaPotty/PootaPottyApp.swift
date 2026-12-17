//
//  PootaPottyApp.swift
//  PootaPotty
//
//  Created by Balaji Udayakumar on 12/17/26.
//

import Backend
import SwiftUI

@main
struct PootaPottyApp: App {
    private let backend: Backend
    
    init() {
        self.backend = Backend(
            url: AppConfiguration.supabaseURL,
            key: AppConfiguration.supabasePublishableKey
        )
    }
    var body: some Scene {
        WindowGroup {
            ContentView()
        }
    }
}
