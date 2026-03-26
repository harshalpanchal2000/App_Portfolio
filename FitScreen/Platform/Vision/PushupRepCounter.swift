import Foundation
import CoreGraphics

/// Rep counter for pushups using elbow angle and torso position.
///
/// ## Detection algorithm (Phase 2):
///
/// 1. Calculate elbow angle from shoulder → elbow → wrist points.
/// 2. States:
///    - **idle**: elbow angle > 150° (arms nearly straight, plank position).
///    - **descending**: elbow angle decreasing below 150°.
///    - **bottom**: elbow angle < 90° (chest near floor).
///    - **ascending**: elbow angle increasing from bottom.
///    - **complete**: elbow angle returns above 150° → count rep, return to idle.
/// 3. Hysteresis: require angle to cross thresholds by at least 10° to avoid jitter.
/// 4. Minimum time between reps: 0.5s to prevent double-counting.
///
struct PushupRepCounter: RepCounting {
    let exerciseType: ExerciseType = .pushup
    private(set) var currentRepCount: Int = 0
    private(set) var currentPhase: RepPhase = .idle

    // Angle thresholds (degrees)
    private let topAngleThreshold: Double = 150
    private let bottomAngleThreshold: Double = 90
    private let hysteresis: Double = 10

    mutating func processPose(_ pose: BodyPose) -> Bool {
        // Phase 2: implement angle calculation and state machine
        return false
    }

    mutating func reset() {
        currentRepCount = 0
        currentPhase = .idle
    }
}
