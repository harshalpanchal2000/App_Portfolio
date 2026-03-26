import Foundation

/// File-based implementation of ExerciseSessionRepository.
final class LocalExerciseSessionRepository: ExerciseSessionRepository {
    private let store: LocalStore
    private let filename = "exercise_sessions.json"

    init(store: LocalStore) {
        self.store = store
    }

    func save(_ session: ExerciseSession) async throws {
        var sessions = try await fetchAll()
        if let index = sessions.firstIndex(where: { $0.id == session.id }) {
            sessions[index] = session
        } else {
            sessions.append(session)
        }
        try store.save(sessions, filename: filename)
    }

    func fetchAll() async throws -> [ExerciseSession] {
        try store.load([ExerciseSession].self, filename: filename) ?? []
    }

    func fetchSessions(for date: Date) async throws -> [ExerciseSession] {
        let calendar = Calendar.current
        return try await fetchAll().filter { calendar.isDate($0.startTime, inSameDayAs: date) }
    }

    func fetchSessions(from startDate: Date, to endDate: Date) async throws -> [ExerciseSession] {
        try await fetchAll().filter { $0.startTime >= startDate && $0.startTime <= endDate }
    }

    func delete(_ session: ExerciseSession) async throws {
        var sessions = try await fetchAll()
        sessions.removeAll { $0.id == session.id }
        try store.save(sessions, filename: filename)
    }
}
