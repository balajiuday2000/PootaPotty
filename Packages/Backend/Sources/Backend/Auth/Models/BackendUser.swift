//
//  BackendUser.swift
//  Backend
//
//  Created by Balaji Udayakumar on 12/18/26.
//

import Foundation

public struct BackendUser: Equatable, Sendable {
    public let id: UUID
    public let email: String?
    
    init(id: UUID, email: String?) {
        self.id = id
        self.email = email
    }
}
