import Foundation

/// A snapshot of stats for a single calendar day, used in dashboard/analytics.
struct DailyStat: Identifiable, Codable {
    var id: Date { date }
    let date: Date
    var pushupReps: Int
    var squatReps: Int
    var minutesEarned: Double
    var minutesUsed: Double

    var totalReps: Int { pushupReps + squatReps }
    var minutesRemaining: Double { max(minutesEarned - minutesUsed, 0) }
}
