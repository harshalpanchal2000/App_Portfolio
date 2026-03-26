import Foundation

/// Configurable rep-to-minutes conversion rules.
struct RepToMinutesRule: Codable {
    var minutesPerPushup: Double
    var minutesPerSquat: Double

    init(minutesPerPushup: Double = 1.0, minutesPerSquat: Double = 0.5) {
        self.minutesPerPushup = minutesPerPushup
        self.minutesPerSquat = minutesPerSquat
    }

    /// Calculate minutes earned for a given exercise type and rep count.
    func minutesEarned(for exerciseType: ExerciseType, reps: Int) -> Double {
        let perRep: Double
        switch exerciseType {
        case .pushup: perRep = minutesPerPushup
        case .squat:  perRep = minutesPerSquat
        }
        return Double(reps) * perRep
    }
}
