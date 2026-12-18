//
//  AccountError.swift
//  Account
//
//  Created by Balaji Udayakumar on 12/18/26.
//

import Backend
import Foundation

public enum AccountError: LocalizedError, Equatable, Sendable {
    case invalidCredentials
    case userAlreadyExists
    case weakPassword
    case network
    case unknown

    init(_ error: BackendError) {
        switch error {
        case .invalidCredentials: self = .invalidCredentials
        case .userAlreadyExists: self = .userAlreadyExists
        case .weakPassword: self = .weakPassword
        case .network: self = .network
        case .unknown: self = .unknown
        }
    }

    public var errorDescription: String? {
        switch self {
        case .invalidCredentials:
            String("Incorrect email or password.")
        case .userAlreadyExists:
            String("An account with this email already exists.")
        case .weakPassword:
            String("Choose a longer password, at least 6 characters.")
        case .network:
            String("Couldn't connect. Check your internet connection and try again.")
        case .unknown:
            String("Something went wrong. Please try again.")
        }
    }
}
