import Foundation

/// View model for the main dashboard screen.
@MainActor
final class DashboardViewModel: ObservableObject {
    @Published var todayStats: DailyStat?
    @Published var weekHistory: [DailyStat] = []
    @Published var currentBalance: ScreenTimeBalance?
    @Published var progress: UserProgress?
    @Published var isLoading: Bool = false

    private let fetchStatsUseCase: FetchDailyStatsUseCase
    private let balanceRepo: BalanceRepository
    private let progressRepo: UserProgressRepository

    init(
        fetchStatsUseCase: FetchDailyStatsUseCase,
        balanceRepo: BalanceRepository,
        progressRepo: UserProgressRepository
    ) {
        self.fetchStatsUseCase = fetchStatsUseCase
        self.balanceRepo = balanceRepo
        self.progressRepo = progressRepo
    }

    func loadData() async {
        isLoading = true
        defer { isLoading = false }

        do {
            todayStats = try await fetchStatsUseCase.todayStats()
            weekHistory = try await fetchStatsUseCase.history(days: 7)
            currentBalance = try await balanceRepo.balanceForToday()
            progress = try await progressRepo.load()
        } catch {
            // Phase 3: proper error handling
        }
    }
}
