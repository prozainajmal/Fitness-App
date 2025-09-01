//
//  ProgressView.swift
//  Fitnessapp
//
//  Created by Zain Ajmal on 30/08/2025.
//

import SwiftUI

struct ProgressView: View {
    @State private var selectedTimeframe = 0
    @State private var chartAnimation = 0.0
    @State private var achievementsAnimation = 0.0
    
    let timeframes = ["Week", "Month", "Year"]
    
    private var backgroundGradient: LinearGradient {
        LinearGradient(
            colors: [
                Color(hex: "#000000"),
                Color(hex: "#1a1a1a")
            ],
            startPoint: .top,
            endPoint: .bottom
        )
    }
    
    var body: some View {
        ZStack {
            // Background
            backgroundGradient
                .ignoresSafeArea()
            
            ScrollView {
                VStack(spacing: 24) {
                    // Header
                    ProgressHeaderView()
                        .padding(.leading)
                    
                    // Timeframe selector
                    ProgressTimeframeSelector(selectedTimeframe: $selectedTimeframe, timeframes: timeframes)
                        .padding(.horizontal)
                    
                    // Main stats
                    MainStatsSection()
                        .padding(.horizontal)
                    
                    // Detailed charts
                    DetailedChartsSection()
                        .padding(.horizontal)
                    
                    // Achievements
                    AchievementsSection()
                        .padding(.horizontal)
                    
                    // Goals progress
                    GoalsProgressSection()
                        .padding(.horizontal)
                }
                .padding(.bottom, 20)
            }
        }
        .onAppear {
            startAnimations()
        }
    }
    
    private func startAnimations() {
        withAnimation(.easeOut(duration: 1.0).delay(0.3)) {
            chartAnimation = 1.0
        }
        
        withAnimation(.easeOut(duration: 1.0).delay(0.8)) {
            achievementsAnimation = 1.0
        }
    }
}

struct ProgressHeaderView: View {
    @State private var headerOpacity = 0.0
    
    var body: some View {
        VStack(alignment: .leading, spacing: 8) {
            Text("Progress Analytics")
                .font(.system(size: 28, weight: .bold))
                .foregroundColor(.white)
                .opacity(headerOpacity)
            
            Text("Track your fitness journey")
                .font(.system(size: 16, weight: .medium))
                .foregroundColor(Color(hex: "#A3A3A3"))
                .opacity(headerOpacity)
        }
        .frame(maxWidth: .infinity, alignment: .leading)
        .padding(.top, 10)
        .onAppear {
            withAnimation(.easeOut(duration: 0.8)) {
                headerOpacity = 1.0
            }
        }
    }
}

struct ProgressTimeframeSelector: View {
    @Binding var selectedTimeframe: Int
    let timeframes: [String]
    
    private var selectedGradient: LinearGradient {
        LinearGradient(
            colors: [Color(hex: "#FFE135"), Color(hex: "#B8E635")],
            startPoint: .leading,
            endPoint: .trailing
        )
    }
    
    private var selectorBackground: some View {
        RoundedRectangle(cornerRadius: 24)
            .fill(Color(hex: "#1a1a1a"))
            .overlay(
                RoundedRectangle(cornerRadius: 24)
                    .stroke(Color(hex: "#2a2a2a"), lineWidth: 1)
            )
    }
    
    var body: some View {
        HStack(spacing: 0) {
            ForEach(0..<timeframes.count, id: \.self) { index in
                Button(action: {
                    withAnimation(.easeInOut(duration: 0.3)) {
                        selectedTimeframe = index
                    }
                }) {
                    Text(timeframes[index])
                        .font(.system(size: 16, weight: .medium))
                        .foregroundColor(selectedTimeframe == index ? .black : Color(hex: "#A3A3A3"))
                        .frame(maxWidth: .infinity)
                        .frame(height: 40)
                        .background(
                            RoundedRectangle(cornerRadius: 20)
                                .fill(selectedTimeframe == index ? AnyShapeStyle(selectedGradient) : AnyShapeStyle(Color.clear))
                        )
                }
            }
        }
        .padding(4)
        .background(selectorBackground)
    }
}

struct MainStatsSection: View {
    @State private var statsAnimation = 0.0
    
    private let gridColumns = Array(repeating: GridItem(.flexible(), spacing: 16), count: 2)
    
    private let statsData = [
        ("Total Steps", "58,432", "+12%", true, [Color(hex: "#FFE135"), Color(hex: "#B8E635")]),
        ("Calories Burned", "8,247", "+8%", true, [Color(hex: "#A855F7"), Color(hex: "#3B82F6")]),
        ("Workout Time", "5.2h", "+15%", true, [Color(hex: "#F472B6"), Color(hex: "#FFE135")]),
        ("Distance", "24.8km", "+6%", true, [Color(hex: "#3B82F6"), Color(hex: "#A855F7")])
    ]
    
    var body: some View {
        VStack(spacing: 16) {
            Text("This Week")
                .font(.system(size: 20, weight: .bold))
                .foregroundColor(.white)
                .frame(maxWidth: .infinity, alignment: .leading)
            
            VStack(spacing: 16) {
                ForEach(Array(statsData.enumerated()), id: \.offset) { _, stat in
                    StatCard(
                        title: stat.0,
                        value: stat.1,
                        change: stat.2,
                        isPositive: stat.3,
                        gradient: stat.4
                    )
                }
            }
        }
        .onAppear {
            withAnimation(.easeOut(duration: 1.0).delay(0.5)) {
                statsAnimation = 1.0
            }
        }
    }
}

struct StatCard: View {
    let title: String
    let value: String
    let change: String
    let isPositive: Bool
    let gradient: [Color]
    
    private var changeColor: Color {
        isPositive ? Color(hex: "#B8E635") : Color(hex: "#F472B6")
    }
    
    private var backgroundStyle: some View {
        RoundedRectangle(cornerRadius: 20)
            .fill(Color(hex: "#1a1a1a"))
            .overlay(
                RoundedRectangle(cornerRadius: 20)
                    .stroke(Color(hex: "#2a2a2a"), lineWidth: 1)
            )
    }
    
    var body: some View {
        VStack(alignment: .leading, spacing: 12) {
            HStack {
                Text(title)
                    .font(.system(size: 14, weight: .medium))
                    .foregroundColor(Color(hex: "#A3A3A3"))
                
                Spacer()
                
                HStack(spacing: 4) {
                    Image(systemName: isPositive ? "arrow.up" : "arrow.down")
                        .font(.system(size: 10, weight: .bold))
                        .foregroundColor(changeColor)
                    
                    Text(change)
                        .font(.system(size: 12, weight: .bold))
                        .foregroundColor(changeColor)
                }
            }
            
            Text(value)
                .font(.system(size: 24, weight: .bold))
                .foregroundColor(.white)
        }
        .frame(maxWidth: .infinity)
        .padding(.horizontal, 12)
        .padding(.vertical, 20)
        .background(backgroundStyle)
    }
}

struct DetailedChartsSection: View {
    @State private var chartAnimation = 0.0
    
    let weeklyData = [
        ("Mon", 0.7, 0.8, 0.6),
        ("Tue", 0.9, 0.7, 0.8),
        ("Wed", 0.5, 0.6, 0.4),
        ("Thu", 0.8, 0.9, 0.7),
        ("Fri", 0.6, 0.8, 0.5),
        ("Sat", 0.4, 0.5, 0.3),
        ("Sun", 0.3, 0.4, 0.2)
    ]
    
    private var backgroundStyle: some View {
        RoundedRectangle(cornerRadius: 20)
            .fill(Color(hex: "#1a1a1a"))
            .overlay(
                RoundedRectangle(cornerRadius: 20)
                    .stroke(Color(hex: "#2a2a2a"), lineWidth: 1)
            )
    }
    
    private var legendItems = [
        ("Steps", Color(hex: "#FFE135")),
        ("Calories", Color(hex: "#A855F7")),
        ("Workouts", Color(hex: "#F472B6"))
    ]
    
    var body: some View {
        VStack(alignment: .leading, spacing: 60) {
            Text("Activity Trends")
                .font(.system(size: 20, weight: .bold))
                .foregroundColor(.white)
            
            VStack(spacing: 60) {
                // Multi-line chart
                HStack(alignment: .bottom, spacing: 8) {
                    ForEach(Array(weeklyData.enumerated()), id: \.offset) { index, data in
                        VStack(spacing: 8) {
                            // Steps bar
                            RoundedRectangle(cornerRadius: 2)
                                .fill(Color(hex: "#FFE135"))
                                .frame(width: 40, height: 80 * data.1 * chartAnimation)
                                .animation(.easeOut(duration: 1.0).delay(Double(index) * 0.1), value: chartAnimation)
                            
                            // Calories bar
                            RoundedRectangle(cornerRadius: 2)
                                .fill(Color(hex: "#A855F7"))
                                .frame(width: 40, height: 80 * data.2 * chartAnimation)
                                .animation(.easeOut(duration: 1.0).delay(Double(index) * 0.1 + 0.05), value: chartAnimation)
                            
                            // Workout bar
                            RoundedRectangle(cornerRadius: 2)
                                .fill(Color(hex: "#F472B6"))
                                .frame(width: 40, height: 80 * data.3 * chartAnimation)
                                .animation(.easeOut(duration: 1.0).delay(Double(index) * 0.1 + 0.1), value: chartAnimation)
                            
                            Text(data.0)
                                .font(.system(size: 10, weight: .medium))
                                .foregroundColor(Color(hex: "#A3A3A3"))
                        }
                    }
                }
                .frame(height: 120)
                
                // Legend
                HStack(spacing: 20) {
                    ForEach(Array(legendItems.enumerated()), id: \.offset) { _, item in
                        HStack(spacing: 6) {
                            Circle()
                                .fill(item.1)
                                .frame(width: 8, height: 8)
                            Text(item.0)
                                .font(.system(size: 12, weight: .medium))
                                .foregroundColor(Color(hex: "#A3A3A3"))
                        }
                    }
                }
            }
            .padding(.horizontal, 12)
            .padding(.vertical, 20)
            .background(backgroundStyle)
        }
        .onAppear {
            withAnimation(.easeOut(duration: 1.5).delay(0.8)) {
                chartAnimation = 1.0
            }
        }
    }
}

struct AchievementsSection: View {
    @State private var achievementsAnimation = 0.0
    
    let achievements = [
        ("🏃‍♂️", "First 10K", "Completed your first 10K run", true),
        ("💪", "Strength Master", "Lifted 100kg total", true),
        ("🔥", "Calorie Burner", "Burned 5000 calories this week", true),
        ("🎯", "Goal Setter", "Set 5 fitness goals", false),
        ("⏰", "Early Bird", "Workout before 7 AM", false),
        ("📈", "Consistency", "7 days in a row", false)
    ]
    
    var body: some View {
        VStack(alignment: .leading, spacing: 16) {
            Text("Achievements")
                .font(.system(size: 20, weight: .bold))
                .foregroundColor(.white)
            
            VStack(spacing: 12) {
                ForEach(Array(achievements.enumerated()), id: \.offset) { index, achievement in
                    AchievementCard(
                        emoji: achievement.0,
                        title: achievement.1,
                        description: achievement.2,
                        isUnlocked: achievement.3,
                        animationDelay: Double(index) * 0.1
                    )
                }
            }
        }
        .onAppear {
            withAnimation(.easeOut(duration: 1.0).delay(1.0)) {
                achievementsAnimation = 1.0
            }
        }
    }
}

struct AchievementCard: View {
    let emoji: String
    let title: String
    let description: String
    let isUnlocked: Bool
    let animationDelay: Double
    
    @State private var cardAnimation = 0.0
    
    private var cardBackground: some View {
        RoundedRectangle(cornerRadius: 16)
            .fill(isUnlocked ? Color(hex: "#1a1a1a") : Color(hex: "#1a1a1a").opacity(0.5))
            .overlay(
                RoundedRectangle(cornerRadius: 16)
                    .stroke(isUnlocked ? Color(hex: "#FFE135").opacity(0.3) : Color(hex: "#2a2a2a"), lineWidth: 1)
            )
    }
    
    var body: some View {
        VStack(spacing: 12) {
            Text(emoji)
                .font(.system(size: 32))
                .opacity(isUnlocked ? 1.0 : 0.3)
            
            Text(title)
                .font(.system(size: 14, weight: .bold))
                .foregroundColor(isUnlocked ? .white : Color(hex: "#A3A3A3"))
                .multilineTextAlignment(.center)
            
            Text(description)
                .font(.system(size: 10, weight: .medium))
                .foregroundColor(Color(hex: "#A3A3A3"))
                .multilineTextAlignment(.center)
                .lineLimit(2)
        }
        .frame(maxWidth: .infinity)
        .padding(.horizontal, 12)
        .padding(.vertical, 16)
        .background(cardBackground)
        .scaleEffect(cardAnimation)
        .onAppear {
            withAnimation(.spring(response: 0.6, dampingFraction: 0.8).delay(animationDelay)) {
                cardAnimation = 1.0
            }
        }
    }
}

struct GoalsProgressSection: View {
    @State private var goalsAnimation = 0.0
    
    let goals = [
        ("Run 5K", 0.8, Color(hex: "#FFE135")),
        ("Lose 5kg", 0.6, Color(hex: "#A855F7")),
        ("Workout 5x/week", 0.9, Color(hex: "#F472B6"))
    ]
    
    var body: some View {
        VStack(alignment: .leading, spacing: 16) {
            Text("Goals Progress")
                .font(.system(size: 20, weight: .bold))
                .foregroundColor(.white)
            
            VStack(spacing: 16) {
                ForEach(Array(goals.enumerated()), id: \.offset) { index, goal in
                    GoalProgressCard(
                        title: goal.0,
                        progress: goal.1,
                        color: goal.2,
                        animationDelay: Double(index) * 0.2
                    )
                }
            }
        }
        .onAppear {
            withAnimation(.easeOut(duration: 1.0).delay(1.2)) {
                goalsAnimation = 1.0
            }
        }
    }
}

struct GoalProgressCard: View {
    let title: String
    let progress: Double
    let color: Color
    let animationDelay: Double
    
    @State private var progressAnimation = 0.0
    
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
                Text(title)
                    .font(.system(size: 16, weight: .bold))
                    .foregroundColor(.white)
                
                Spacer()
                
                Text("\(Int(progress * 100))%")
                    .font(.system(size: 14, weight: .medium))
                    .foregroundColor(color)
            }
            
            GeometryReader { geometry in
                ZStack(alignment: .leading) {
                    Rectangle()
                        .fill(Color(hex: "#2a2a2a"))
                        .frame(height: 8)
                        .cornerRadius(4)
                    
                    Rectangle()
                        .fill(color)
                        .frame(width: geometry.size.width * progress * progressAnimation, height: 8)
                        .cornerRadius(4)
                        .animation(.easeOut(duration: 1.5), value: progressAnimation)
                }
            }
            .frame(height: 8)
        }
        .frame(maxWidth: .infinity)
        .padding(.horizontal, 12)
        .padding(.vertical, 16)
        .background(cardBackground)
        .onAppear {
            withAnimation(.easeOut(duration: 1.5).delay(animationDelay)) {
                progressAnimation = 1.0
            }
        }
    }
}

#Preview {
    ProgressView()
}
