//
//  DashboardView.swift
//  Northwave
//
//  Created by Twinkle Mehta on 2026-12-10.
//


import SwiftUI

struct DashboardView: View {

    @State private var dataUsage: Double = 0.5325

    var body: some View {
        ZStack {
            AppColors.background
                .ignoresSafeArea()

            ScrollView(showsIndicators: false) {
                VStack(alignment: .leading, spacing: 28) {

                    // MARK: - Greeting
                    VStack(alignment: .leading, spacing: 6) {
                        Text("Good morning, Twinkle")
                            .font(AppTypography.title)
                            .foregroundStyle(AppColors.charcoal)

                        Text("(416) 555-0148 • Personal")
                            .font(AppTypography.caption)
                            .foregroundStyle(AppColors.secondaryText)
                    }

                    // MARK: - Data Usage
                    AppCard(backgroundColor: AppColors.primary) {
                        VStack(alignment: .leading, spacing: 18) {

                            HStack {
                                Text("Your data this month")
                                    .font(AppTypography.headline)

                                Spacer()

                                Image(systemName: "antenna.radiowaves.left.and.right")
                                    .font(.system(size: 20))
                                    .foregroundStyle(AppColors.amber)
                            }

                            HStack(alignment: .firstTextBaseline, spacing: 8) {
                                Text("42.6 GB")
                                    .font(.system(
                                        size: 36,
                                        weight: .bold,
                                        design: .rounded
                                    ))

                                Text("of 80 GB used")
                                    .font(AppTypography.caption)
                                    .foregroundStyle(.white.opacity(0.85))
                            }

                            ProgressView(value: dataUsage)
                                .tint(AppColors.amber)
                                .scaleEffect(y: 1.5)

                            HStack {
                                Text("Renews Jan 04, 2027")

                                Spacer()

                                Text("53%")
                                    .fontWeight(.semibold)
                            }
                            .font(AppTypography.caption)
                        }
                        .foregroundStyle(.white)
                    }

                    // MARK: - Quick Actions
                    VStack(alignment: .leading, spacing: 16) {

                        Text("Quick actions")
                            .font(AppTypography.title)
                            .foregroundStyle(AppColors.charcoal)

                        HStack(spacing: 12) {
                            quickAction(
                                title: "Pay bill",
                                icon: "creditcard.fill"
                            )

                            quickAction(
                                title: "Add data",
                                icon: "plus.circle.fill"
                            )

                            quickAction(
                                title: "My plan",
                                icon: "simcard.fill"
                            )
                        }
                    }

                    // MARK: - Next Bill
                    AppCard {
                        VStack(alignment: .leading, spacing: 16) {

                            HStack {
                                Text("Your next bill")
                                    .font(AppTypography.headline)
                                    .foregroundStyle(AppColors.charcoal)

                                Spacer()

                                Image(systemName: "receipt")
                                    .font(.system(size: 20))
                                    .foregroundStyle(AppColors.primary)
                            }

                            Text("$45.00")
                                .font(.system(
                                    size: 34,
                                    weight: .bold,
                                    design: .rounded
                                ))
                                .foregroundStyle(AppColors.charcoal)

                            HStack {
                                VStack(alignment: .leading, spacing: 4) {
                                    Text("Due January 14, 2027")
                                        .font(AppTypography.caption)
                                        .foregroundStyle(AppColors.secondaryText)

                                    Text("AutoPay enabled")
                                        .font(.system(size: 11, weight: .medium))
                                        .foregroundStyle(AppColors.success)
                                }

                                Spacer()

                                Image(systemName: "checkmark.circle.fill")
                                    .foregroundStyle(AppColors.success)
                            }

                            PrimaryButton(title: "Pay bill") {
                                print("Pay bill tapped")
                            }
                        }
                    }
                }
                .padding(.horizontal, AppTheme.screenPadding)
                .padding(.top, 16)
                .padding(.bottom, 24)
            }
        }
    }

    // MARK: - Quick Action Component
    private func quickAction(
        title: String,
        icon: String
    ) -> some View {

        AppCard {
            VStack(spacing: 14) {

                Image(systemName: icon)
                    .font(.system(size: 25, weight: .semibold))
                    .foregroundStyle(AppColors.primary)

                Text(title)
                    .font(.system(size: 12, weight: .semibold))
                    .foregroundStyle(AppColors.charcoal)
                    .lineLimit(1)
            }
            .frame(maxWidth: .infinity)
        }
    }
}


