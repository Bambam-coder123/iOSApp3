import SwiftUI

struct MaleAvatarBuilderModal: View {
    @Binding var avatar: AvatarModel
    @Environment(\.dismiss) var dismiss
    @State private var reloadTrigger = false

    // Valid adventurer options (trimmed to reasonable sets)
    private let hairOptions = ["variant01","variant02","variant03","variant04"]
    private let eyesOptions = ["variant01","variant02","variant03","variant04","variant05","variant06","variant07","variant08","variant09"]
    private let eyebrowsOptions = ["variant01","variant02","variant03","variant04","variant05","variant06"]
    private let mouthOptions = ["variant01","variant02","variant03","variant04","variant05","variant06"]
    private let skinOptions = ["variant01","variant02","variant03","variant04"]
    private let accessoriesOptions = ["none","variant01","variant02","variant03","variant04","variant05"]
    private let facialHairOptions = ["none","variant01","variant02","variant03","variant04"]

    var body: some View {
        ZStack {
            ContagiousGradients.background.ignoresSafeArea()

            VStack(spacing: 20) {
                HStack {
                    Spacer()
                    Button(action: { dismiss() }) {
                        Image(systemName: "xmark.circle.fill")
                            .font(.system(size: 26))
                            .foregroundColor(.white.opacity(0.8))
                    }
                    .padding(.trailing, 20)
                }

                Text("Customize Your Avatar")
                    .font(ContagiousFonts.headline)
                    .foregroundColor(.white)

                // Preview
                AvatarPreview(avatar: avatar)
                    .frame(width: 160, height: 160)

                // Feature pickers (using your existing FeaturePickerPro)
                VStack(spacing: 12) {
                    FeaturePickerPro(title: "Hair", options: hairOptions, selection: $avatar.hair)
                    FeaturePickerPro(title: "Eyes", options: eyesOptions, selection: $avatar.eyes)
                    FeaturePickerPro(title: "Brows", options: eyebrowsOptions, selection: $avatar.eyebrows)
                    FeaturePickerPro(title: "Mouth", options: mouthOptions, selection: $avatar.mouth)
                    FeaturePickerPro(title: "Skin", options: skinOptions, selection: $avatar.skinColor)
                    FeaturePickerPro(title: "Accessories", options: accessoriesOptions, selection: $avatar.accessories)
                    FeaturePickerPro(title: "Facial Hair", options: facialHairOptions, selection: $avatar.facialHair)
                }
                .padding(.horizontal, 20)

                // Regenerate
                Button(action: {
                    avatar.seed = UUID().uuidString.replacingOccurrences(of: "-", with: "")
                    reloadTrigger.toggle()
                }) {
                    Text("Regenerate Avatar")
                        .contagiousPrimaryButton()
                }
                .padding(.bottom, 20)
            }
            .padding(.top, 8)
        }
    }
}

#Preview {
    MaleAvatarBuilderModal(avatar: .constant(.defaultAvatar()))
}
