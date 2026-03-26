import Foundation

/// View model for managing app rules and screen-time settings.
@MainActor
final class ScreenTimeSettingsViewModel: ObservableObject {
    @Published var rules: [AppRule] = []
    @Published var isAuthorized: Bool = false
    @Published var isLoading: Bool = false

    private let manageScreenTimeUseCase: ManageScreenTimeUseCase
    private let ruleRepo: AppRuleRepository

    init(
        manageScreenTimeUseCase: ManageScreenTimeUseCase,
        ruleRepo: AppRuleRepository
    ) {
        self.manageScreenTimeUseCase = manageScreenTimeUseCase
        self.ruleRepo = ruleRepo
    }

    func loadRules() async {
        isLoading = true
        defer { isLoading = false }
        do {
            rules = try await ruleRepo.fetchAll()
        } catch {
            // Phase 1: proper error handling
        }
    }

    func authorize() async {
        do {
            try await manageScreenTimeUseCase.authorize()
            isAuthorized = true
        } catch {
            // Phase 1: handle authorization failure
        }
    }

    func addRule(_ rule: AppRule) async {
        do {
            try await ruleRepo.save(rule)
            await loadRules()
        } catch {
            // Phase 1: handle error
        }
    }

    func deleteRule(_ rule: AppRule) async {
        do {
            try await ruleRepo.delete(rule)
            await loadRules()
        } catch {
            // Phase 1: handle error
        }
    }
}
