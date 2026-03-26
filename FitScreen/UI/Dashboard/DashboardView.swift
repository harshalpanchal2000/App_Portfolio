import SwiftUI

/// Main dashboard — soft pastel cards, rounded design, bold stats.
struct DashboardView: View {
    @StateObject var viewModel: DashboardViewModel

    var body: some View {
        NavigationStack {
            ScrollView(showsIndicators: false) {
                VStack(spacing: 16) {
                    headerSection
                    balanceCard
                    exerciseCards
                    progressCard
                    weeklyHistorySection
                }
                .padding(.horizontal, 20)
                .padding(.top, 8)
                .padding(.bottom, 32)
            }
            .background(Color.fsBackground.ignoresSafeArea())
            .navigationBarTitleDisplayMode(.inline)
            .task { await viewModel.loadData() }
        }
    }

    // MARK: - Header

    private var headerSection: some View {
        HStack {
            VStack(alignment: .leading, spacing: 4) {
                Text("Daily")
                    .font(.fsCaption)
                    .foregroundStyle(.fsSecondary)
                Text("Your fitness\nbased **screen time**")
                    .font(.fsTitle)
                    .foregroundStyle(.fsPrimary)
            }
            Spacer()
            Circle()
                .fill(Color.fsCardPink)
                .frame(width: 44, height: 44)
                .overlay(
                    Image(systemName: "person.fill")
                        .foregroundStyle(.fsPrimary.opacity(0.6))
                )
        }
        .padding(.top, 8)
    }

    // MARK: - Balance Card (hero)

    private var balanceCard: some View {
        VStack(spacing: 8) {
            Text("Screen Time Balance")
                .font(.fsCaption)
                .foregroundStyle(.fsSecondary)
            Text("\(Int(viewModel.currentBalance?.remainingMinutes ?? 0))%")
                .font(.fsStat)
                .foregroundStyle(.fsPrimary)
            Text("Of daily screen time\nremaining")
                .font(.fsCaption)
                .foregroundStyle(.fsSecondary)
                .multilineTextAlignment(.center)
        }
        .frame(maxWidth: .infinity)
        .fsCard(color: .fsCardBg)
    }

    // MARK: - Exercise Cards (2-column grid like the design)

    private var exerciseCards: some View {
        HStack(spacing: 12) {
            NavigationLink {
                Text("Pushup Session — Phase 2")
            } label: {
                exerciseCard(
                    title: "Pushups",
                    subtitle: "\(viewModel.todayStats?.pushupReps ?? 0) reps today",
                    icon: "figure.strengthtraining.traditional",
                    bgColor: .fsPushup
                )
            }
            .buttonStyle(.plain)

            NavigationLink {
                Text("Squat Session — Phase 2")
            } label: {
                exerciseCard(
                    title: "Squats",
                    subtitle: "\(viewModel.todayStats?.squatReps ?? 0) reps today",
                    icon: "figure.squat",
                    bgColor: .fsSquat
                )
            }
            .buttonStyle(.plain)
        }
    }

    private func exerciseCard(title: String, subtitle: String, icon: String, bgColor: Color) -> some View {
        VStack(alignment: .leading, spacing: 12) {
            Text(title)
                .font(.fsHeadline)
                .foregroundStyle(.fsPrimary)
            Text(subtitle)
                .font(.fsCaption)
                .foregroundStyle(.fsSecondary)
            Spacer()
            HStack {
                Spacer()
                FSArrowIcon()
            }
        }
        .frame(maxWidth: .infinity, minHeight: 140, alignment: .topLeading)
        .fsCard(color: bgColor)
    }

    // MARK: - Progress Card

    private var progressCard: some View {
        VStack(spacing: 8) {
            HStack {
                Text("Your progress")
                    .font(.fsHeadline)
                    .foregroundStyle(.fsPrimary)
                Spacer()
                Image(systemName: "ellipsis")
                    .foregroundStyle(.fsSecondary)
            }
            HStack(spacing: 24) {
                statPill(
                    value: "\(Int(viewModel.todayStats?.minutesEarned ?? 0))",
                    label: "min earned",
                    color: .fsCardMint
                )
                statPill(
                    value: "\(viewModel.progress?.currentStreak.currentDays ?? 0)",
                    label: "day streak",
                    color: .fsCardPink
                )
                statPill(
                    value: "\(viewModel.progress?.badges.filter(\.isEarned).count ?? 0)",
                    label: "badges",
                    color: .fsCardYellow
                )
            }
        }
        .frame(maxWidth: .infinity, alignment: .leading)
        .fsCard(color: .fsCardBg)
    }

    private func statPill(value: String, label: String, color: Color) -> some View {
        VStack(spacing: 4) {
            Text(value)
                .font(.fsStatSmall)
                .foregroundStyle(.fsPrimary)
            Text(label)
                .font(.fsCaption)
                .foregroundStyle(.fsSecondary)
        }
        .frame(maxWidth: .infinity)
        .padding(.vertical, 12)
        .background(color.opacity(0.4))
        .clipShape(RoundedRectangle(cornerRadius: 14, style: .continuous))
    }

    // MARK: - Weekly History

    private var weeklyHistorySection: some View {
        VStack(alignment: .leading, spacing: 12) {
            Text("Last 7 Days")
                .font(.fsHeadline)
                .foregroundStyle(.fsPrimary)

            if viewModel.weekHistory.isEmpty {
                Text("No history yet — start exercising!")
                    .font(.fsBody)
                    .foregroundStyle(.fsSecondary)
                    .padding(.vertical, 8)
            } else {
                ForEach(viewModel.weekHistory) { stat in
                    HStack {
                        Text(stat.date, style: .date)
                            .font(.fsCaption)
                            .foregroundStyle(.fsSecondary)
                        Spacer()
                        Text("\(stat.totalReps) reps")
                            .font(.fsCaption)
                            .fontWeight(.semibold)
                            .foregroundStyle(.fsPrimary)
                        Text("\(Int(stat.minutesEarned)) min")
                            .font(.fsCaption)
                            .foregroundStyle(.fsSecondary)
                    }
                    if stat.id != viewModel.weekHistory.last?.id {
                        Divider()
                    }
                }
            }
        }
        .frame(maxWidth: .infinity, alignment: .leading)
        .fsCard(color: .fsCardBg)
    }
}
