import Foundation

/// Abstracts Apple's Screen Time / FamilyControls / ManagedSettings APIs.
/// The platform layer provides the concrete implementation.
protocol ScreenTimeManaging {
    /// Request Screen Time authorization from the user.
    func requestAuthorization() async throws

    /// Whether the user has granted Screen Time authorization.
    var isAuthorized: Bool { get }

    /// Apply restrictions based on the current set of active AppRules.
    func applyRestrictions(rules: [AppRule]) async throws

    /// Remove all restrictions (e.g., user has earned enough time).
    func removeAllRestrictions() async throws

    /// Update the shield (block screen) configuration for restricted apps.
    func updateShieldConfiguration() async throws
}
