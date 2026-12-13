//
//  AppTextField.swift
//  Northwave
//
//  Created by Twinkle Mehta on 2026-12-12.
//

import Foundation
import SwiftUI
import UIKit

struct AppTextField: View {

    let title: String
    let placeholder: String

    @Binding var text: String

    var isSecure: Bool = false
    var keyboardType: UIKeyboardType = .default
    var contentType: UITextContentType? = nil

    @State private var isPasswordVisible = false

    var body: some View {

        VStack(alignment: .leading, spacing: 8) {

            Text(title)
                .font(.system(size: 12, weight: .semibold))
                .foregroundStyle(AppColors.charcoal)

            HStack {

                Group {
                    if isSecure && !isPasswordVisible {

                        SecureField(
                            placeholder,
                            text: $text
                        )

                    } else {

                        TextField(
                            placeholder,
                            text: $text
                        )
                    }
                }
                .font(.system(size: 13))
                .foregroundStyle(AppColors.charcoal)
                .keyboardType(keyboardType)
                .textContentType(contentType)
                .textInputAutocapitalization(
                    isSecure ? .never : .words
                )
                .autocorrectionDisabled()

                if isSecure {

                    Button {
                        isPasswordVisible.toggle()
                    } label: {

                        Image(
                            systemName: isPasswordVisible
                                ? "eye.slash"
                                : "eye"
                        )
                        .foregroundStyle(
                            AppColors.secondaryText
                        )
                    }
                }
            }

            Rectangle()
                .fill(AppColors.secondaryText.opacity(0.35))
                .frame(height: 1)
        }
    }
}
