//
//  ContentView.swift
//  Northwave
//
//  Created by Twinkle Mehta on 2026-12-10.
//




import SwiftUI

struct ContentView: View {

    @State private var showLogin = false

    var body: some View {
        ZStack {
            if showLogin {
                NavigationStack {
                    LoginView()
                }
                .transition(.opacity)
            } else {
                SplashView {
                    withAnimation(.easeInOut(duration: 1.0)) {
                        showLogin = true
                    }
                }
                .transition(.opacity)
            }
        }
    }
}

#Preview {
    ContentView()
}


