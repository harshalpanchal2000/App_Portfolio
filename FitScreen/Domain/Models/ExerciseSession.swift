import Foundation

/// A single exercise session recorded by the user.
struct ExerciseSession: Identifiable, Codable {
    let id: UUID
    let exerciseType: ExerciseType
    let startTime: Date
    var endTime: Date?
    var repCount: Int
    var minutesEarned: Double

    init(
        id: UUID = UUID(),
        exerciseType: ExerciseType,
        startTime: Date = Date(),
        endTime: Date? = nil,
        repCount: Int = 0,
        minutesEarned: Double = 0
    ) {
        self.id = id
        self.exerciseType = exerciseType
        self.startTime = startTime
        self.endTime = endTime
        self.repCount = repCount
        self.minutesEarned = minutesEarned
    }

    /// Duration in seconds, if the session has ended.
    var durationSeconds: TimeInterval? {
        guard let endTime else { return nil }
        return endTime.timeIntervalSince(startTime)
    }
}
