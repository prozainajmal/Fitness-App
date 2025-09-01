//
//  ProfileView.swift
//  Fitnessapp
//
//  Created by Zain Ajmal on 30/08/2025.
//

import SwiftUI

struct ProfileView: View {
    @State private var selectedTab = 0
    let tabs = ["Stats", "Goals", "Settings"]
    
    private var backgroundGradient: LinearGradient {
        LinearGradient(
            colors: [Color(hex: "#000000"), Color(hex: "#1a1a1a")],
            startPoint: .top,
            endPoint: .bottom
        )
    }
    
    private var avatarGradient: LinearGradient {
        LinearGradient(
            colors: [Color(hex: "#FFE135"), Color(hex: "#B8E635")],
            startPoint: .topLeading,
            endPoint: .bottomTrailing
        )
    }
    
    private var editButtonBackground: some View {
        RoundedRectangle(cornerRadius: 20)
            .fill(
                LinearGradient(
                    colors: [Color(hex: "#FFE135"), Color(hex: "#B8E635")],
                    startPoint: .leading,
                    endPoint: .trailing
                )
            )
    }
    
    var body: some View {
        ZStack {
            backgroundGradient
                .ignoresSafeArea()
            
            VStack(spacing: 0) {
                // Header
                VStack(spacing: 20) {
                    HStack(spacing: 20) {
                        ZStack {
                            Circle()
                                .fill(avatarGradient)
                                .frame(width: 80, height: 80)
                            
                            Image(systemName: "person.fill")
                                .font(.system(size: 35, weight: .medium))
                                .foregroundColor(.black)
                        }
                        
                        VStack(alignment: .leading, spacing: 8) {
                            Text("Alex Johnson")
                                .font(.system(size: 24, weight: .bold))
                                .foregroundColor(.white)
                            
                            Text("Fitness Enthusiast")
                                .font(.system(size: 16, weight: .medium))
                                .foregroundColor(Color(hex: "#A3A3A3"))
                            
                            HStack(spacing: 16) {
                                VStack(spacing: 4) {
                                    Text("156")
                                        .font(.system(size: 18, weight: .bold))
                                        .foregroundColor(Color(hex: "#FFE135"))
                                    Text("Workouts")
                                        .font(.system(size: 12, weight: .medium))
                                        .foregroundColor(Color(hex: "#A3A3A3"))
                                }
                                
                                VStack(spacing: 4) {
                                    Text("89")
                                        .font(.system(size: 18, weight: .bold))
                                        .foregroundColor(Color(hex: "#A855F7"))
                                    Text("Days")
                                        .font(.system(size: 12, weight: .medium))
                                        .foregroundColor(Color(hex: "#A3A3A3"))
                                }
                                
                                VStack(spacing: 4) {
                                    Text("12")
                                        .font(.system(size: 18, weight: .bold))
                                        .foregroundColor(Color(hex: "#F472B6"))
                                    Text("Achievements")
                                        .font(.system(size: 12, weight: .medium))
                                        .foregroundColor(Color(hex: "#A3A3A3"))
                                }
                            }
                        }
                        Spacer()
                    }
                    
                    Button("Edit Profile") {
                        // Edit profile action
                    }
                    .font(.system(size: 14, weight: .bold))
                    .foregroundColor(.black)
                    .frame(maxWidth: .infinity)
                    .frame(height: 40)
                    .background(editButtonBackground)
                }
                .padding(.horizontal, 20)
                .padding(.top, 10)
                
                // Tab selector
                ProfileTabSelector(selectedTab: $selectedTab, tabs: tabs)
                    .padding(.horizontal, 20)
                    .padding(.top, 20)
                
                // Content
                ScrollView {
                    VStack(spacing: 24) {
                        if selectedTab == 0 {
                            ProfileStatsContent()
                        } else if selectedTab == 1 {
                            ProfileGoalsContent()
                        } else {
                            ProfileSettingsContent()
                        }
                    }
                    .padding(.horizontal, 20)
                    .padding(.bottom, 20)
                }
            }
        }
    }
}

struct ProfileTabSelector: View {
    @Binding var selectedTab: Int
    let tabs: [String]
    
    private var tabGradient: LinearGradient {
        LinearGradient(
            colors: [Color(hex: "#FFE135"), Color(hex: "#B8E635")],
            startPoint: .leading,
            endPoint: .trailing
        )
    }
    
    private var tabBackground: some View {
        RoundedRectangle(cornerRadius: 24)
            .fill(Color(hex: "#1a1a1a"))
            .overlay(
                RoundedRectangle(cornerRadius: 24)
                    .stroke(Color(hex: "#2a2a2a"), lineWidth: 1)
            )
    }
    
    var body: some View {
        HStack(spacing: 0) {
            ForEach(0..<tabs.count, id: \.self) { index in
                Button(action: {
                    withAnimation(.easeInOut(duration: 0.3)) {
                        selectedTab = index
                    }
                }) {
                    Text(tabs[index])
                        .font(.system(size: 16, weight: .medium))
                        .foregroundColor(selectedTab == index ? .black : Color(hex: "#A3A3A3"))
                        .frame(maxWidth: .infinity)
                        .frame(height: 40)
                        .background(
                            RoundedRectangle(cornerRadius: 20)
                                .fill(selectedTab == index ? AnyShapeStyle(tabGradient) : AnyShapeStyle(Color.clear))
                        )
                }
            }
        }
        .padding(4)
        .background(tabBackground)
    }
}

struct ProfileStatsContent: View {
    let stats = [
        ("Height", "175 cm", "📏"),
        ("Weight", "70 kg", "⚖️"),
        ("Total Steps", "1,234,567", "👣"),
        ("Calories Burned", "89,432", "🔥")
    ]
    
    private let gridColumns = Array(repeating: GridItem(.flexible(), spacing: 16), count: 2)
    
    var body: some View {
        VStack(spacing: 24) {
            Text("Personal Stats")
                .font(.system(size: 20, weight: .bold))
                .foregroundColor(.white)
                .frame(maxWidth: .infinity, alignment: .leading)
            
            LazyVGrid(columns: gridColumns, spacing: 16) {
                ForEach(Array(stats.enumerated()), id: \.offset) { index, stat in
                    ProfileStatCard(stat: stat)
                }
            }
        }
    }
}

struct ProfileStatCard: View {
    let stat: (String, String, String)
    
    private var cardBackground: some View {
        RoundedRectangle(cornerRadius: 16)
            .fill(Color(hex: "#1a1a1a"))
            .overlay(
                RoundedRectangle(cornerRadius: 16)
                    .stroke(Color(hex: "#2a2a2a"), lineWidth: 1)
            )
    }
    
    var body: some View {
        VStack(spacing: 12) {
            Text(stat.2)
                .font(.system(size: 24))
            
            VStack(spacing: 4) {
                Text(stat.1)
                    .font(.system(size: 18, weight: .bold))
                    .foregroundColor(.white)
                
                Text(stat.0)
                    .font(.system(size: 12, weight: .medium))
                    .foregroundColor(Color(hex: "#A3A3A3"))
            }
        }
        .frame(maxWidth: .infinity)
        .padding(16)
        .background(cardBackground)
    }
}

struct ProfileGoalsContent: View {
    let goals = [
        ("Run a Marathon", "Training in progress", 0.6),
        ("Lose 10kg", "5kg completed", 0.5),
        ("Build Muscle", "Strength training", 0.7)
    ]
    
    var body: some View {
        VStack(spacing: 24) {
            Text("Current Goals")
                .font(.system(size: 20, weight: .bold))
                .foregroundColor(.white)
                .frame(maxWidth: .infinity, alignment: .leading)
            
            VStack(spacing: 16) {
                ForEach(Array(goals.enumerated()), id: \.offset) { index, goal in
                    GoalCard(goal: goal)
                }
            }
        }
    }
}

struct GoalCard: View {
    let goal: (String, String, Double)
    
    private var cardBackground: some View {
        RoundedRectangle(cornerRadius: 16)
            .fill(Color(hex: "#1a1a1a"))
            .overlay(
                RoundedRectangle(cornerRadius: 16)
                    .stroke(Color(hex: "#2a2a2a"), lineWidth: 1)
            )
    }
    
    var body: some View {
        VStack(alignment: .leading, spacing: 12) {
            HStack {
                Text(goal.0)
                    .font(.system(size: 16, weight: .bold))
                    .foregroundColor(.white)
                
                Spacer()
                
                Text("\(Int(goal.2 * 100))%")
                    .font(.system(size: 14, weight: .medium))
                    .foregroundColor(Color(hex: "#FFE135"))
            }
            
            Text(goal.1)
                .font(.system(size: 14, weight: .medium))
                .foregroundColor(Color(hex: "#A3A3A3"))
            
            GeometryReader { geometry in
                ZStack(alignment: .leading) {
                    Rectangle()
                        .fill(Color(hex: "#2a2a2a"))
                        .frame(height: 8)
                        .cornerRadius(4)
                    
                    Rectangle()
                        .fill(Color(hex: "#FFE135"))
                        .frame(width: geometry.size.width * goal.2, height: 8)
                        .cornerRadius(4)
                }
            }
            .frame(height: 8)
        }
        .padding(16)
        .background(cardBackground)
    }
}

struct ProfileSettingsContent: View {
    let settings = [
        ("Account", "person.circle"),
        ("Notifications", "bell"),
        ("Privacy", "lock"),
        ("Help", "questionmark.circle")
    ]
    
    private var logoutButtonBackground: some View {
        RoundedRectangle(cornerRadius: 25)
            .fill(Color(hex: "#1a1a1a"))
            .overlay(
                RoundedRectangle(cornerRadius: 25)
                    .stroke(Color(hex: "#F472B6").opacity(0.3), lineWidth: 1)
            )
    }
    
    var body: some View {
        VStack(spacing: 24) {
            Text("Settings")
                .font(.system(size: 20, weight: .bold))
                .foregroundColor(.white)
                .frame(maxWidth: .infinity, alignment: .leading)
            
            VStack(spacing: 12) {
                ForEach(Array(settings.enumerated()), id: \.offset) { index, setting in
                    SettingRow(setting: setting)
                }
            }
            
            Button("Logout") {
                // Logout action
            }
            .font(.system(size: 16, weight: .bold))
            .foregroundColor(Color(hex: "#F472B6"))
            .frame(maxWidth: .infinity)
            .frame(height: 50)
            .background(logoutButtonBackground)
        }
    }
}

struct SettingRow: View {
    let setting: (String, String)
    
    private var rowBackground: some View {
        RoundedRectangle(cornerRadius: 16)
            .fill(Color(hex: "#1a1a1a"))
            .overlay(
                RoundedRectangle(cornerRadius: 16)
                    .stroke(Color(hex: "#2a2a2a"), lineWidth: 1)
            )
    }
    
    var body: some View {
        Button(action: {
            // Settings action
        }) {
            HStack(spacing: 16) {
                Image(systemName: setting.1)
                    .font(.system(size: 20))
                    .foregroundColor(Color(hex: "#FFE135"))
                    .frame(width: 24)
                
                Text(setting.0)
                    .font(.system(size: 16, weight: .bold))
                    .foregroundColor(.white)
                
                Spacer()
                
                Image(systemName: "chevron.right")
                    .font(.system(size: 14))
                    .foregroundColor(Color(hex: "#A3A3A3"))
            }
            .padding(16)
            .background(rowBackground)
        }
    }
}

#Preview {
    ProfileView()
}
