//
//  AuthHeaderView.swift
//  Northwave
//
//  Created by Twinkle Mehta on 2026-12-12.
//

import Foundation
import SwiftUI

struct AuthHeaderView: View {

    let height: CGFloat
    let brandName: String

    var body: some View {
        ZStack(alignment: .topTrailing) {

            WaveShape()
                .fill(
                    LinearGradient(
                        colors: [
                            AppColors.primary,
                            Color(red: 1.0, green: 0.50, blue: 0.46),
                            AppColors.primary
                        ],
                        startPoint: .topLeading,
                        endPoint: .bottomTrailing
                    )
                )

            ContourPattern()
                .stroke(
                    Color.white.opacity(0.16),
                    lineWidth: 1
                )
                .clipShape(WaveShape())

            Text(brandName)
                .font(.system(size: 13, weight: .semibold))
                .foregroundStyle(AppColors.primary)
                .padding(.horizontal, 16)
                .padding(.vertical, 7)
                .background(Color.white.opacity(0.88))
                .clipShape(Capsule())
                .padding(.top, 125)
                .padding(.trailing, 22)
        }
        .frame(height: height)
    }
}

// MARK: - Wave Shape

struct WaveShape: Shape {

    func path(in rect: CGRect) -> Path {

        var path = Path()

        path.move(to: CGPoint(x: rect.minX, y: rect.minY))
        path.addLine(to: CGPoint(x: rect.maxX, y: rect.minY))
        path.addLine(to: CGPoint(x: rect.maxX, y: rect.height * 0.82))

        path.addCurve(
            to: CGPoint(x: rect.width * 0.60, y: rect.height * 0.91),
            control1: CGPoint(x: rect.width * 0.86, y: rect.height * 0.98),
            control2: CGPoint(x: rect.width * 0.76, y: rect.height * 0.99)
        )

        path.addCurve(
            to: CGPoint(x: rect.width * 0.20, y: rect.height * 0.82),
            control1: CGPoint(x: rect.width * 0.43, y: rect.height * 0.76),
            control2: CGPoint(x: rect.width * 0.32, y: rect.height * 0.78)
        )

        path.addCurve(
            to: CGPoint(x: rect.minX, y: rect.height * 0.91),
            control1: CGPoint(x: rect.width * 0.08, y: rect.height * 0.91),
            control2: CGPoint(x: rect.width * 0.04, y: rect.height * 0.99)
        )

        path.closeSubpath()

        return path
    }
}

// MARK: - Contour Pattern

struct ContourPattern: Shape {

    func path(in rect: CGRect) -> Path {

        var path = Path()

        for index in 0..<8 {

            let y = CGFloat(index) * 45

            path.move(to: CGPoint(x: -20, y: y))

            path.addCurve(
                to: CGPoint(x: rect.width + 20, y: y + 25),
                control1: CGPoint(
                    x: rect.width * 0.30,
                    y: y - 45
                ),
                control2: CGPoint(
                    x: rect.width * 0.65,
                    y: y + 75
                )
            )
        }

        for index in 0..<6 {

            let x = CGFloat(index) * 70

            path.move(to: CGPoint(x: x, y: -20))

            path.addCurve(
                to: CGPoint(x: x + 30, y: rect.height),
                control1: CGPoint(x: x - 60, y: rect.height * 0.30),
                control2: CGPoint(x: x + 80, y: rect.height * 0.65)
            )
        }

        return path
    }
}
