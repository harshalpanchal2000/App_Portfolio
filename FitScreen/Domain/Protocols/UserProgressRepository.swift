import Foundation

/// Persistence interface for aggregated user progress.
protocol UserProgressRepository {
    func load() async throws -> UserProgress
    func save(_ progress: UserProgress) async throws
}
