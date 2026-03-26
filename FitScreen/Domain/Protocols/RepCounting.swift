import Foundation

/// The current phase of a rep cycle.
enum RepPhase {
    case idle       // Not in an exercise motion
    case descending // Going down (pushup) or lowering (squat)
    case bottom     // At the lowest point
    case ascending  // Coming back up
    case complete   // Rep finished — transitions back to idle
}

/// Abstracts rep-counting logic for a specific exercise.
protocol RepCounting {
    var exerciseType: ExerciseType { get }
    var currentRepCount: Int { get }
    var currentPhase: RepPhase { get }

    /// Feed a new pose frame and return whether a new rep was completed.
    mutating func processPose(_ pose: BodyPose) -> Bool

    /// Reset the counter to zero.
    mutating func reset()
}
