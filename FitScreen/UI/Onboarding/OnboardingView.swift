import SwiftUI

/// First-launch onboarding — warm pastel welcome screen.
struct OnboardingView: View {
    var onComplete: () -> Void

    var body: some View {
        ZStack {
            Color.fsBackground.ignoresSafeArea()

            VStack(spacing: 0) {
                Spacer()

                // Decorative circles (matching design's organic shapes)
                ZStack {
                    Circle().fill(Color.fsCardGreen.opacity(0.6)).frame(width: 120).offset(x: -40, y: -20)
                    Circle().fill(Color.fsCardBlue.opacity(0.5)).frame(width: 90).offset(x: 50, y: 10)
                    Circle().fill(Color.fsCardYellow.opacity(0.5)).frame(width: 70).offset(x: -10, y: 40)
                    Circle().fill(Color.fsCardPink.opacity(0.5)).frame(width: 100).offset(x: 30, y: -40)

                    Image(systemName: "figure.run.circle.fill")
                        .font(.system(size: 64))
                        .foregroundStyle(.fsPrimary.opacity(0.8))
                }

                Spacer().frame(height: 40)

                Text("FitScreen")
                    .font(.fsLargeTitle)
                    .foregroundStyle(.fsPrimary)

                Text("Earn screen time\nby exercising")
                    .font(.fsBody)
                    .foregroundStyle(.fsSecondary)
                    .multilineTextAlignment(.center)
                    .padding(.top, 8)

                Spacer()

                // Permission buttons
                VStack(spacing: 12) {
                    Button("Allow Screen Time Access") {
                        // Phase 1
                    }
                    .buttonStyle(FSPillButtonStyle(bgColor: .fsCardGreen, fgColor: .fsPrimary))

                    Button("Allow Camera Access") {
                        // Phase 2
                    }
                    .buttonStyle(FSPillButtonStyle(bgColor: .fsCardBlue, fgColor: .fsPrimary))

                    Button("Get Started") {
                        onComplete()
                    }
                    .buttonStyle(FSPillButtonStyle(bgColor: .fsAccent, fgColor: .white))
                    .padding(.top, 4)
                }
                .padding(.horizontal, 40)
                .padding(.bottom, 48)
            }
        }
    }
}
