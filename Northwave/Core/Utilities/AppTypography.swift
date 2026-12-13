//
//  AppTypography.swift
//  Northwave
//
//  Created by Twinkle Mehta on 2026-12-10.
//

import Foundation
import SwiftUI

enum AppTypography {

    static let largeTitle = Font.system(
        size: 32,
        weight: .bold,
        design: .rounded
    )

    static let title = Font.system(
        size: 24,
        weight: .bold,
        design: .rounded
    )

    static let headline = Font.system(
        size: 17,
        weight: .semibold
    )

    static let body = Font.system(
        size: 15,
        weight: .regular
    )

    static let caption = Font.system(
        size: 12,
        weight: .medium
    )
}
