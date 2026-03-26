import Foundation

/// File-based implementation of UserProgressRepository.
final class LocalUserProgressRepository: UserProgressRepository {
    private let store: LocalStore
    private let filename = "user_progress.json"

    init(store: LocalStore) {
        self.store = store
    }

    func load() async throws -> UserProgress {
        try store.load(UserProgress.self, filename: filename) ?? UserProgress()
    }

    func save(_ progress: UserProgress) async throws {
        try store.save(progress, filename: filename)
    }
}
