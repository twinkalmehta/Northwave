//
//  LoginViewModel.swift
//  Northwave
//
//  Created by Twinkle Mehta on 2026-12-12.
//

import Foundation
import SwiftUI
import Observation

@MainActor
@Observable
final class LoginViewModel {

    // MARK: - Form State

    var email = ""
    var password = ""
    var showPassword = false
    var rememberMe = true

    // MARK: - Login Action

    var onLogin: (String, String) -> Void = { email, password in
        print("Login tapped: \(email)")
    }

    func login() {
        guard !email.isEmpty, !password.isEmpty else {
            return
        }

        onLogin(email, password)
    }
}
