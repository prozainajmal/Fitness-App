//
//  WorkoutsView.swift
//  Fitnessapp
//
//  Created by Zain Ajmal on 30/08/2025.
//

import SwiftUI

struct WorkoutsView: View {
    @State private var selectedCategory = 0
    @State private var searchText = ""
    @State private var workoutAnimation = 0.0
    
    let categories = ["All", "Cardio", "Strength", "Yoga", "HIIT", "Flexibility"]
    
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
            
            VStack(spacing: 0) {
                // Header
                WorkoutHeaderView()
                
                // Search bar
                SearchBarView(searchText: $searchText)
                
                // Category selector
                CategorySelectorView(selectedCategory: $selectedCategory, categories: categories)
                
                // Main content
                ScrollView {
                    VStack(spacing: 24) {
                        // Featured workouts
                        FeaturedWorkoutsSection()
                        
                        // Workout categories
                        WorkoutCategoriesSection()
                        
                        // Recent workouts
                        WorkoutHistorySection()
                        
                        // Quick start
                        QuickStartSection()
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
        withAnimation(.easeOut(duration: 1.0).delay(0.3)) {
            workoutAnimation = 1.0
        }
    }
}

struct WorkoutHeaderView: View {
    @State private var headerOpacity = 0.0
    
    var body: some View {
        HStack {
            VStack(alignment: .leading, spacing: 4) {
                Text("Workouts")
                    .font(.system(size: 28, weight: .bold))
                    .foregroundColor(.white)
                    .opacity(headerOpacity)
                
                Text("Choose your next challenge")
                    .font(.system(size: 16, weight: .medium))
                    .foregroundColor(Color(hex: "#A3A3A3"))
                    .opacity(headerOpacity)
            }
            
            Spacer()
            
            // Workout stats
            VStack(alignment: .trailing, spacing: 4) {
                Text("12")
                    .font(.system(size: 20, weight: .bold))
                    .foregroundColor(Color(hex: "#FFE135"))
                    .opacity(headerOpacity)
                
                Text("This Week")
                    .font(.system(size: 12, weight: .medium))
                    .foregroundColor(Color(hex: "#A3A3A3"))
                    .opacity(headerOpacity)
            }
        }
        .padding(.horizontal, 20)
        .padding(.top, 10)
        .onAppear {
            withAnimation(.easeOut(duration: 0.8)) {
                headerOpacity = 1.0
            }
        }
    }
}

struct SearchBarView: View {
    @Binding var searchText: String
    
    private var searchBackground: some View {
        RoundedRectangle(cornerRadius: 20)
            .fill(Color(hex: "#1a1a1a"))
            .overlay(
                RoundedRectangle(cornerRadius: 20)
                    .stroke(Color(hex: "#2a2a2a"), lineWidth: 1)
            )
    }
    
    var body: some View {
        HStack {
            Image(systemName: "magnifyingglass")
                .foregroundColor(Color(hex: "#A3A3A3"))
            
            TextField("Search workouts...", text: $searchText)
                .foregroundColor(.white)
                .font(.system(size: 16, weight: .medium))
            
            if !searchText.isEmpty {
                Button(action: {
                    searchText = ""
                }) {
                    Image(systemName: "xmark.circle.fill")
                        .foregroundColor(Color(hex: "#A3A3A3"))
                }
            }
        }
        .padding(.horizontal, 16)
        .padding(.vertical, 12)
        .background(searchBackground)
        .padding(.horizontal, 20)
        .padding(.top, 16)
    }
}

struct CategoryButton: View {
    let title: String
    let isSelected: Bool
    let selectedGradient: LinearGradient
    let action: () -> Void
    
    private var textColor: Color {
        isSelected ? .black : Color(hex: "#A3A3A3")
    }
    
    private var backgroundFill: some ShapeStyle {
        isSelected ? AnyShapeStyle(selectedGradient) : AnyShapeStyle(Color.clear)
    }
    
    private var strokeColor: Color {
        isSelected ? Color.clear : Color(hex: "#2a2a2a")
    }
    
    var body: some View {
        Button(action: action) {
            Text(title)
                .font(.system(size: 14, weight: .medium))
                .foregroundColor(textColor)
                .padding(.horizontal, 16)
                .padding(.vertical, 8)
                .background(
                    RoundedRectangle(cornerRadius: 20)
                        .fill(backgroundFill)
                )
                .overlay(
                    RoundedRectangle(cornerRadius: 20)
                        .stroke(strokeColor, lineWidth: 1)
                )
        }
    }
}

struct CategorySelectorView: View {
    @Binding var selectedCategory: Int
    let categories: [String]
    
    private var selectedGradient: LinearGradient {
        LinearGradient(
            colors: [Color(hex: "#FFE135"), Color(hex: "#B8E635")],
            startPoint: .leading,
            endPoint: .trailing
        )
    }
    
    var body: some View {
        ScrollView(.horizontal, showsIndicators: false) {
            HStack(spacing: 12) {
                ForEach(0..<categories.count, id: \.self) { index in
                    CategoryButton(
                        title: categories[index],
                        isSelected: selectedCategory == index,
                        selectedGradient: selectedGradient,
                        action: {
                            withAnimation(.easeInOut(duration: 0.3)) {
                                selectedCategory = index
                            }
                        }
                    )
                }
            }
            .padding(.horizontal, 20)
        }
        .padding(.top, 16)
    }
}

struct FeaturedWorkoutsSection: View {
    @State private var featuredAnimation = 0.0
    
    let featuredWorkouts = [
        ("Morning Cardio", "30 min", "High intensity cardio workout", "🔥", [Color(hex: "#FFE135"), Color(hex: "#B8E635")]),
        ("Strength Training", "45 min", "Full body strength workout", "💪", [Color(hex: "#A855F7"), Color(hex: "#3B82F6")]),
        ("Yoga Flow", "25 min", "Relaxing yoga session", "🧘‍♀️", [Color(hex: "#F472B6"), Color(hex: "#FFE135")])
    ]
    
    var body: some View {
        VStack(alignment: .leading, spacing: 16) {
            Text("Featured Workouts")
                .font(.system(size: 20, weight: .bold))
                .foregroundColor(.white)
            
            ScrollView(.horizontal, showsIndicators: false) {
                HStack(spacing: 16) {
                    ForEach(Array(featuredWorkouts.enumerated()), id: \.offset) { index, workout in
                        FeaturedWorkoutCard(
                            title: workout.0,
                            duration: workout.1,
                            description: workout.2,
                            emoji: workout.3,
                            gradient: workout.4,
                            animationDelay: Double(index) * 0.2
                        )
                    }
                }
                .padding(.horizontal, 20)
            }
        }
        .onAppear {
            withAnimation(.easeOut(duration: 1.0).delay(0.5)) {
                featuredAnimation = 1.0
            }
        }
    }
}

struct FeaturedWorkoutCard: View {
    let title: String
    let duration: String
    let description: String
    let emoji: String
    let gradient: [Color]
    let animationDelay: Double
    
    @State private var cardAnimation = 0.0
    
    private var cardGradient: LinearGradient {
        LinearGradient(
            colors: gradient,
            startPoint: .topLeading,
            endPoint: .bottomTrailing
        )
    }
    
    private var durationBackground: some View {
        RoundedRectangle(cornerRadius: 8)
            .fill(Color.black.opacity(0.3))
    }
    
    private var buttonBackground: some View {
        RoundedRectangle(cornerRadius: 18)
            .fill(Color.white)
    }
    
    var body: some View {
        VStack(alignment: .leading, spacing: 16) {
            HStack {
                Text(emoji)
                    .font(.system(size: 24))
                
                Spacer()
                
                Text(duration)
                    .font(.system(size: 12, weight: .medium))
                    .foregroundColor(.white)
                    .padding(.horizontal, 8)
                    .padding(.vertical, 4)
                    .background(durationBackground)
            }
            
            VStack(alignment: .leading, spacing: 8) {
                Text(title)
                    .font(.system(size: 18, weight: .bold))
                    .foregroundColor(.white)
                
                Text(description)
                    .font(.system(size: 14, weight: .medium))
                    .foregroundColor(Color(hex: "#A3A3A3"))
                    .lineLimit(2)
            }
            
            Button(action: {
                // Start workout action
            }) {
                Text("Start")
                    .font(.system(size: 14, weight: .bold))
                    .foregroundColor(.black)
                    .frame(maxWidth: .infinity)
                    .frame(height: 36)
                    .background(buttonBackground)
            }
        }
        .padding(20)
        .frame(width: 200)
        .background(
            RoundedRectangle(cornerRadius: 20)
                .fill(cardGradient)
        )
        .scaleEffect(cardAnimation)
        .onAppear {
            withAnimation(.spring(response: 0.6, dampingFraction: 0.8).delay(animationDelay)) {
                cardAnimation = 1.0
            }
        }
    }
}

struct WorkoutCategoriesSection: View {
    @State private var categoriesAnimation = 0.0
    
    private let gridColumns = Array(repeating: GridItem(.flexible(), spacing: 16), count: 2)
    
    let workoutCategories = [
        ("Cardio", "🏃‍♂️", "12 workouts", [Color(hex: "#FFE135"), Color(hex: "#B8E635")]),
        ("Strength", "💪", "8 workouts", [Color(hex: "#A855F7"), Color(hex: "#3B82F6")]),
        ("Yoga", "🧘‍♀️", "6 workouts", [Color(hex: "#F472B6"), Color(hex: "#FFE135")]),
        ("HIIT", "⚡", "10 workouts", [Color(hex: "#3B82F6"), Color(hex: "#A855F7")])
    ]
    
    var body: some View {
        VStack(alignment: .leading, spacing: 16) {
            Text("Workout Categories")
                .font(.system(size: 20, weight: .bold))
                .foregroundColor(.white)
            
            LazyVGrid(columns: gridColumns, spacing: 16) {
                ForEach(Array(workoutCategories.enumerated()), id: \.offset) { index, category in
                    WorkoutCategoryCard(
                        title: category.0,
                        emoji: category.1,
                        count: category.2,
                        gradient: category.3,
                        animationDelay: Double(index) * 0.1
                    )
                }
            }
        }
        .onAppear {
            withAnimation(.easeOut(duration: 1.0).delay(0.8)) {
                categoriesAnimation = 1.0
            }
        }
    }
}

struct WorkoutCategoryCard: View {
    let title: String
    let emoji: String
    let count: String
    let gradient: [Color]
    let animationDelay: Double
    
    @State private var cardAnimation = 0.0
    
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
                Circle()
                    .fill(circleGradient)
                    .frame(width: 60, height: 60)
                
                Text(emoji)
                    .font(.system(size: 24))
            }
            
            VStack(spacing: 4) {
                Text(title)
                    .font(.system(size: 16, weight: .bold))
                    .foregroundColor(.white)
                
                Text(count)
                    .font(.system(size: 12, weight: .medium))
                    .foregroundColor(Color(hex: "#A3A3A3"))
            }
        }
        .frame(maxWidth: .infinity)
        .padding(20)
        .background(backgroundStyle)
        .scaleEffect(cardAnimation)
        .onAppear {
            withAnimation(.spring(response: 0.6, dampingFraction: 0.8).delay(animationDelay)) {
                cardAnimation = 1.0
            }
        }
    }
}

struct WorkoutHistorySection: View {
    @State private var recentAnimation = 0.0
    
    let recentWorkouts = [
        ("Morning Cardio", "Today", "30 min", "320 cal", "🔥"),
        ("Strength Training", "Yesterday", "45 min", "450 cal", "💪"),
        ("Yoga Session", "2 days ago", "25 min", "180 cal", "🧘‍♀️"),
        ("HIIT Workout", "3 days ago", "20 min", "280 cal", "⚡")
    ]
    
    var body: some View {
        VStack(alignment: .leading, spacing: 16) {
            Text("Recent Workouts")
                .font(.system(size: 20, weight: .bold))
                .foregroundColor(.white)
            
            VStack(spacing: 12) {
                ForEach(Array(recentWorkouts.enumerated()), id: \.offset) { index, workout in
                    WorkoutHistoryCard(
                        title: workout.0,
                        date: workout.1,
                        duration: workout.2,
                        calories: workout.3,
                        emoji: workout.4,
                        animationDelay: Double(index) * 0.1
                    )
                }
            }
        }
        .onAppear {
            withAnimation(.easeOut(duration: 1.0).delay(1.0)) {
                recentAnimation = 1.0
            }
        }
    }
}

struct WorkoutHistoryCard: View {
    let title: String
    let date: String
    let duration: String
    let calories: String
    let emoji: String
    let animationDelay: Double
    
    @State private var cardAnimation = 0.0
    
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
    
    private var cardBackground: some View {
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
                
                Text(emoji)
                    .font(.system(size: 20))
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
        .background(cardBackground)
        .offset(x: cardAnimation == 0 ? -50 : 0)
        .opacity(cardAnimation)
        .onAppear {
            withAnimation(.easeOut(duration: 0.6).delay(animationDelay)) {
                cardAnimation = 1.0
            }
        }
    }
}

struct QuickStartSection: View {
    @State private var quickStartAnimation = 0.0
    
    private var quickStartGradient: LinearGradient {
        LinearGradient(
            colors: [Color(hex: "#FFE135").opacity(0.1), Color(hex: "#B8E635").opacity(0.1)],
            startPoint: .topLeading,
            endPoint: .bottomTrailing
        )
    }
    
    private var quickStartBackground: some View {
        RoundedRectangle(cornerRadius: 20)
            .fill(quickStartGradient)
            .overlay(
                RoundedRectangle(cornerRadius: 20)
                    .stroke(Color(hex: "#FFE135").opacity(0.3), lineWidth: 1)
            )
    }
    
    var body: some View {
        VStack(alignment: .leading, spacing: 16) {
            Text("Quick Start")
                .font(.system(size: 20, weight: .bold))
                .foregroundColor(.white)
            
            Button(action: {
                // Quick start action
            }) {
                HStack {
                    VStack(alignment: .leading, spacing: 8) {
                        Text("Start Random Workout")
                            .font(.system(size: 18, weight: .bold))
                            .foregroundColor(.white)
                        
                        Text("Let us choose for you")
                            .font(.system(size: 14, weight: .medium))
                            .foregroundColor(Color(hex: "#A3A3A3"))
                    }
                    
                    Spacer()
                    
                    Image(systemName: "play.circle.fill")
                        .font(.system(size: 40))
                        .foregroundColor(Color(hex: "#FFE135"))
                }
                .padding(20)
                .background(quickStartBackground)
            }
        }
        .onAppear {
            withAnimation(.easeOut(duration: 1.0).delay(1.2)) {
                quickStartAnimation = 1.0
            }
        }
    }
}

#Preview {
    WorkoutsView()
}
