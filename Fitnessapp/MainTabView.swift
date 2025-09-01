//
//  MainTabView.swift
//  Fitnessapp
//
//  Created by Zain Ajmal on 30/08/2025.
//

import SwiftUI

struct MainTabView: View {
    @State private var selectedTab = 0
    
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
                // Main content
                TabView(selection: $selectedTab) {
                    HomeView()
                        .tag(0)
                    
                    ProgressView()
                        .tag(1)
                    
                    WorkoutsView()
                        .tag(2)
                    
                    ProfileView()
                        .tag(3)
                }
                .tabViewStyle(PageTabViewStyle(indexDisplayMode: .never))
                
                // Bottom navigation
                BottomNavigationView(selectedTab: $selectedTab)
            }
        }
    }
}

struct BottomNavigationView: View {
    @Binding var selectedTab: Int
    
    let tabs = [
        (icon: "house.fill", title: "Home"),
        (icon: "chart.bar.fill", title: "Progress"),
        (icon: "figure.run", title: "Workouts"),
        (icon: "person.fill", title: "Profile")
    ]
    
    var body: some View {
        HStack(spacing: 0) {
            ForEach(0..<tabs.count, id: \.self) { index in
                Button(action: {
                    withAnimation(.easeInOut(duration: 0.3)) {
                        selectedTab = index
                    }
                }) {
                    VStack(spacing: 4) {
                        Image(systemName: tabs[index].icon)
                            .font(.system(size: 20, weight: .medium))
                            .foregroundColor(selectedTab == index ? Color(hex: "#FFE135") : Color(hex: "#A3A3A3"))
                        
                        Text(tabs[index].title)
                            .font(.system(size: 10, weight: .medium))
                            .foregroundColor(selectedTab == index ? Color(hex: "#FFE135") : Color(hex: "#A3A3A3"))
                    }
                }
                .frame(maxWidth: .infinity)
            }
        }
        .padding(.horizontal, 20)
        .padding(.vertical, 16)
        .background(
            RoundedRectangle(cornerRadius: 25)
                .fill(Color(hex: "#1a1a1a"))
                .overlay(
                    RoundedRectangle(cornerRadius: 25)
                        .stroke(Color(hex: "#2a2a2a"), lineWidth: 1)
                )
        )
        .padding(.horizontal, 20)
        .padding(.bottom, 20)
    }
}

#Preview {
    MainTabView()
}
