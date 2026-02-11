//
//  Theme.swift
//  Foodie
//
//  Central theme system for fonts and colors
//

import SwiftUI

// MARK: - Colors
extension Color {
    /// Pastel yellow background color for the entire app
    static let appCream = Color(red: 1.0, green: 0.98, blue: 0.85)
}

// MARK: - View Modifiers
extension View {
    /// Applies monospaced font design to text
    func monospacedFont() -> some View {
        self.fontDesign(.monospaced)
    }
    
    /// Applies cream background to the entire view, including safe areas
    func appBackground() -> some View {
        self.background(Color.appCream)
            .ignoresSafeArea()
    }
}

// MARK: - Text Style Extensions
extension Text {
    /// Creates text with monospaced design
    func monospaced() -> Text {
        self.fontDesign(.monospaced)
    }
}

// MARK: - Font Extensions
extension Font {
    /// Monospaced headline font
    static let monospacedHeadline = Font.system(.headline, design: .monospaced)
    
    /// Monospaced body font
    static let monospacedBody = Font.system(.body, design: .monospaced)
    
    /// Monospaced title font
    static let monospacedTitle = Font.system(.title, design: .monospaced)
    
    /// Monospaced title2 font
    static let monospacedTitle2 = Font.system(.title2, design: .monospaced)
    
    /// Monospaced caption font
    static let monospacedCaption = Font.system(.caption, design: .monospaced)
    
    /// Monospaced subheadline font
    static let monospacedSubheadline = Font.system(.subheadline, design: .monospaced)
}

