import SwiftUI

/// Camera + rep counting screen with pastel card overlays.
struct ExerciseSessionView: View {
    @StateObject var viewModel: ExerciseSessionViewModel
    @Environment(\.dismiss) private var dismiss

    private var accentColor: Color {
        viewModel.exerciseType == .pushup ? .fsPushup : .fsSquat
    }

    var body: some View {
        ZStack {
            // Full-screen camera background (Phase 2)
            Color.black.ignoresSafeArea()
            VStack {
                Text("Camera Preview")
                    .foregroundStyle(.white.opacity(0.4))
                Text("Phase 2")
                    .foregroundStyle(.white.opacity(0.3))
                    .font(.fsCaption)
            }

            // Overlay UI
            VStack {
                Spacer()

                // Stats card overlay
                VStack(spacing: 16) {
                    Text(viewModel.exerciseType.displayName)
                        .font(.fsHeadline)
                        .foregroundStyle(.fsPrimary)

                    HStack(spacing: 32) {
                        VStack(spacing: 4) {
                            Text("\(viewModel.repCount)")
                                .font(.fsStat)
                                .foregroundStyle(.fsPrimary)
                            Text("Reps")
                                .font(.fsCaption)
                                .foregroundStyle(.fsSecondary)
                        }
                        VStack(spacing: 4) {
                            Text(String(format: "%.1f", viewModel.minutesEarned))
                                .font(.fsStat)
                                .foregroundStyle(.fsPrimary)
                            Text("Minutes")
                                .font(.fsCaption)
                                .foregroundStyle(.fsSecondary)
                        }
                    }

                    // Controls
                    HStack(spacing: 16) {
                        if viewModel.isSessionActive {
                            Button("Done") {
                                Task {
                                    await viewModel.stopSession()
                                    dismiss()
                                }
                            }
                            .buttonStyle(FSPillButtonStyle(bgColor: .fsSuccess, fgColor: .white))
                        } else {
                            Button("Start") {
                                viewModel.startSession()
                            }
                            .buttonStyle(FSPillButtonStyle(bgColor: accentColor, fgColor: .fsPrimary))
                        }

                        Button("Cancel") {
                            dismiss()
                        }
                        .buttonStyle(FSPillButtonStyle(bgColor: .fsSurface, fgColor: .fsSecondary))
                    }
                }
                .frame(maxWidth: .infinity)
                .fsCard(color: .fsCardBg)
                .padding(.horizontal, 16)
                .padding(.bottom, 16)
            }
        }
        .navigationBarBackButtonHidden(viewModel.isSessionActive)
    }
}
