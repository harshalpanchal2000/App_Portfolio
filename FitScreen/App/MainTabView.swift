import SwiftUI

/// Bottom tab bar matching the design — two main tabs with a rounded tab bar.
struct MainTabView: View {
    @State private var selectedTab: Tab = .dashboard
    private let deps = AppDependencies()

    enum Tab {
        case dashboard
        case screenTime
        case settings
    }

    var body: some View {
        ZStack(alignment: .bottom) {
            // Content
            Group {
                switch selectedTab {
                case .dashboard:
                    DashboardView(viewModel: deps.makeDashboardViewModel())
                case .screenTime:
                    NavigationStack {
                        ScreenTimeSettingsView(viewModel: deps.makeScreenTimeSettingsViewModel())
                    }
                case .settings:
                    NavigationStack {
                        SettingsView(viewModel: deps.settingsViewModel)
                    }
                }
            }
            .padding(.bottom, 70) // space for custom tab bar

            // Custom Tab Bar
            customTabBar
        }
        .ignoresSafeArea(.keyboard)
    }

    // MARK: - Custom Tab Bar (matching design's rounded bottom bar)

    private var customTabBar: some View {
        HStack(spacing: 0) {
            tabBarButton(icon: "house.fill", tab: .dashboard)
            tabBarButton(icon: "hourglass", tab: .screenTime)
            tabBarButton(icon: "gearshape.fill", tab: .settings)
        }
        .padding(.horizontal, 24)
        .padding(.vertical, 12)
        .background(
            Capsule()
                .fill(Color.fsCardBg)
                .shadow(color: .black.opacity(0.08), radius: 12, y: 4)
        )
        .padding(.horizontal, 60)
        .padding(.bottom, 8)
    }

    private func tabBarButton(icon: String, tab: Tab) -> some View {
        Button {
            withAnimation(.easeInOut(duration: 0.2)) {
                selectedTab = tab
            }
        } label: {
            Image(systemName: icon)
                .font(.system(size: 20, weight: .medium))
                .foregroundStyle(selectedTab == tab ? .fsPrimary : .fsSecondary)
                .frame(maxWidth: .infinity)
                .padding(.vertical, 8)
                .background(
                    selectedTab == tab
                        ? Capsule().fill(Color.fsAccent).frame(width: 48, height: 48)
                        : nil
                )
                .foregroundStyle(selectedTab == tab ? .white : .fsSecondary)
        }
    }
}
