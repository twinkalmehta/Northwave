//
//  PrimaryButton.swift
//  Northwave
//
//  Created by Twinkle Mehta on 2026-12-12.
//

import Foundation
import SwiftUI

struct PrimaryButton: View {

    let title: String
    let action: () -> Void

    var body: some View {
        Button(action: action) {
            Text(title)
                .font(.system(size: 16, weight: .semibold))
                .foregroundStyle(.white)
                .frame(maxWidth: .infinity)
                .frame(height: 52)
                .background(AppColors.primary)
                .clipShape(
                    RoundedRectangle(
                        cornerRadius: AppTheme.buttonCornerRadius
                    )
                )
        }
        .buttonStyle(.plain)
    }
}
