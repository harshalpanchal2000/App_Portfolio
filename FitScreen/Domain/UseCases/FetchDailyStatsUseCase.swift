import Foundation

/// Provides daily and historical stats for the dashboard.
final class FetchDailyStatsUseCase {
    private let sessionRepo: ExerciseSessionRepository
    private let balanceRepo: BalanceRepository

    init(sessionRepo: ExerciseSessionRepository, balanceRepo: BalanceRepository) {
        self.sessionRepo = sessionRepo
        self.balanceRepo = balanceRepo
    }

    /// Fetch stats for today.
    func todayStats() async throws -> DailyStat {
        let today = Calendar.current.startOfDay(for: Date())
        let sessions = try await sessionRepo.fetchSessions(for: today)
        let balance = try await balanceRepo.balanceForToday()

        let pushups = sessions.filter { $0.exerciseType == .pushup }.reduce(0) { $0 + $1.repCount }
        let squats  = sessions.filter { $0.exerciseType == .squat }.reduce(0) { $0 + $1.repCount }

        return DailyStat(
            date: today,
            pushupReps: pushups,
            squatReps: squats,
            minutesEarned: balance.earnedMinutes,
            minutesUsed: balance.consumedMinutes
        )
    }

    /// Fetch stats for the last N days.
    func history(days: Int = 7) async throws -> [DailyStat] {
        let calendar = Calendar.current
        let today = calendar.startOfDay(for: Date())
        guard let startDate = calendar.date(byAdding: .day, value: -(days - 1), to: today) else {
            return []
        }

        let sessions = try await sessionRepo.fetchSessions(from: startDate, to: today)
        let balances = try await balanceRepo.fetchBalances(from: startDate, to: today)

        var stats: [DailyStat] = []
        for offset in 0..<days {
            guard let day = calendar.date(byAdding: .day, value: offset, to: startDate) else { continue }
            let daySessions = sessions.filter { calendar.isDate($0.startTime, inSameDayAs: day) }
            let dayBalance = balances.first { calendar.isDate($0.date, inSameDayAs: day) }

            let pushups = daySessions.filter { $0.exerciseType == .pushup }.reduce(0) { $0 + $1.repCount }
            let squats  = daySessions.filter { $0.exerciseType == .squat }.reduce(0) { $0 + $1.repCount }

            stats.append(DailyStat(
                date: day,
                pushupReps: pushups,
                squatReps: squats,
                minutesEarned: dayBalance?.earnedMinutes ?? 0,
                minutesUsed: dayBalance?.consumedMinutes ?? 0
            ))
        }
        return stats
    }
}
