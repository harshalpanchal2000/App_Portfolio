import Foundation

/// Orchestrates starting an exercise session, counting reps, and earning minutes.
final class StartExerciseSessionUseCase {
    private let sessionRepo: ExerciseSessionRepository
    private let balanceRepo: BalanceRepository
    private let progressRepo: UserProgressRepository
    private let rules: RepToMinutesRule

    init(
        sessionRepo: ExerciseSessionRepository,
        balanceRepo: BalanceRepository,
        progressRepo: UserProgressRepository,
        rules: RepToMinutesRule
    ) {
        self.sessionRepo = sessionRepo
        self.balanceRepo = balanceRepo
        self.progressRepo = progressRepo
        self.rules = rules
    }

    /// Begin a new session for the given exercise type.
    func beginSession(exerciseType: ExerciseType) -> ExerciseSession {
        ExerciseSession(exerciseType: exerciseType)
    }

    /// Finalize a session: persist it, update balance & progress.
    func completeSession(_ session: ExerciseSession) async throws {
        var finalSession = session
        finalSession.endTime = Date()
        finalSession.minutesEarned = rules.minutesEarned(
            for: session.exerciseType,
            reps: session.repCount
        )

        // Persist session
        try await sessionRepo.save(finalSession)

        // Update daily balance
        var balance = try await balanceRepo.balanceForToday()
        balance.earnedMinutes += finalSession.minutesEarned
        try await balanceRepo.save(balance)

        // Update progress
        var progress = try await progressRepo.load()
        switch finalSession.exerciseType {
        case .pushup: progress.totalPushups += finalSession.repCount
        case .squat:  progress.totalSquats += finalSession.repCount
        }
        progress.totalMinutesEarned += finalSession.minutesEarned
        try await progressRepo.save(progress)
    }
}
