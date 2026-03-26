import Foundation

/// Aggregated user progress across all sessions.
struct UserProgress: Codable {
    var totalPushups: Int
    var totalSquats: Int
    var totalMinutesEarned: Double
    var totalMinutesUsed: Double
    var currentStreak: Streak
    var badges: [Badge]

    init(
        totalPushups: Int = 0,
        totalSquats: Int = 0,
        totalMinutesEarned: Double = 0,
        totalMinutesUsed: Double = 0,
        currentStreak: Streak = Streak(),
        badges: [Badge] = []
    ) {
        self.totalPushups = totalPushups
        self.totalSquats = totalSquats
        self.totalMinutesEarned = totalMinutesEarned
        self.totalMinutesUsed = totalMinutesUsed
        self.currentStreak = currentStreak
        self.badges = badges
    }
}

/// Tracks consecutive-day streaks.
struct Streak: Codable {
    var currentDays: Int
    var longestDays: Int
    var lastActiveDate: Date?

    init(currentDays: Int = 0, longestDays: Int = 0, lastActiveDate: Date? = nil) {
        self.currentDays = currentDays
        self.longestDays = longestDays
        self.lastActiveDate = lastActiveDate
    }
}

/// A badge the user can earn.
struct Badge: Identifiable, Codable {
    let id: String           // e.g., "50_pushups_day"
    let displayName: String  // e.g., "50 Pushups Day"
    let description: String
    var isEarned: Bool
    var dateEarned: Date?

    /// Predefined badge catalog for v1.
    static let catalog: [Badge] = [
        Badge(id: "50_pushups_day", displayName: "50 Pushups Day",
              description: "Complete 50 pushups in a single day.", isEarned: false),
        Badge(id: "50_squats_day", displayName: "50 Squats Day",
              description: "Complete 50 squats in a single day.", isEarned: false),
        Badge(id: "no_doom_day", displayName: "No-Doom Day",
              description: "Stay under your screen-time limit for an entire day.", isEarned: false),
        Badge(id: "7_day_streak", displayName: "7-Day Streak",
              description: "Exercise every day for 7 consecutive days.", isEarned: false),
        Badge(id: "first_workout", displayName: "First Workout",
              description: "Complete your very first exercise session.", isEarned: false),
    ]
}
