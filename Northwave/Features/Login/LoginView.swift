//
//  LoginView.swift
//  Northwave
//
//  Created by Twinkle Mehta on 2026-12-10.
//

import SwiftUI


struct LoginView: View {

    @State private var viewModel = LoginViewModel()


    // MARK: - State


    @State private var glowOffset: CGFloat = -20

    @State private var contentVisible = false


    @FocusState private var focusedField: Field?


    enum Field {

        case email

        case password

    }


    // MARK: - Actions


    var onForgotPassword: () -> Void = {

        print("Forgot password tapped")

    }


    var onSignUp: () -> Void = {

        print("Sign up tapped")
        

    }


    // MARK: - Body


    var body: some View {


        GeometryReader { geometry in


            ZStack(alignment: .top) {


                // White background

                AppColors.background

                    .ignoresSafeArea()


                // Coral curved header

                CoralHeaderShape()

                    .fill(

                        LinearGradient(

                            colors: [

                                AppColors.primary,

                                Color(hex: "FF8178"),

                                AppColors.primary

                            ],

                            startPoint: .topLeading,

                            endPoint: .bottomTrailing

                        )

                    )

                    .frame(

                        height: geometry.size.height * 0.58

                    )

                    .overlay {

                        ContourPattern()

                            .stroke(

                                Color.white.opacity(0.13),

                                lineWidth: 1

                            )

                            .clipShape(CoralHeaderShape())

                    }

                    .overlay {

                        RadialGradient(

                            colors: [

                                Color.white.opacity(0.20),

                                Color.clear

                            ],

                            center: .center,

                            startRadius: 10,

                            endRadius: 230

                        )

                        .offset(x: glowOffset)

                        .clipShape(CoralHeaderShape())

                    }

                    .ignoresSafeArea(edges: .top)


                // Login content

                ScrollView(showsIndicators: false) {


                    VStack(alignment: .leading, spacing: 0) {


                        // Sign in heading

                        VStack(alignment: .leading, spacing: 8) {


                            Text("Sign in")

                                .font(

                                    .system(

                                        size: 32,

                                        weight: .bold,

                                        design: .rounded

                                    )

                                )

                                .foregroundStyle(AppColors.charcoal)


                            Text("Welcome back to Northwave.")

                                .font(.system(size: 14))

                                .foregroundStyle(

                                    AppColors.secondaryText

                                )

                        }


                        .padding(.bottom, 30)


                        // Email field

                        VStack(alignment: .leading, spacing: 10) {


                            Text("Email")

                                .font(

                                    .system(

                                        size: 13,

                                        weight: .semibold

                                    )

                                )

                                .foregroundStyle(AppColors.charcoal)


                            HStack(spacing: 12) {


                                Image(systemName: "envelope")

                                    .foregroundStyle(

                                        AppColors.secondaryText

                                    )


                                TextField(

                                    "demo@email.com",

                                    text: $viewModel.email

                                )

                                .keyboardType(.emailAddress)

                                .textInputAutocapitalization(.never)

                                .autocorrectionDisabled()

                                .focused(

                                    $focusedField,

                                    equals: .email

                                )

                                .submitLabel(.next)

                                .onSubmit {

                                    focusedField = .password

                                }

                            }


                            Rectangle()

                                .fill(

                                    focusedField == .email

                                    ? AppColors.primary

                                    : AppColors.border

                                )

                                .frame(height: 1)

                        }


                        .padding(.bottom, 24)


                        // Password field

                        VStack(alignment: .leading, spacing: 10) {


                            Text("Password")

                                .font(

                                    .system(

                                        size: 13,

                                        weight: .semibold

                                    )

                                )

                                .foregroundStyle(AppColors.charcoal)


                            HStack(spacing: 12) {


                                Image(systemName: "lock")

                                    .foregroundStyle(

                                        AppColors.secondaryText

                                    )


                                Group {


                                    if viewModel.showPassword {


                                        TextField(

                                            "Enter your password",

                                            text: $viewModel.password

                                        )


                                    } else {


                                        SecureField(

                                            "Enter your password",

                                            text: $viewModel.password

                                        )

                                    }

                                }

                                .textInputAutocapitalization(.never)

                                .focused(

                                    $focusedField,

                                    equals: .password

                                )

                                .submitLabel(.go)

                                .onSubmit {

                                    viewModel.login()

                                }


                                Button {

                                    withAnimation(.easeInOut(duration: 0.2)) {

                                        viewModel.showPassword.toggle()

                                    }

                                } label: {


                                    Image(

                                        systemName: viewModel.showPassword

                                        ? "eye.slash"

                                        : "eye"

                                    )

                                    .foregroundStyle(

                                        AppColors.secondaryText

                                    )

                                }

                                .buttonStyle(.plain)

                            }


                            Rectangle()

                                .fill(

                                    focusedField == .password

                                    ? AppColors.primary

                                    : AppColors.border

                                )

                                .frame(height: 1)

                        }


                        .padding(.bottom, 20)


                        // Remember Me / Forgot Password

                        HStack {


                            Button {

                                withAnimation(.spring(response: 0.3)) {

                                    viewModel.rememberMe.toggle()

                                }

                            } label: {


                                HStack(spacing: 8) {


                                    Image(

                                        systemName: viewModel.rememberMe

                                        ? "checkmark.square.fill"

                                        : "square"

                                    )

                                    .foregroundStyle(

                                        viewModel.rememberMe

                                        ? AppColors.primary

                                        : AppColors.secondaryText

                                    )


                                    Text("Remember Me")

                                        .font(.system(size: 12))

                                        .foregroundStyle(

                                            AppColors.charcoal

                                        )

                                }

                            }

                            .buttonStyle(.plain)


                            Spacer()


                            Button(action: onForgotPassword) {


                                Text("Forgot Password?")

                                    .font(

                                        .system(

                                            size: 12,

                                            weight: .semibold

                                        )

                                    )

                                    .foregroundStyle(AppColors.primary)

                            }

                            .buttonStyle(.plain)

                        }


                        .padding(.bottom, 34)


                        // Login button

                        Button {

                            viewModel.login()

                        } label: {


                            Text("Login")

                                .font(

                                    .system(

                                        size: 16,

                                        weight: .semibold

                                    )

                                )

                                .foregroundStyle(.white)

                                .frame(maxWidth: .infinity)

                                .frame(height: 54)

                                .background(

                                    LinearGradient(

                                        colors: [

                                            AppColors.primary,

                                            Color(hex: "FF8178")

                                        ],

                                        startPoint: .leading,

                                        endPoint: .trailing

                                    )

                                )

                                .clipShape(

                                    RoundedRectangle(

                                        cornerRadius: 14

                                    )

                                )

                                .shadow(

                                    color: AppColors.primary.opacity(0.22),

                                    radius: 10,

                                    x: 0,

                                    y: 5

                                )

                        }

                        .buttonStyle(.plain)

                        .scaleEffect(contentVisible ? 1 : 0.96)

                        .padding(.bottom, 24)

                        // Sign up
                        HStack(spacing: 4) {
                            Spacer()

                            Text("Don't have an account?")
                                .font(.system(size: 12))
                                .foregroundStyle(AppColors.secondaryText)

                            NavigationLink(destination: CreateAccountView()) {
                                Text("Sign up")
                                    .font(.system(size: 12, weight: .semibold))
                                    .foregroundStyle(AppColors.primary)
                            }
                            .buttonStyle(.plain)

                            Spacer()
                        }

                    }


                    .padding(.horizontal, 28)

                    .padding(.top, geometry.size.height * 0.46)

                    .padding(.bottom, 30)

                    .opacity(contentVisible ? 1 : 0)

                    .offset(y: contentVisible ? 0 : 18)

                }

                .scrollDismissesKeyboard(.interactively)

            }

        }


        .onAppear {


            withAnimation(

                .easeInOut(duration: 3)

                    .repeatForever(autoreverses: true)

            ) {

                glowOffset = 25

            }


            withAnimation(

                .easeOut(duration: 0.7)

            ) {

                contentVisible = true

            }

        }

    }
}

#Preview {
    LoginView()
}
