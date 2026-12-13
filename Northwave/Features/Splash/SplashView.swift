//
//  SplashView.swift
//  Northwave
//
//  Created by Twinkle Mehta on 2026-12-10.
//


import SwiftUI

struct SplashView: View {

    @State private var logoScale: CGFloat = 0.4
    @State private var logoOpacity: Double = 0
    @State private var textOpacity: Double = 0
    @State private var glowAnimation = false

    var onFinished: () -> Void = {}

    var body: some View {

        ZStack {

            // MARK: - Background

            LinearGradient(
                colors: [
                    Color(hex: "FF6B5E"),
                    Color(hex: "FF8178"),
                    Color(hex: "F85D52")
                ],
                startPoint: .topLeading,
                endPoint: .bottomTrailing
            )
            .ignoresSafeArea()

            // MARK: - Background Glow

            Circle()
                .fill(
                    Color.white.opacity(0.12)
                )
                .frame(width: 300, height: 300)
                .blur(radius: 60)
                .offset(
                    x: glowAnimation ? 80 : -80,
                    y: glowAnimation ? -100 : 100
                )

            // MARK: - Brand Content

            VStack(spacing: 18) {

                // Logo
                ZStack {

                    Circle()
                        .fill(Color.white.opacity(0.18))
                        .frame(width: 150, height: 150)
                        .blur(radius: 20)

                    Circle()
                        .fill(Color.white)
                        .frame(width: 112, height: 112)
                        .shadow(
                            color: Color.black.opacity(0.10),
                            radius: 20,
                            x: 0,
                            y: 10
                        )

                    Text("n")
                        .font(
                            .system(
                                size: 78,
                                weight: .heavy,
                                design: .rounded
                            )
                        )
                        .foregroundStyle(
                            Color(hex: "FF6B5E")
                        )
                        .offset(y: -3)
                }
                .scaleEffect(logoScale)
                .opacity(logoOpacity)

                // Brand Name
                Text("northwave")
                    .font(
                        .system(
                            size: 36,
                            weight: .bold,
                            design: .rounded
                        )
                    )
                    .foregroundStyle(.white)
                    .opacity(textOpacity)
                    .offset(
                        y: textOpacity == 1 ? 0 : 20
                    )

                // Tagline
                Text("Your mobile life, made simple.")
                    .font(
                        .system(
                            size: 15,
                            weight: .medium
                        )
                    )
                    .foregroundStyle(
                        Color.white.opacity(0.90)
                    )
                    .opacity(textOpacity)
            }

            // MARK: - Bottom Loading Indicator

            VStack {

                Spacer()

                HStack(spacing: 8) {

                    ForEach(0..<3, id: \.self) { index in

                        Circle()
                            .fill(
                                Color.white.opacity(
                                    0.5 + (Double(index) * 0.15)
                                )
                            )
                            .frame(width: 7, height: 7)
                    }
                }

                Text("CONNECTING YOU")
                    .font(
                        .system(
                            size: 10,
                            weight: .semibold
                        )
                    )
                    .tracking(2)
                    .foregroundStyle(
                        Color.white.opacity(0.8)
                    )
                    .padding(.top, 12)
                    .padding(.bottom, 45)
            }
        }

        .onAppear {

            // Logo spring animation
            withAnimation(
                .spring(
                    response: 0.75,
                    dampingFraction: 0.65
                )
            ) {
                logoScale = 1
                logoOpacity = 1
            }

            // Brand text fade-up
            withAnimation(
                .easeOut(duration: 0.8)
                    .delay(0.4)
            ) {
                textOpacity = 1
            }

            // Background glow movement
            withAnimation(
                .easeInOut(duration: 3)
                    .repeatForever(autoreverses: true)
            ) {
                glowAnimation = true
            }

            // Navigate to Login after 2.5 seconds
            DispatchQueue.main.asyncAfter(
                deadline: .now() + 2.5
            ) {
                onFinished()
            }
        }
    }
}

#Preview {
    SplashView()
}

