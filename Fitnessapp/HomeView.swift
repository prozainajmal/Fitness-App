//
//  HomeView.swift
//  Fitnessapp
//
//  Created by Zain Ajmal on 30/08/2025.
//

import SwiftUI

struct HomeView: View {
    @State private var animateCards = false
    @State private var progressAnimation = 0.0
    @State private var stepsCount = 0
    @State private var caloriesCount = 0
    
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
                // Header
                HeaderView()
                
                // Main content
                ScrollView {
                    VStack(spacing: 24) {
                        // Welcome section
                        WelcomeSection()
                        
                        // Progress cards
                        ProgressCardsSection()
                        
                        // Weekly chart
                        WeeklyChartSection()
                        
                        // Quick actions
                        QuickActionsSection()
                        
                        // Recent workouts
                        RecentWorkoutsSection()
                    }
                    .padding(.horizontal, 20)
                    .padding(.bottom, 20)
                }
            }
        }
        .onAppear {
            startAnimations()
        }
    }
    
    private func startAnimations() {
        withAnimation(.easeOut(duration: 0.8).delay(0.2)) {
            animateCards = true
        }
        
        // Animate progress values
        withAnimation(.easeOut(duration: 2.0).delay(0.5)) {
            progressAnimation = 1.0
        }
        
        // Animate counters
        animateCounter(to: 8432, duration: 2.0, delay: 0.8) { value in
            stepsCount = value
        }
        
        animateCounter(to: 1247, duration: 2.0, delay: 1.0) { value in
            caloriesCount = value
        }
    }
    
    private func animateCounter(to target: Int, duration: Double, delay: Double, completion: @escaping (Int) -> Void) {
        DispatchQueue.main.asyncAfter(deadline: .now() + delay) {
            let steps = 60
            let stepValue = target / steps
            let stepDuration = duration / Double(steps)
            
            for i in 1...steps {
                DispatchQueue.main.asyncAfter(deadline: .now() + stepDuration * Double(i)) {
                    completion(min(i * stepValue, target))
                }
            }
        }
    }
}

struct HeaderView: View {
    @State private var greetingOpacity = 0.0
    
    var body: some View {
        HStack {
            VStack(alignment: .leading, spacing: 4) {
                Text("Good Morning")
                    .font(.system(size: 16, weight: .medium))
                    .foregroundColor(Color(hex: "#A3A3A3"))
                    .opacity(greetingOpacity)
                
                Text("Alex Johnson")
                    .font(.system(size: 24, weight: .bold))
                    .foregroundColor(.white)
                    .opacity(greetingOpacity)
            }
            
            Spacer()
            
            // Profile image with animation
            ZStack {
                Circle()
                    .fill(
                        LinearGradient(
                            colors: [
                                Color(hex: "#FFE135"),
                                Color(hex: "#B8E635")
                            ],
                            startPoint: .topLeading,
                            endPoint: .bottomTrailing
                        )
                    )
                    .frame(width: 50, height: 50)
                    .scaleEffect(greetingOpacity)
                
                Image(systemName: "person.fill")
                    .font(.system(size: 20, weight: .medium))
                    .foregroundColor(.black)
                    .opacity(greetingOpacity)
            }
        }
        .padding(.horizontal, 20)
        .padding(.top, 10)
        .onAppear {
            withAnimation(.easeOut(duration: 0.8)) {
                greetingOpacity = 1.0
            }
        }
    }
}

struct WelcomeSection: View {
    @State private var progressAnimation = 0.0
    
    var body: some View {
        VStack(alignment: .leading, spacing: 16) {
            Text("Today's Progress")
                .font(.system(size: 20, weight: .bold))
                .foregroundColor(.white)
            
            HStack(spacing: 16) {
                // Steps card
                AnimatedProgressCard(
                    title: "Steps",
                    value: "8,432",
                    target: "10,000",
                    progress: 0.84,
                    gradient: [Color(hex: "#FFE135"), Color(hex: "#B8E635")],
                    icon: "figure.walk",
                    progressAnimation: progressAnimation
                )
                
                // Calories card
                AnimatedProgressCard(
                    title: "Calories",
                    value: "1,247",
                    target: "2,000",
                    progress: 0.62,
                    gradient: [Color(hex: "#A855F7"), Color(hex: "#3B82F6")],
                    icon: "flame.fill",
                    progressAnimation: progressAnimation
                )
            }
        }
        .onAppear {
            withAnimation(.easeOut(duration: 2.0).delay(0.5)) {
                progressAnimation = 1.0
            }
        }
    }
}

struct AnimatedProgressCard: View {
    let title: String
    let value: String
    let target: String
    let progress: Double
    let gradient: [Color]
    let icon: String
    let progressAnimation: Double
    
    private var progressGradient: LinearGradient {
        LinearGradient(
            colors: gradient,
            startPoint: .leading,
            endPoint: .trailing
        )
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
                Image(systemName: icon)
                    .font(.system(size: 16, weight: .medium))
                    .foregroundColor(gradient[0])
                
                Spacer()
                
                Text(title)
                    .font(.system(size: 14, weight: .medium))
                    .foregroundColor(Color(hex: "#A3A3A3"))
            }
            
            Text(value)
                .font(.system(size: 24, weight: .bold))
                .foregroundColor(.white)
            
            Text("of \(target)")
                .font(.system(size: 12, weight: .medium))
                .foregroundColor(Color(hex: "#A3A3A3"))
            
            // Animated progress bar
            GeometryReader { geometry in
                ZStack(alignment: .leading) {
                    Rectangle()
                        .fill(Color(hex: "#2a2a2a"))
                        .frame(height: 6)
                        .cornerRadius(3)
                    
                    Rectangle()
                        .fill(progressGradient)
                        .frame(width: geometry.size.width * progress * progressAnimation, height: 6)
                        .cornerRadius(3)
                        .animation(.easeOut(duration: 1.5), value: progressAnimation)
                }
            }
            .frame(height: 6)
        }
        .padding(20)
        .background(backgroundStyle)
    }
}

struct ProgressCardsSection: View {
    @State private var workoutProgress = 0.0
    @State private var distanceProgress = 0.0
    
    var body: some View {
        VStack(alignment: .leading, spacing: 16) {
            Text("Weekly Overview")
                .font(.system(size: 20, weight: .bold))
                .foregroundColor(.white)
            
            HStack(spacing: 16) {
                // Workout time
                AnimatedCircularProgressCard(
                    title: "Workout Time",
                    value: "45",
                    unit: "min",
                    progress: 0.75,
                    gradient: [Color(hex: "#F472B6"), Color(hex: "#FFE135")],
                    progressAnimation: workoutProgress
                )
                
                // Distance
                AnimatedCircularProgressCard(
                    title: "Distance",
                    value: "3.2",
                    unit: "km",
                    progress: 0.64,
                    gradient: [Color(hex: "#3B82F6"), Color(hex: "#A855F7")],
                    progressAnimation: distanceProgress
                )
            }
        }
        .onAppear {
            withAnimation(.easeOut(duration: 2.0).delay(1.0)) {
                workoutProgress = 1.0
            }
            withAnimation(.easeOut(duration: 2.0).delay(1.2)) {
                distanceProgress = 1.0
            }
        }
    }
}

struct AnimatedCircularProgressCard: View {
    let title: String
    let value: String
    let unit: String
    let progress: Double
    let gradient: [Color]
    let progressAnimation: Double
    
    private var circleGradient: LinearGradient {
        LinearGradient(
            colors: gradient,
            startPoint: .topLeading,
            endPoint: .bottomTrailing
        )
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
        VStack(spacing: 16) {
            ZStack {
                // Background circle
                Circle()
                    .stroke(Color(hex: "#2a2a2a"), lineWidth: 8)
                    .frame(width: 80, height: 80)
                
                // Animated progress circle
                Circle()
                    .trim(from: 0, to: progress * progressAnimation)
                    .stroke(circleGradient, style: StrokeStyle(lineWidth: 8, lineCap: .round))
                    .frame(width: 80, height: 80)
                    .rotationEffect(.degrees(-90))
                    .animation(.easeOut(duration: 1.5), value: progressAnimation)
                
                VStack(spacing: 2) {
                    Text(value)
                        .font(.system(size: 16, weight: .bold))
                        .foregroundColor(.white)
                    
                    Text(unit)
                        .font(.system(size: 10, weight: .medium))
                        .foregroundColor(Color(hex: "#A3A3A3"))
                }
            }
            
            Text(title)
                .font(.system(size: 12, weight: .medium))
                .foregroundColor(Color(hex: "#A3A3A3"))
                .multilineTextAlignment(.center)
        }
        .frame(maxWidth: .infinity)
        .padding(20)
        .background(backgroundStyle)
    }
}

struct WeeklyChartSection: View {
    @State private var chartAnimation = 0.0
    
    let weeklyData = [
        ("Mon", 0.6),
        ("Tue", 0.8),
        ("Wed", 0.4),
        ("Thu", 0.9),
        ("Fri", 0.7),
        ("Sat", 0.5),
        ("Sun", 0.3)
    ]
    
    private var chartGradient: LinearGradient {
        LinearGradient(
            colors: [Color(hex: "#FFE135"), Color(hex: "#B8E635")],
            startPoint: .bottom,
            endPoint: .top
        )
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
        VStack(alignment: .leading, spacing: 16) {
            Text("Weekly Activity")
                .font(.system(size: 20, weight: .bold))
                .foregroundColor(.white)
            
            HStack(alignment: .bottom, spacing: 8) {
                ForEach(Array(weeklyData.enumerated()), id: \.offset) { index, data in
                    VStack(spacing: 8) {
                        // Animated bar
                        RoundedRectangle(cornerRadius: 4)
                            .fill(chartGradient)
                            .frame(width: 30, height: 120 * data.1 * chartAnimation)
                            .animation(.easeOut(duration: 1.0).delay(Double(index) * 0.1), value: chartAnimation)
                        
                        Text(data.0)
                            .font(.system(size: 12, weight: .medium))
                            .foregroundColor(Color(hex: "#A3A3A3"))
                    }
                }
            }
            .frame(height: 140)
            .padding(.vertical, 20)
            .padding(.horizontal, 50)
            .background(backgroundStyle)
        }
        .onAppear {
            withAnimation(.easeOut(duration: 1.5).delay(1.5)) {
                chartAnimation = 1.0
            }
        }
    }
}

struct QuickActionsSection: View {
    private let gridColumns = Array(repeating: GridItem(.flexible(), spacing: 16), count: 2)
    
    private let quickActions = [
        ("Start Workout", "play.fill", [Color(hex: "#FFE135"), Color(hex: "#B8E635")]),
        ("View Progress", "chart.bar.fill", [Color(hex: "#A855F7"), Color(hex: "#3B82F6")]),
        ("Set Goals", "target", [Color(hex: "#F472B6"), Color(hex: "#FFE135")]),
        ("Nutrition", "leaf.fill", [Color(hex: "#3B82F6"), Color(hex: "#A855F7")])
    ]
    
    var body: some View {
        VStack(alignment: .leading, spacing: 16) {
            Text("Quick Actions")
                .font(.system(size: 20, weight: .bold))
                .foregroundColor(.white)
            
            LazyVGrid(columns: gridColumns, spacing: 16) {
                ForEach(Array(quickActions.enumerated()), id: \.offset) { _, action in
                    QuickActionCard(
                        title: action.0,
                        icon: action.1,
                        gradient: action.2
                    )
                }
            }
        }
    }
}

struct QuickActionCard: View {
    let title: String
    let icon: String
    let gradient: [Color]
    
    private var circleGradient: LinearGradient {
        LinearGradient(
            colors: gradient,
            startPoint: .topLeading,
            endPoint: .bottomTrailing
        )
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
        VStack(spacing: 12) {
            ZStack {
                Circle()
                    .fill(circleGradient)
                    .frame(width: 50, height: 50)
                
                Image(systemName: icon)
                    .font(.system(size: 20, weight: .medium))
                    .foregroundColor(.white)
            }
            
            Text(title)
                .font(.system(size: 14, weight: .medium))
                .foregroundColor(.white)
                .multilineTextAlignment(.center)
        }
        .frame(maxWidth: .infinity)
        .padding(20)
        .background(backgroundStyle)
    }
}

struct RecentWorkoutsSection: View {
    var body: some View {
        VStack(alignment: .leading, spacing: 16) {
            Text("Recent Workouts")
                .font(.system(size: 20, weight: .bold))
                .foregroundColor(.white)
            
            VStack(spacing: 12) {
                WorkoutCard(
                    title: "Morning Cardio",
                    duration: "45 min",
                    calories: "320 cal",
                    date: "Today"
                )
                
                WorkoutCard(
                    title: "Strength Training",
                    duration: "60 min",
                    calories: "450 cal",
                    date: "Yesterday"
                )
                
                WorkoutCard(
                    title: "Yoga Session",
                    duration: "30 min",
                    calories: "180 cal",
                    date: "2 days ago"
                )
            }
        }
    }
}

struct WorkoutCard: View {
    let title: String
    let duration: String
    let calories: String
    let date: String
    
    private var circleGradient: LinearGradient {
        LinearGradient(
            colors: [
                Color(hex: "#FFE135").opacity(0.2),
                Color(hex: "#B8E635").opacity(0.2)
            ],
            startPoint: .topLeading,
            endPoint: .bottomTrailing
        )
    }
    
    private var backgroundStyle: some View {
        RoundedRectangle(cornerRadius: 16)
            .fill(Color(hex: "#1a1a1a"))
            .overlay(
                RoundedRectangle(cornerRadius: 16)
                    .stroke(Color(hex: "#2a2a2a"), lineWidth: 1)
            )
    }
    
    var body: some View {
        HStack(spacing: 16) {
            ZStack {
                Circle()
                    .fill(circleGradient)
                    .frame(width: 50, height: 50)
                
                Image(systemName: "figure.run")
                    .font(.system(size: 20, weight: .medium))
                    .foregroundColor(Color(hex: "#FFE135"))
            }
            
            VStack(alignment: .leading, spacing: 4) {
                Text(title)
                    .font(.system(size: 16, weight: .bold))
                    .foregroundColor(.white)
                
                HStack(spacing: 16) {
                    Text(duration)
                        .font(.system(size: 14, weight: .medium))
                        .foregroundColor(Color(hex: "#A3A3A3"))
                    
                    Text(calories)
                        .font(.system(size: 14, weight: .medium))
                        .foregroundColor(Color(hex: "#A3A3A3"))
                }
            }
            
            Spacer()
            
            Text(date)
                .font(.system(size: 12, weight: .medium))
                .foregroundColor(Color(hex: "#A3A3A3"))
        }
        .padding(16)
        .background(backgroundStyle)
    }
}



#Preview {
    HomeView()
}
