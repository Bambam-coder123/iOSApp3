//
//  AvatarPreview.swift
//  AvatarEngine_Test
//

import SwiftUI
import UIKit

struct AvatarPreview: View {
    var avatar: AvatarModel
    @State private var avatarImage: Image? = nil
    @State private var isLoading = true

    var body: some View {
        ZStack {
            if let avatarImage = avatarImage {
                avatarImage
                    .resizable()
                    .scaledToFit()
                    .clipShape(RoundedRectangle(cornerRadius: 20))
                    .shadow(radius: 10)
                    .transition(.opacity)
                    .animation(.easeInOut(duration: 0.25), value: avatarImage)
            } else if isLoading {
                RoundedRectangle(cornerRadius: 20)
                    .fill(Color.white.opacity(0.12))
                    .overlay(ProgressView("Loading...").tint(.white))
            } else {
                RoundedRectangle(cornerRadius: 20)
                    .fill(Color.red.opacity(0.15))
                    .overlay(Text("Failed to load").foregroundColor(.white))
            }
        }
        .frame(width: 180, height: 240)
        .onAppear { loadAvatar() }
        .onChange(of: avatar.seed) { _ in loadAvatar() }
        .onChange(of: avatar) { _ in /* if lots changes, optionally reload */ loadAvatar() }
    }

    private func loadAvatar() {
        isLoading = true
        avatarImage = nil

        // Build a guaranteed-working seed-only DiceBear URL
        guard let url = seedOnlyDiceBearURL(for: avatar) else {
            print("⚠️ AvatarPreview: could not build URL")
            isLoading = false
            return
        }

        print("AvatarPreview loading URL:", url.absoluteString) // paste this into browser to test

        Task {
            do {
                let (data, _) = try await URLSession.shared.data(from: url)
                if let uiImage = UIImage(data: data) {
                    if uiImage.isTransparent() {
                        print("⚠️ AvatarPreview: DiceBear returned a transparent image for seed:", avatar.seed)
                    }
                    await MainActor.run {
                        avatarImage = Image(uiImage: uiImage)
                        isLoading = false
                    }
                } else {
                    print("❌ AvatarPreview: data received but could not make UIImage (data length:", data.count, ")")
                    await MainActor.run { isLoading = false }
                }
            } catch {
                print("❌ AvatarPreview network error:", error)
                await MainActor.run { isLoading = false }
            }
        }
    }

    // MARK: - seed-only (safe) URL builder
    private func seedOnlyDiceBearURL(for avatar: AvatarModel) -> URL? {
        // style = adventurer, PNG
        var components = URLComponents(string: "https://api.dicebear.com/9.x/adventurer/png")
        components?.queryItems = [ URLQueryItem(name: "seed", value: avatar.seed) ]
        return components?.url
    }

    // (Optional) a helper that adds traits — use this when reintroducing traits,
    // but keep it commented until you're ready to test them one-by-one.
    /*
    private func diceBearURL_withTraits(for avatar: AvatarModel) -> URL? {
        var components = URLComponents(string: "https://api.dicebear.com/9.x/adventurer/png")
        var q: [URLQueryItem] = [ URLQueryItem(name: "seed", value: avatar.seed) ]
        // Add safe trait examples one at a time:
        // q.append(URLQueryItem(name: "hair", value: avatar.hair))
        // q.append(URLQueryItem(name: "eyes", value: avatar.eyes))
        // q.append(URLQueryItem(name: "eyebrows", value: avatar.eyebrows))
        // q.append(URLQueryItem(name: "mouth", value: avatar.mouth))
        // if avatar.gender.lowercased() == "male", add facialHair only when not "none"
        components?.queryItems = q
        return components?.url
    }
    */
}

// UIImage transparency helper
extension UIImage {
    func isTransparent() -> Bool {
        guard let cgImage = self.cgImage else { return false }
        guard let data = cgImage.dataProvider?.data else { return false }
        let px = CFDataGetBytePtr(data)
        let len = CFDataGetLength(data)
        for i in stride(from: 0, to: len, by: 4) {
            if px?[i+3] != 0 { return false }
        }
        return true
    }
}


