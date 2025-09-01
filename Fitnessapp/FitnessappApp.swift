//
//  FitnessappApp.swift
//  Fitnessapp
//
//  Created by Zain Ajmal on 30/08/2025.
//

import SwiftUI

@main
struct FitnessappApp: App {
    @StateObject private var appState = AppState()
    
    var body: some Scene {
        WindowGroup {
            if appState.isFirstLaunch {
                OnboardingView()
                    .environmentObject(appState)
            } else if appState.isLoading {
                SplashScreenView()
                    .environmentObject(appState)
            } else {
                MainTabView()
                    .environmentObject(appState)
            }
        }
    }
}

class AppState: ObservableObject {
    @Published var isLoading = true
    @Published var isFirstLaunch = true
    
    init() {
        // Simulate splash screen delay
        DispatchQueue.main.asyncAfter(deadline: .now() + 2.5) {
            withAnimation(.easeInOut(duration: 0.5)) {
                self.isLoading = false
            }
        }
    }
    
    func completeOnboarding() {
        withAnimation(.easeInOut(duration: 0.5)) {
            isFirstLaunch = false
        }
    }
}
