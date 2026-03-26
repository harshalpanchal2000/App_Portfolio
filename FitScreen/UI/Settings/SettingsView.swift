import SwiftUI

/// App-wide settings — pastel card layout.
struct SettingsView: View {
    @StateObject var viewModel: SettingsViewModel

    var body: some View {
        ScrollView(showsIndicators: false) {
            VStack(spacing: 16) {
                // MARK: - Rep-to-Minutes
                VStack(alignment: .leading, spacing: 16) {
                    Text("Rep-to-Minutes")
                        .font(.fsHeadline)
                        .foregroundStyle(.fsPrimary)

                    repRuleRow(
                        title: "Per Pushup",
                        value: $viewModel.repToMinutesRule.minutesPerPushup,
                        color: .fsPushup
                    )
                    repRuleRow(
                        title: "Per Squat",
                        value: $viewModel.repToMinutesRule.minutesPerSquat,
                        color: .fsSquat
                    )
                }
                .frame(maxWidth: .infinity, alignment: .leading)
                .fsCard(color: .fsCardBg)

                // MARK: - Feedback
                VStack(alignment: .leading, spacing: 12) {
                    Text("Feedback")
                        .font(.fsHeadline)
                        .foregroundStyle(.fsPrimary)

                    Toggle("Haptics on Each Rep", isOn: $viewModel.hapticsEnabled)
                        .font(.fsBody)
                        .tint(.fsCardGreen)
                    Toggle("Sound on Each Rep", isOn: $viewModel.soundEnabled)
                        .font(.fsBody)
                        .tint(.fsCardGreen)
                }
                .frame(maxWidth: .infinity, alignment: .leading)
                .fsCard(color: .fsCardBg)

                // MARK: - Data & Privacy
                VStack(alignment: .leading, spacing: 12) {
                    Text("Data & Privacy")
                        .font(.fsHeadline)
                        .foregroundStyle(.fsPrimary)

                    Button("Export Data (JSON)") {
                        // Phase 3
                    }
                    .buttonStyle(FSPillButtonStyle(bgColor: .fsSurface, fgColor: .fsPrimary))

                    Button("Clear All Data") {
                        // Phase 3
                    }
                    .buttonStyle(FSPillButtonStyle(bgColor: .fsCardPink, fgColor: .fsPrimary))

                    Text("All data stays on your device. No video or pose data is stored or transmitted. Only aggregated rep counts and screen-time stats are saved locally.")
                        .font(.fsCaption)
                        .foregroundStyle(.fsSecondary)
                        .padding(.top, 4)
                }
                .frame(maxWidth: .infinity, alignment: .leading)
                .fsCard(color: .fsCardBg)
            }
            .padding(.horizontal, 20)
            .padding(.vertical, 12)
        }
        .background(Color.fsBackground.ignoresSafeArea())
        .navigationTitle("Settings")
        .onChange(of: viewModel.repToMinutesRule.minutesPerPushup) { _ in viewModel.save() }
        .onChange(of: viewModel.repToMinutesRule.minutesPerSquat) { _ in viewModel.save() }
        .onChange(of: viewModel.hapticsEnabled) { _ in viewModel.save() }
        .onChange(of: viewModel.soundEnabled) { _ in viewModel.save() }
    }

    private func repRuleRow(title: String, value: Binding<Double>, color: Color) -> some View {
        HStack {
            RoundedRectangle(cornerRadius: 8, style: .continuous)
                .fill(color)
                .frame(width: 6, height: 32)
            Text(title)
                .font(.fsBody)
                .foregroundStyle(.fsPrimary)
            Spacer()
            Text("\(String(format: "%.1f", value.wrappedValue)) min")
                .font(.fsBody)
                .foregroundStyle(.fsSecondary)
            Stepper("", value: value, in: 0.1...10, step: 0.1)
                .labelsHidden()
        }
    }
}
