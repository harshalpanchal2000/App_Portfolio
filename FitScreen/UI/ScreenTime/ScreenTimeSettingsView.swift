import SwiftUI

/// Screen-time rule management — pastel card style.
struct ScreenTimeSettingsView: View {
    @StateObject var viewModel: ScreenTimeSettingsViewModel

    var body: some View {
        ScrollView(showsIndicators: false) {
            VStack(spacing: 16) {
                // MARK: - Authorization Card
                VStack(alignment: .leading, spacing: 12) {
                    Text("Screen Time Access")
                        .font(.fsHeadline)
                        .foregroundStyle(.fsPrimary)

                    if viewModel.isAuthorized {
                        HStack {
                            Image(systemName: "checkmark.circle.fill")
                                .foregroundStyle(.fsSuccess)
                            Text("Authorized")
                                .font(.fsBody)
                                .foregroundStyle(.fsPrimary)
                        }
                    } else {
                        Button("Request Access") {
                            Task { await viewModel.authorize() }
                        }
                        .buttonStyle(FSPillButtonStyle(bgColor: .fsCardGreen, fgColor: .fsPrimary))
                    }
                }
                .frame(maxWidth: .infinity, alignment: .leading)
                .fsCard(color: .fsCardBg)

                // MARK: - Rules
                VStack(alignment: .leading, spacing: 12) {
                    HStack {
                        Text("Controlled Categories")
                            .font(.fsHeadline)
                            .foregroundStyle(.fsPrimary)
                        Spacer()
                        Image(systemName: "ellipsis")
                            .foregroundStyle(.fsSecondary)
                    }

                    if viewModel.rules.isEmpty {
                        Text("No rules configured yet.\nAdd a category to get started.")
                            .font(.fsBody)
                            .foregroundStyle(.fsSecondary)
                            .padding(.vertical, 8)
                    } else {
                        ForEach(viewModel.rules) { rule in
                            ruleRow(rule)
                            if rule.id != viewModel.rules.last?.id {
                                Divider()
                            }
                        }
                    }

                    Button("Add Category Rule") {
                        // Phase 1: present FamilyActivityPicker
                    }
                    .buttonStyle(FSPillButtonStyle(bgColor: .fsSurface, fgColor: .fsPrimary))
                }
                .frame(maxWidth: .infinity, alignment: .leading)
                .fsCard(color: .fsCardBg)
            }
            .padding(.horizontal, 20)
            .padding(.vertical, 12)
        }
        .background(Color.fsBackground.ignoresSafeArea())
        .navigationTitle("Screen Time Rules")
        .task { await viewModel.loadRules() }
    }

    private func ruleRow(_ rule: AppRule) -> some View {
        VStack(alignment: .leading, spacing: 4) {
            Text(rule.categoryName)
                .font(.fsBody)
                .fontWeight(.semibold)
                .foregroundStyle(.fsPrimary)
            Text("Limit: \(Int(rule.dailyLimitMinutes)) min/day")
                .font(.fsCaption)
                .foregroundStyle(.fsSecondary)
            Text("Pushup: \(String(format: "%.1f", rule.minutesPerPushup)) min/rep  |  Squat: \(String(format: "%.1f", rule.minutesPerSquat)) min/rep")
                .font(.fsCaption)
                .foregroundStyle(.fsSecondary)
        }
    }
}
