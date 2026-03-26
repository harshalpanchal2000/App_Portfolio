import Foundation

/// Persistence interface for daily screen-time balance.
protocol BalanceRepository {
    func balanceForToday() async throws -> ScreenTimeBalance
    func save(_ balance: ScreenTimeBalance) async throws
    func fetchBalance(for date: Date) async throws -> ScreenTimeBalance?
    func fetchBalances(from startDate: Date, to endDate: Date) async throws -> [ScreenTimeBalance]
}
