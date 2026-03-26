import Foundation

/// Orchestrates screen-time restriction logic.
final class ManageScreenTimeUseCase {
    private let screenTimeManager: ScreenTimeManaging
    private let ruleRepo: AppRuleRepository
    private let balanceRepo: BalanceRepository

    init(
        screenTimeManager: ScreenTimeManaging,
        ruleRepo: AppRuleRepository,
        balanceRepo: BalanceRepository
    ) {
        self.screenTimeManager = screenTimeManager
        self.ruleRepo = ruleRepo
        self.balanceRepo = balanceRepo
    }

    /// Request Screen Time authorization.
    func authorize() async throws {
        try await screenTimeManager.requestAuthorization()
    }

    /// Evaluate current balance and apply or remove restrictions accordingly.
    func refreshRestrictions() async throws {
        let balance = try await balanceRepo.balanceForToday()
        let rules = try await ruleRepo.fetchAll().filter(\.isActive)

        if balance.hasTimeRemaining {
            // User has earned time — remove restrictions
            try await screenTimeManager.removeAllRestrictions()
        } else {
            // No remaining time — apply restrictions
            try await screenTimeManager.applyRestrictions(rules: rules)
        }
    }

    /// Record consumed minutes and re-evaluate restrictions.
    func consumeMinutes(_ minutes: Double) async throws {
        var balance = try await balanceRepo.balanceForToday()
        balance.consumedMinutes += minutes
        try await balanceRepo.save(balance)
        try await refreshRestrictions()
    }
}
