//
//  SignInUpView.swift
//  Account
//
//  Created by Balaji Udayakumar on 12/18/26.
//

import Backend
import Foundation
import SwiftUI

public struct SignInUpView: View {
    private enum Mode {
        case signIn
        case signUp
    }

    private enum Field {
        case email
        case password
    }

    private let accountStore: AccountStore
    
    @State private var mode: Mode = .signIn
    @State private var email: String = ""
    @State private var password: String = ""
    @State private var errorMessage: String?
    @State private var submitInProgress: Bool = false
    @FocusState private var focusedField: Field?

    public init(accountStore: AccountStore) {
        self.accountStore = accountStore
    }

    public var body: some View {
        NavigationStack {
            Form {
                Section {
                    TextField("Email", text: $email)
                        .keyboardType(.emailAddress)
                        .textContentType(.username)
                        .textInputAutocapitalization(.never)
                        .autocorrectionDisabled()
                        .focused($focusedField, equals: .email)
                        .submitLabel(.next)
                        .onSubmit {
                            focusedField = .password
                        }
                    
                    SecureField("Password", text: $password)
                        .textContentType(mode == .signIn ? .password : .newPassword)
                        .focused($focusedField, equals: .password)
                        .submitLabel(.go)
                        .onSubmit {
                            submit()
                        }
                }
                
                if let errorMessage {
                    Section {
                        Label(errorMessage, systemImage: "exclamationmark.triangle")
                            .foregroundStyle(.red)
                    }
                }

                Section {
                    Button {
                        submit()
                    } label: {
                        HStack {
                            Spacer()
                            if submitInProgress {
                                ProgressView()
                            } else {
                                Text(submitTitle).bold()
                                    .foregroundStyle(.black)
                            }
                            Spacer()
                        }
                    }
                    .disabled(!canSubmit)
                }
                
                Section {
                    Button(switchModeTitle) {
                        mode = mode == .signIn ? .signUp : .signIn
                    }
                    .foregroundStyle(.primary)
                    .frame(maxWidth: .infinity)
                }
            }
            .navigationTitle(submitTitle)
            .disabled(submitInProgress)
        }
    }
    
    private var canSubmit: Bool {
        email.contains("@") && password.count >= 6 && !submitInProgress
    }

    private var submitTitle: String {
        switch mode {
        case .signIn: String("Sign In")
        case .signUp: String("Create Account")
        }
    }
    private var switchModeTitle: String {
            switch mode {
            case .signIn: String("New here? Create an account")
            case .signUp: String("Already have an account? Sign in")
            }
        }

    private func submit() {
        guard !submitInProgress else { return }
        submitInProgress = true
        errorMessage = nil
        focusedField = nil
        Task {
            do throws(AccountError) {
                switch mode {
                case .signIn:
                   try await accountStore.signIn(email: email, password: password)
                case .signUp:
                    try await accountStore.signUp(email: email, password: password)
                }
            } catch {
                errorMessage = error.errorDescription
            }
            submitInProgress = false
        }
    }
}
