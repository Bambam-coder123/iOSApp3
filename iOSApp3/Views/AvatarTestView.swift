


import SwiftUI

struct AvatarTestView: View {
    @State private var avatar = AvatarModel.defaultAvatar()
    @State private var showingModal = false

    var body: some View {
        ZStack {
            ContagiousGradients.background.ignoresSafeArea()

            VStack(spacing: 25) {
                Text("Welcome to Your Avatar Journey!")
                    .font(ContagiousFonts.headline)
                    .foregroundColor(.white)
                    .multilineTextAlignment(.center)
                    .padding(.top, 40)
                    .padding(.horizontal)

                Text("Your avatar is your digital self — let’s bring them to life. Select your gender below to begin building.")
                    .font(ContagiousFonts.body)
                    .foregroundColor(.white.opacity(0.85))
                    .multilineTextAlignment(.center)
                    .padding(.horizontal, 40)
                    .padding(.bottom, 10)

                Picker("Gender", selection: $avatar.gender) {
                    Text("Male").tag("male")
                    Text("Female").tag("female")
                }
                .pickerStyle(.segmented)
                .padding(.horizontal, 60)

                // Use AvatarPreview (self-contained)
                AvatarPreview(avatar: avatar)
                    .id(avatar.seed + avatar.hair + avatar.eyes + avatar.eyebrows + avatar.mouth + avatar.skinColor + avatar.accessories + avatar.facialHair)

                Spacer()

                Button(action: { showingModal = true }) {
                    Text("Customize Avatar")
                        .contagiousPrimaryButton()
                }
                .padding(.bottom, 40)
            }
        }
        .sheet(isPresented: $showingModal) {
            // open gender-specific modal but both use the same adventurer traits; female has no facialHair by default
            if avatar.gender.lowercased() == "male" {
                MaleAvatarBuilderModal(avatar: $avatar)
            } else {
                FemaleAvatarBuilderModal(avatar: $avatar)
            }
        }
    }
}

#Preview {
    AvatarTestView()
}

