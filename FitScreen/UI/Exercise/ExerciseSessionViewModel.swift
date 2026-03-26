import Foundation

/// View model for the exercise camera + rep counting screen.
@MainActor
final class ExerciseSessionViewModel: ObservableObject {
    @Published var exerciseType: ExerciseType
    @Published var repCount: Int = 0
    @Published var minutesEarned: Double = 0
    @Published var isSessionActive: Bool = false
    @Published var currentPhase: RepPhase = .idle

    private let sessionUseCase: StartExerciseSessionUseCase
    private let rules: RepToMinutesRule
    private var currentSession: ExerciseSession?

    init(
        exerciseType: ExerciseType,
        sessionUseCase: StartExerciseSessionUseCase,
        rules: RepToMinutesRule
    ) {
        self.exerciseType = exerciseType
        self.sessionUseCase = sessionUseCase
        self.rules = rules
    }

    func startSession() {
        currentSession = sessionUseCase.beginSession(exerciseType: exerciseType)
        isSessionActive = true
        repCount = 0
        minutesEarned = 0
    }

    /// Called by the pose detection pipeline when a rep is detected.
    func onRepCompleted() {
        repCount += 1
        minutesEarned = rules.minutesEarned(for: exerciseType, reps: repCount)
    }

    func stopSession() async {
        isSessionActive = false
        guard var session = currentSession else { return }
        session.repCount = repCount
        do {
            try await sessionUseCase.completeSession(session)
        } catch {
            // Phase 2: proper error handling
        }
        currentSession = nil
    }
}
