//
//  AppConfiguration.swift
//  PootaPotty
//
//  Created by Balaji Udayakumar on 12/17/26.
//

import Foundation

enum AppConfiguration {
    static var supabaseURL: URL {
        guard let host = Bundle.main.object(
            forInfoDictionaryKey: "SupabaseHost"
        ) as? String,
              !host.isEmpty,
              let url = URL(string: "https://\(host)") else {
            fatalError("SupabaseHost is not configured.")
        }
        
        return url
    }
    
    static var supabasePublishableKey: String {
        guard let key = Bundle.main.object(
            forInfoDictionaryKey: "SupabasePublishableKey"
        ) as? String,
              !key.isEmpty else {
            fatalError("SupabasePublishableKey is not configured.")
        }
        
        return key
    }
}
