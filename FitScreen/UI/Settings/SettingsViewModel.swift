import Foundation

/// View model for app-wide settings.
@MainActor
final class SettingsViewModel: ObservableObject {
    @Published var repToMinutesRule: RepToMinutesRule
    @Published var hapticsEnabled: Bool
    @Published var soundEnabled: Bool

    private let store: LocalStore

    init(store: LocalStore) {
        self.store = store
        let saved = try? store.load(AppSettings.self, filename: "settings.json")
        self.repToMinutesRule = saved?.repToMinutesRule ?? RepToMinutesRule()
        self.hapticsEnabled = saved?.hapticsEnabled ?? true
        self.soundEnabled = saved?.soundEnabled ?? true
    }

    func save() {
        let settings = AppSettings(
            repToMinutesRule: repToMinutesRule,
            hapticsEnabled: hapticsEnabled,
            soundEnabled: soundEnabled
        )
        try? store.save(settings, filename: "settings.json")
    }

    /// Export all user data as JSON to the documents directory.
    func exportData() async throws -> URL {
        // Phase 3: Collect all data and write combined JSON export
        fatalError("Not implemented — Phase 3")
    }
}

/// Persisted app settings.
struct AppSettings: Codable {
    var repToMinutesRule: RepToMinutesRule
    var hapticsEnabled: Bool
    var soundEnabled: Bool
}
