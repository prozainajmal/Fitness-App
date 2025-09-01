//
//  ColorExtension.swift
//  Fitnessapp
//
//  Created by Zain Ajmal on 30/08/2025.
//

import SwiftUI

extension Color {
    init(hex: String) {
        let hex = hex.trimmingCharacters(in: CharacterSet.alphanumerics.inverted)
        var int: UInt64 = 0
        Scanner(string: hex).scanHexInt64(&int)
        let a, r, g, b: UInt64
        switch hex.count {
        case 3: // RGB (12-bit)
            (a, r, g, b) = (255, (int >> 8) * 17, (int >> 4 & 0xF) * 17, (int & 0xF) * 17)
        case 6: // RGB (24-bit)
            (a, r, g, b) = (255, int >> 16, int >> 8 & 0xFF, int & 0xFF)
        case 8: // ARGB (32-bit)
            (a, r, g, b) = (int >> 24, int >> 16 & 0xFF, int >> 8 & 0xFF, int & 0xFF)
        default:
            (a, r, g, b) = (1, 1, 1, 0)
        }
        
        self.init(
            .sRGB,
            red: Double(r) / 255,
            green: Double(g) / 255,
            blue:  Double(b) / 255,
            opacity: Double(a) / 255
        )
    }
    
    // Design system colors
    static let fitnessBackground = Color(hex: "#000000")
    static let fitnessSecondary = Color(hex: "#1a1a1a")
    static let fitnessTertiary = Color(hex: "#2a2a2a")
    static let fitnessYellow = Color(hex: "#FFE135")
    static let fitnessGreen = Color(hex: "#B8E635")
    static let fitnessPurple = Color(hex: "#A855F7")
    static let fitnessBlue = Color(hex: "#3B82F6")
    static let fitnessPink = Color(hex: "#F472B6")
    static let fitnessTextPrimary = Color(hex: "#FFFFFF")
    static let fitnessTextSecondary = Color(hex: "#A3A3A3")
}
