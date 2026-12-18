//
//  BackendError.swift
//  Backend
//
//  Created by Balaji Udayakumar on 12/18/26.
//

import Foundation
import Supabase

public enum BackendError: Equatable, Error, Sendable {
    case invalidCredentials
    case userAlreadyExists
    case weakPassword
    case network
    case unknown
}

extension BackendError {
    init(_ error: any Error) {
        if let authError = error as? AuthError {
            switch authError.errorCode {
            case .invalidCredentials: self = .invalidCredentials
            case .userAlreadyExists: self = .userAlreadyExists
            case .weakPassword: self = .weakPassword
            default: self = .unknown
            }
        } else if error is URLError {
            self = .network
        } else {
            self = .unknown
        }
    }
}
