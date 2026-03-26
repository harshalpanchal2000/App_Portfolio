import Foundation

/// Daily balance of earned vs. consumed screen-time minutes.
struct ScreenTimeBalance: Identifiable, Codable {
    let id: UUID
    let date: Date  // calendar day (time component zeroed)

    /// Total minutes earned through exercise today.
    var earnedMinutes: Double

    /// Total minutes consumed by using restricted apps today.
    var consumedMinutes: Double

    /// Remaining minutes available.
    var remainingMinutes: Double {
        max(earnedMinutes - consumedMinutes, 0)
    }

    /// Whether the user has any remaining screen time.
    var hasTimeRemaining: Bool {
        remainingMinutes > 0
    }

    init(
        id: UUID = UUID(),
        date: Date = Calendar.current.startOfDay(for: Date()),
        earnedMinutes: Double = 0,
        consumedMinutes: Double = 0
    ) {
        self.id = id
        self.date = date
        self.earnedMinutes = earnedMinutes
        self.consumedMinutes = consumedMinutes
    }
}
