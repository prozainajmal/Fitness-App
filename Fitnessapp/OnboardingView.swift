//
//  OnboardingView.swift
//  Fitnessapp
//
//  Created by Zain Ajmal on 30/08/2025.
//

import SwiftUI

struct OnboardingView: View {
    @EnvironmentObject var appState: AppState
    @State private var currentPage = 0
    @State private var pageOffset: CGFloat = 0
    @State private var animateContent = false
    
    let onboardingData = [
        OnboardingPage(
            title: "Track Your Progress",
            subtitle: "Monitor your fitness journey with detailed analytics and progress tracking",
            icon: "chart.line.uptrend.xyaxis",
            gradient: [Color(hex: "#FFE135"), Color(hex: "#B8E635")]
        ),
        OnboardingPage(
            title: "Personalized Workouts",
            subtitle: "Get custom workout plans tailored to your fitness level and goals",
            icon: "figure.strengthtraining.traditional",
            gradient: [Color(hex: "#A855F7"), Color(hex: "#3B82F6")]
        ),
        OnboardingPage(
            title: "Stay Motivated",
            subtitle: "Achieve your fitness goals with our motivational features and community support",
            icon: "heart.fill",
            gradient: [Color(hex: "#F472B6"), Color(hex: "#FFE135")]
        )
    ]
    
    var body: some View {
        ZStack {
            // Background
            LinearGradient(
                colors: [
                    Color(hex: "#000000"),
                    Color(hex: "#1a1a1a")
                ],
                startPoint: .top,
                endPoint: .bottom
            )
            .ignoresSafeArea()
            
            VStack(spacing: 0) {
                // Page content
                TabView(selection: $currentPage) {
                    ForEach(0..<onboardingData.count, id: \.self) { index in
                        OnboardingPageView(page: onboardingData[index])
                            .tag(index)
                    }
                }
                .tabViewStyle(PageTabViewStyle(indexDisplayMode: .never))
                .animation(.easeInOut(duration: 0.3), value: currentPage)
                
                // Bottom section
                VStack(spacing: 24) {
                    // Page indicators
                    HStack(spacing: 8) {
                        ForEach(0..<onboardingData.count, id: \.self) { index in
                            Circle()
                                .fill(currentPage == index ? Color(hex: "#FFE135") : Color(hex: "#A3A3A3").opacity(0.3))
                                .frame(width: currentPage == index ? 12 : 8, height: currentPage == index ? 12 : 8)
                                .animation(.easeInOut(duration: 0.3), value: currentPage)
                        }
                    }
                    
                    // Action button
                    Button(action: {
                        if currentPage < onboardingData.count - 1 {
                            withAnimation(.easeInOut(duration: 0.3)) {
                                currentPage += 1
                            }
                        } else {
                            appState.completeOnboarding()
                        }
                    }) {
                        HStack {
                            Text(currentPage < onboardingData.count - 1 ? "Next" : "Get Started")
                                .font(.system(size: 18, weight: .bold))
                                .foregroundColor(.black)
                            
                            if currentPage < onboardingData.count - 1 {
                                Image(systemName: "arrow.right")
                                    .font(.system(size: 16, weight: .bold))
                                    .foregroundColor(.black)
                            }
                        }
                        .frame(maxWidth: .infinity)
                        .frame(height: 56)
                        .background(
                            LinearGradient(
                                colors: [
                                    Color(hex: "#FFE135"),
                                    Color(hex: "#B8E635")
                                ],
                                startPoint: .leading,
                                endPoint: .trailing
                            )
                        )
                        .cornerRadius(28)
                        .shadow(color: Color(hex: "#FFE135").opacity(0.3), radius: 10, x: 0, y: 5)
                    }
                    .padding(.horizontal, 24)
                    
                    // Skip button
                    if currentPage < onboardingData.count - 1 {
                        Button("Skip") {
                            appState.completeOnboarding()
                        }
                        .font(.system(size: 16, weight: .medium))
                        .foregroundColor(Color(hex: "#A3A3A3"))
                    }
                }
                .padding(.bottom, 50)
            }
        }
        .onAppear {
            withAnimation(.easeOut(duration: 0.8)) {
                animateContent = true
            }
        }
    }
}

struct OnboardingPageView: View {
    let page: OnboardingPage
    @State private var animateIcon = false
    @State private var animateText = false
    
    var body: some View {
        VStack(spacing: 40) {
            Spacer()
            
            // Icon
            ZStack {
                Circle()
                    .fill(
                        LinearGradient(
                            colors: page.gradient,
                            startPoint: .topLeading,
                            endPoint: .bottomTrailing
                        )
                    )
                    .frame(width: 160, height: 160)
                    .shadow(color: page.gradient[0].opacity(0.3), radius: 20, x: 0, y: 10)
                    .scaleEffect(animateIcon ? 1.0 : 0.8)
                
                Image(systemName: page.icon)
                    .font(.system(size: 60, weight: .bold))
                    .foregroundColor(.white)
                    .scaleEffect(animateIcon ? 1.0 : 0.5)
            }
            
            // Text content
            VStack(spacing: 16) {
                Text(page.title)
                    .font(.system(size: 32, weight: .bold, design: .rounded))
                    .foregroundColor(.white)
                    .multilineTextAlignment(.center)
                    .opacity(animateText ? 1.0 : 0.0)
                    .offset(y: animateText ? 0 : 20)
                
                Text(page.subtitle)
                    .font(.system(size: 18, weight: .medium))
                    .foregroundColor(Color(hex: "#A3A3A3"))
                    .multilineTextAlignment(.center)
                    .lineLimit(3)
                    .opacity(animateText ? 1.0 : 0.0)
                    .offset(y: animateText ? 0 : 20)
            }
            .padding(.horizontal, 32)
            
            Spacer()
        }
        .onAppear {
            withAnimation(.easeOut(duration: 0.8).delay(0.2)) {
                animateIcon = true
            }
            withAnimation(.easeOut(duration: 0.8).delay(0.4)) {
                animateText = true
            }
        }
    }
}

struct OnboardingPage {
    let title: String
    let subtitle: String
    let icon: String
    let gradient: [Color]
}

#Preview {
    OnboardingView()
        .environmentObject(AppState())
}
