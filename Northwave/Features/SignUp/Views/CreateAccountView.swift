//
//  CreateAccountView.swift
//  Northwave
//
//  Created by Twinkle Mehta on 2026-12-12.
//

import Foundation
import SwiftUI


struct CreateAccountView: View {
    
    @Environment(\.dismiss) private var dismiss
    
    @StateObject private var viewModel =
    CreateAccountViewModel()
    
    var body: some View {
        
        ZStack {
            
            AppColors.background
                .ignoresSafeArea()
            
            ScrollView(showsIndicators: false) {
                
                VStack(spacing: 0) {
                    
                    // MARK: Header
                    
                    AuthHeaderView(
                        height: 350,
                        brandName: "northwave"
                    )
                    
                    // MARK: Form Content
                    
                    VStack(alignment: .leading, spacing: 0) {
                        
                        Text("Create account")
                            .font(
                                .system(
                                    size: 28,
                                    weight: .bold
                                )
                            )
                            .foregroundStyle(
                                AppColors.charcoal
                            )
                        
                        Text(
                            "Join Northwave and stay connected."
                        )
                        .font(AppTypography.caption)
                        .foregroundStyle(
                            AppColors.secondaryText
                        )
                        .padding(.top, 6)
                        
                        // Full Name
                        
                        AppTextField(
                            title: "Full name",
                            placeholder: "Your name",
                            text: $viewModel.form.fullName,
                            contentType: .name
                        )
                        .padding(.top, 18)
                        
                        // Email
                        
                        AppTextField(
                            title: "Email",
                            placeholder: "demo@email.com",
                            text: $viewModel.form.email,
                            keyboardType: .emailAddress,
                            contentType: .emailAddress
                        )
                        .padding(.top, 16)
                        
                        // Mobile Number
                        
                        AppTextField(
                            title: "Mobile number",
                            placeholder: "+1 (416) 555-0123",
                            text: $viewModel.form.mobileNumber,
                            keyboardType: .phonePad,
                            contentType: .telephoneNumber
                        )
                        .padding(.top, 16)
                        
                        // Password
                        
                        AppTextField(
                            title: "Password",
                            placeholder: "At least 8 characters",
                            text: $viewModel.form.password,
                            isSecure: true,
                            contentType: .newPassword
                        )
                        .padding(.top, 16)
                        
                        // Error Message
                        
                        if let errorMessage =
                            viewModel.errorMessage {
                            
                            Text(errorMessage)
                                .font(.system(size: 12))
                                .foregroundStyle(.red)
                                .padding(.top, 12)
                        }
                        
                        // MARK: Create Account Button
                        
                        PrimaryButton(
                            title: "Create account"
                        ) {
                            
                            viewModel.createAccount()
                        }
                        .padding(.top, 48)
                        
                        // MARK: Terms
                        
                        Text(
                            "By continuing, you agree to our Terms & Privacy Policy."
                        )
                        .font(.system(size: 10))
                        .foregroundStyle(
                            AppColors.secondaryText
                        )
                        .multilineTextAlignment(.center)
                        .frame(maxWidth: .infinity)
                        .padding(.top, 12)
                        
                        // MARK: Sign In Footer
                        HStack(spacing: 4) {
                            Text("Already have an account?")
                                .font(.system(size: 11))
                                .foregroundStyle(AppColors.secondaryText)

                            Button {
                                dismiss()
                            } label: {
                                Text("Sign in")
                                    .font(.system(size: 11, weight: .semibold))
                                    .foregroundStyle(AppColors.primary)
                            }
                            .buttonStyle(.plain)
                        }
                        .frame(maxWidth: .infinity)
                        .padding(.top, 36)
                        .padding(.bottom, 30)

                        }
                        .padding(.horizontal, AppTheme.screenPadding)
                }
            }
            .ignoresSafeArea(edges: .top)
        }
    }
}

#Preview {
    CreateAccountView()
}
