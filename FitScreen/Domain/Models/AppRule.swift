import Foundation

/// A rule governing screen-time limits for an app category or specific app.
struct AppRule: Identifiable, Codable {
    let id: UUID

    /// Human-readable label (e.g., "Social Networking", "Games").
    var categoryName: String

    /// Opaque token representing the FamilyControls app/category selection.
    /// Stored as Data because FamilyActivitySelection is not directly Codable
    /// in a portable way — we serialize it separately via the platform layer.
    var selectionData: Data?

    /// Maximum allowed screen-time minutes per day for this rule.
    var dailyLimitMinutes: Double

    /// Minutes earned per pushup rep (overrides global default if set).
    var minutesPerPushup: Double

    /// Minutes earned per squat rep (overrides global default if set).
    var minutesPerSquat: Double

    /// Optional time-of-day window during which this rule applies.
    var activeStartHour: Int?   // 0–23
    var activeEndHour: Int?     // 0–23

    var isActive: Bool

    init(
        id: UUID = UUID(),
        categoryName: String,
        selectionData: Data? = nil,
        dailyLimitMinutes: Double = 60,
        minutesPerPushup: Double = 1.0,
        minutesPerSquat: Double = 0.5,
        activeStartHour: Int? = nil,
        activeEndHour: Int? = nil,
        isActive: Bool = true
    ) {
        self.id = id
        self.categoryName = categoryName
        self.selectionData = selectionData
        self.dailyLimitMinutes = dailyLimitMinutes
        self.minutesPerPushup = minutesPerPushup
        self.minutesPerSquat = minutesPerSquat
        self.activeStartHour = activeStartHour
        self.activeEndHour = activeEndHour
        self.isActive = isActive
    }
}
