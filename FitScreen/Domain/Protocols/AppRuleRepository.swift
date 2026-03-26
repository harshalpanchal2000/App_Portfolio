import Foundation

/// Persistence interface for app rules.
protocol AppRuleRepository {
    func save(_ rule: AppRule) async throws
    func fetchAll() async throws -> [AppRule]
    func delete(_ rule: AppRule) async throws
    func update(_ rule: AppRule) async throws
}
