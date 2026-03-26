import Foundation

/// File-based implementation of BalanceRepository.
final class LocalBalanceRepository: BalanceRepository {
    private let store: LocalStore
    private let filename = "screen_time_balances.json"

    init(store: LocalStore) {
        self.store = store
    }

    func balanceForToday() async throws -> ScreenTimeBalance {
        let today = Calendar.current.startOfDay(for: Date())
        if let existing = try await fetchBalance(for: today) {
            return existing
        }
        return ScreenTimeBalance(date: today)
    }

    func save(_ balance: ScreenTimeBalance) async throws {
        var balances = try store.load([ScreenTimeBalance].self, filename: filename) ?? []
        if let index = balances.firstIndex(where: { $0.id == balance.id }) {
            balances[index] = balance
        } else {
            balances.append(balance)
        }
        try store.save(balances, filename: filename)
    }

    func fetchBalance(for date: Date) async throws -> ScreenTimeBalance? {
        let calendar = Calendar.current
        let balances = try store.load([ScreenTimeBalance].self, filename: filename) ?? []
        return balances.first { calendar.isDate($0.date, inSameDayAs: date) }
    }

    func fetchBalances(from startDate: Date, to endDate: Date) async throws -> [ScreenTimeBalance] {
        let balances = try store.load([ScreenTimeBalance].self, filename: filename) ?? []
        return balances.filter { $0.date >= startDate && $0.date <= endDate }
    }
}
