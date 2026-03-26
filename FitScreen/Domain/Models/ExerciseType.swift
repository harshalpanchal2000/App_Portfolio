import Foundation

/// The only two exercises supported in v1.
enum ExerciseType: String, Codable, CaseIterable, Identifiable {
    case pushup
    case squat

    var id: String { rawValue }

    var displayName: String {
        switch self {
        case .pushup: return "Pushups"
        case .squat:  return "Squats"
        }
    }

    /// Default minutes earned per single rep.
    var defaultMinutesPerRep: Double {
        switch self {
        case .pushup: return 1.0   // 1 pushup = 1 minute
        case .squat:  return 0.5   // 1 squat  = 0.5 minute (2 squats = 1 minute)
        }
    }
}
