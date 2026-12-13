//
//  AppCard.swift
//  Northwave
//
//  Created by Twinkle Mehta on 2026-12-10.
//

import Foundation
import SwiftUI

struct AppCard<Content: View>: View {

    let backgroundColor: Color

    @ViewBuilder
    let content: Content

    init(
        backgroundColor: Color = AppColors.surface,
        @ViewBuilder content: () -> Content
    ) {
        self.backgroundColor = backgroundColor
        self.content = content()
    }

    var body: some View {
        content
            .padding(18)
            .frame(maxWidth: .infinity, alignment: .leading)
            .background(backgroundColor)
            .clipShape(
                RoundedRectangle(
                    cornerRadius: AppTheme.cornerRadius
                )
            )
            .shadow(
                color: AppTheme.cardShadow,
                radius: 12,
                x: 0,
                y: 4
            )
    }
}
