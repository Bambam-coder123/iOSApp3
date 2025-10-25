//
//  FeaturePickerPro.swift
//  AvatarEngine_Test
//
//  Created by Mac User on 2025-10-24.
//

// FeaturePickerPro.swift
// Polished horizontal option selector with glass + glow + haptic

import SwiftUI

struct FeaturePickerPro: View {
    var title: String
    var options: [String]
    @Binding var selection: String

    // small animation/haptics
    @State private var pressedOption: String? = nil

    var body: some View {
        VStack(spacing: 8) {
            Text(title)
                .font(ContagiousFonts.subheadline)
                .foregroundColor(.white)

            ScrollView(.horizontal, showsIndicators: false) {
                HStack(spacing: 12) {
                    ForEach(options, id: \.self) { option in
                        Button(action: {
                            // haptic
                            let h = UIImpactFeedbackGenerator(style: .soft)
                            h.impactOccurred()
                            withAnimation(.spring(response: 0.28, dampingFraction: 0.7, blendDuration: 0)) {
                                selection = option
                                pressedOption = option
                            }
                            // slight reset of pressedOption for visual effect
                            DispatchQueue.main.asyncAfter(deadline: .now() + 0.18) {
                                pressedOption = nil
                            }
                        }) {
                            Text(displayLabel(option))
                                .font(ContagiousFonts.subheadline)
                                .lineLimit(1)
                                .padding(.vertical, 10)
                                .padding(.horizontal, 16)
                                .background(
                                    ZStack {
                                        // glass capsule base
                                        Capsule()
                                            .fill(.ultraThinMaterial)
                                        // neon glow when selected
                                        Capsule()
                                            .stroke(glowColor(for: option), lineWidth: selection == option ? 2.5 : 0.8)
                                            .shadow(color: glowColor(for: option).opacity(selection == option ? 0.45 : 0.0), radius: selection == option ? 8 : 0, x: 0, y: 4)
                                    }
                                )
                                .foregroundColor(selection == option ? .black : .white)
                                .scaleEffect(pressedOption == option ? 0.98 : (selection == option ? 1.03 : 1.0))
                        }
                        .buttonStyle(.plain)
                    }
                }
                .padding(.vertical, 4)
                .padding(.horizontal, 6)
            }
            .frame(minWidth: 240)
        }
        .frame(minWidth: 160)
    }

    func displayLabel(_ s: String) -> String {
        // Make variants prettier: variant01 -> V1 or short codes
        if s.lowercased().starts(with: "variant") {
            return s.replacingOccurrences(of: "variant", with: "v").capitalized
        }
        return s.replacingOccurrences(of: "_", with: " ").capitalized
    }

    func glowColor(for option: String) -> Color {
        if selection == option {
            return Color.purple.opacity(0.9)
        } else {
            return Color.white.opacity(0.0)
        }
    }
}

