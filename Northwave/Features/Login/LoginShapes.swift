//
//  LoginShapes.swift
//  Northwave
//
//  Created by Twinkle Mehta on 2026-12-12.
//

import Foundation
import SwiftUI

// MARK: - Coral Header Shape



struct CoralHeaderShape: Shape {



    func path(in rect: CGRect) -> Path {



        var path = Path()



        path.move(to: CGPoint(x: 0, y: 0))



        path.addLine(

            to: CGPoint(x: rect.width, y: 0)

        )



        path.addLine(

            to: CGPoint(

                x: rect.width,

                y: rect.height * 0.36

            )

        )



        path.addCurve(

            to: CGPoint(

                x: 0,

                y: rect.height * 0.48

            ),

            control1: CGPoint(

                x: rect.width * 0.72,

                y: rect.height * 0.82

            ),

            control2: CGPoint(

                x: rect.width * 0.28,

                y: rect.height * 0.55

            )

        )



        path.closeSubpath()



        return path

    }

}



// MARK: - Decorative Contour Pattern



//struct ContourPattern: Shape {
//
//
//
//    func path(in rect: CGRect) -> Path {
//
//
//
//        var path = Path()
//
//
//
//        for index in 0..<7 {
//
//
//
//            let x = CGFloat(index) * rect.width / 6
//
//
//
//            path.move(
//
//                to: CGPoint(
//
//                    x: x,
//
//                    y: -30
//
//                )
//
//            )
//
//
//
//            path.addCurve(
//
//                to: CGPoint(
//
//                    x: x + rect.width * 0.18,
//
//                    y: rect.height * 0.85
//
//                ),
//
//                control1: CGPoint(
//
//                    x: x + rect.width * 0.22,
//
//                    y: rect.height * 0.25
//
//                ),
//
//                control2: CGPoint(
//
//                    x: x - rect.width * 0.12,
//
//                    y: rect.height * 0.65
//
//                )
//
//            )
//
//        }
//
//
//
//        for index in 0..<5 {
//
//
//
//            let y = CGFloat(index) * rect.height / 5
//
//
//
//            path.move(
//
//                to: CGPoint(
//
//                    x: -30,
//
//                    y: y
//
//                )
//
//            )
//
//
//
//            path.addCurve(
//
//                to: CGPoint(
//
//                    x: rect.width + 30,
//
//                    y: y + 35
//
//                ),
//
//                control1: CGPoint(
//
//                    x: rect.width * 0.30,
//
//                    y: y - 45
//
//                ),
//
//                control2: CGPoint(
//
//                    x: rect.width * 0.70,
//
//                    y: y + 75
//
//                )
//
//            )
//
//        }
//
//
//
//        return path
//
//    }
//
//}
