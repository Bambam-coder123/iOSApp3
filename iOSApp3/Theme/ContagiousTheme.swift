//
//  ContagiousTheme.swift
//  PROTOTYPE_TRIAL1_iOSApp
//
//  Created by Virgil Holder on 2025-10-12.
//

import SwiftUI

// MARK: - Color & Gradient Constants

struct ContagiousColors {
    static let red = Color(red: 1.0, green: 0.1, blue: 0.1)        // Vivid red
    static let white = Color.white
    static let grayLight = Color.white.opacity(0.7)
    static let blackOverlay = Color.black.opacity(0.4)
    static let gradientTop = Color(red: 0.9, green: 0.0, blue: 0.2)
    static let gradientBottom = Color(red: 0.1, green: 0.1, blue: 0.5)
    static let green = Color(red: 0.0, green: 0.8, blue: 0.4)
}

struct ContagiousGradients {
    static let background = LinearGradient(
        colors: [ContagiousColors.gradientTop, ContagiousColors.gradientBottom],
        startPoint: .topLeading,
        endPoint: .bottomTrailing
    )

    static let buttonShine = LinearGradient(
        colors: [Color.white.opacity(0.4), Color.white.opacity(0.1)],
        startPoint: .top,
        endPoint: .bottom
    )
}

// MARK: - Typography

struct ContagiousFonts {
    static let title2 = Font.system(size: 20, weight: .semibold)
    static let headline = Font.system(size: 22, weight: .bold, design: .rounded)
    static let subheadline = Font.system(size: 16, weight: .medium, design: .rounded)
    static let body = Font.system(size: 15, weight: .regular, design: .rounded)
}

// MARK: - Button Styles

struct ContagiousPrimaryButtonStyle: ButtonStyle {
    func makeBody(configuration: Configuration) -> some View {
        configuration.label
            .font(ContagiousFonts.headline)
            .padding()
            .frame(maxWidth: .infinity)
            .background(
                RoundedRectangle(cornerRadius: 12)
                    .fill(ContagiousGradients.buttonShine)
                    .overlay(
                        RoundedRectangle(cornerRadius: 12)
                            .stroke(Color.white.opacity(configuration.isPressed ? 0.2 : 0.4), lineWidth: 1)
                    )
            )
            .foregroundColor(.white)
            .opacity(configuration.isPressed ? 0.7 : 1)
            .animation(.easeOut(duration: 0.15), value: configuration.isPressed)
            .padding(.horizontal, 60)
    }
}

struct ContagiousSecondaryButtonStyle: ButtonStyle {
    func makeBody(configuration: Configuration) -> some View {
        configuration.label
            .font(ContagiousFonts.subheadline)
            .padding(10)
            .frame(maxWidth: 180)
            .background(
                RoundedRectangle(cornerRadius: 10)
                    .fill(ContagiousColors.blackOverlay)
                    .overlay(
                        RoundedRectangle(cornerRadius: 10)
                            .stroke(Color.white.opacity(0.3), lineWidth: 1)
                    )
            )
            .foregroundColor(.white)
            .opacity(configuration.isPressed ? 0.7 : 1)
            .animation(.easeOut(duration: 0.15), value: configuration.isPressed)
    }
}

// MARK: - View Extensions

extension View {
    func contagiousPrimaryButton() -> some View {
        self.buttonStyle(ContagiousPrimaryButtonStyle())
    }

    func contagiousSecondaryButton() -> some View {
        self.buttonStyle(ContagiousSecondaryButtonStyle())
    }

    func contagiousTitleStyle() -> some View {
        self.font(ContagiousFonts.headline)
            .foregroundColor(.white)
    }

    func contagiousSubtitleStyle() -> some View {
        self.font(ContagiousFonts.subheadline)
            .foregroundColor(.white.opacity(0.8))
    }
}
