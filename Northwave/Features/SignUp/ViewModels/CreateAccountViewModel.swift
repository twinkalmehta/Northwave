//
//  CreateAccountViewModel.swift
//  Northwave
//
//  Created by Twinkle Mehta on 2026-12-12.
//

import Foundation
import SwiftUI
import Combine

@MainActor
final class CreateAccountViewModel: ObservableObject {

    @Published var form = SignupForm()
    @Published var errorMessage: String?
    @Published var isLoading: Bool = false

    var isFormValid: Bool {
        !form.fullName.trimmingCharacters(in: .whitespaces).isEmpty &&
        isValidEmail(form.email) &&
        !form.mobileNumber.isEmpty &&
        form.password.count >= 8
    }

    func createAccount() {
        errorMessage = nil

        guard isFormValid else {
            errorMessage = "Please enter valid information in all fields."
            return
        }

        // Backend integration will be added later.
        print("Create account requested")
    }

    private func isValidEmail(_ email: String) -> Bool {
        let emailRegex =
            #"^[A-Z0-9a-z._%+-]+@[A-Za-z0-9.-]+\.[A-Za-z]{2,}$"#

        return email.range(
            of: emailRegex,
            options: .regularExpression
        ) != nil
    }
}
