import Foundation

/// Central dependency container — wires all layers together.
/// In a production app this could be replaced with a DI framework,
/// but for v1 a simple factory is clearest.
@MainActor
final class AppDependencies {
    // MARK: - Persistence
    let localStore = LocalStore()

    // MARK: - Repositories
    lazy var sessionRepo: ExerciseSessionRepository = LocalExerciseSessionRepository(store: localStore)
    lazy var ruleRepo: AppRuleRepository = LocalAppRuleRepository(store: localStore)
    lazy var balanceRepo: BalanceRepository = LocalBalanceRepository(store: localStore)
    lazy var progressRepo: UserProgressRepository = LocalUserProgressRepository(store: localStore)

    // MARK: - Platform
    lazy var screenTimeManager: ScreenTimeManaging = ScreenTimeManager()
    lazy var poseDetector: PoseDetecting = VisionPoseDetector()
    lazy var cameraManager = CameraManager()

    // MARK: - Settings
    lazy var settingsViewModel = SettingsViewModel(store: localStore)

    // MARK: - Use Cases
    lazy var startExerciseSessionUseCase = StartExerciseSessionUseCase(
        sessionRepo: sessionRepo,
        balanceRepo: balanceRepo,
        progressRepo: progressRepo,
        rules: settingsViewModel.repToMinutesRule
    )

    lazy var manageScreenTimeUseCase = ManageScreenTimeUseCase(
        screenTimeManager: screenTimeManager,
        ruleRepo: ruleRepo,
        balanceRepo: balanceRepo
    )

    lazy var fetchDailyStatsUseCase = FetchDailyStatsUseCase(
        sessionRepo: sessionRepo,
        balanceRepo: balanceRepo
    )

    // MARK: - View Model Factories

    func makeDashboardViewModel() -> DashboardViewModel {
        DashboardViewModel(
            fetchStatsUseCase: fetchDailyStatsUseCase,
            balanceRepo: balanceRepo,
            progressRepo: progressRepo
        )
    }

    func makeExerciseSessionViewModel(type: ExerciseType) -> ExerciseSessionViewModel {
        ExerciseSessionViewModel(
            exerciseType: type,
            sessionUseCase: startExerciseSessionUseCase,
            rules: settingsViewModel.repToMinutesRule
        )
    }

    func makeScreenTimeSettingsViewModel() -> ScreenTimeSettingsViewModel {
        ScreenTimeSettingsViewModel(
            manageScreenTimeUseCase: manageScreenTimeUseCase,
            ruleRepo: ruleRepo
        )
    }
}
