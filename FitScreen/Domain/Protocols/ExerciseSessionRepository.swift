import Foundation

/// Persistence interface for exercise sessions.
protocol ExerciseSessionRepository {
    func save(_ session: ExerciseSession) async throws
    func fetchAll() async throws -> [ExerciseSession]
    func fetchSessions(for date: Date) async throws -> [ExerciseSession]
    func fetchSessions(from startDate: Date, to endDate: Date) async throws -> [ExerciseSession]
    func delete(_ session: ExerciseSession) async throws
}
