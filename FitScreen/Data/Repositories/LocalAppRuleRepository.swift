import Foundation

/// File-based implementation of AppRuleRepository.
final class LocalAppRuleRepository: AppRuleRepository {
    private let store: LocalStore
    private let filename = "app_rules.json"

    init(store: LocalStore) {
        self.store = store
    }

    func save(_ rule: AppRule) async throws {
        var rules = try await fetchAll()
        if let index = rules.firstIndex(where: { $0.id == rule.id }) {
            rules[index] = rule
        } else {
            rules.append(rule)
        }
        try store.save(rules, filename: filename)
    }

    func fetchAll() async throws -> [AppRule] {
        try store.load([AppRule].self, filename: filename) ?? []
    }

    func delete(_ rule: AppRule) async throws {
        var rules = try await fetchAll()
        rules.removeAll { $0.id == rule.id }
        try store.save(rules, filename: filename)
    }

    func update(_ rule: AppRule) async throws {
        try await save(rule)
    }
}
