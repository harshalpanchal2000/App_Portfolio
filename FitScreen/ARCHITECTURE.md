# FitScreen — Architecture & Phase 0 Documentation

## Overview

**FitScreen** is a production-grade iOS app that lets users earn screen-time minutes by doing pushups and squats. It uses on-device pose detection (Vision framework) to count reps and Apple's Screen Time / FamilyControls APIs to enforce app restrictions.

- **Platform:** iOS 16+ (Swift, SwiftUI only)
- **Dependencies:** Apple frameworks only (no third-party libraries)
- **Exercises:** Pushups and Squats (v1)

---

## 1. Architecture Overview

### Layered Architecture

```
┌─────────────────────────────────────────────────┐
│                    UI Layer                      │
│  SwiftUI Views  ←→  ViewModels (@Observable)     │
├─────────────────────────────────────────────────┤
│                  Domain Layer                    │
│  Use Cases  ←→  Protocols  ←→  Models            │
├─────────────────────────────────────────────────┤
│                   Data Layer                     │
│  Repository Implementations  ←→  LocalStore      │
├─────────────────────────────────────────────────┤
│                 Platform Layer                   │
│  ScreenTimeManager │ VisionPoseDetector │ Camera │
└─────────────────────────────────────────────────┘
```

### Layer Responsibilities

| Layer | Responsibility | Dependencies |
|-------|---------------|-------------|
| **UI** | SwiftUI views + view models. Presents data, handles user input. | Domain (via use cases) |
| **Domain** | Business logic, data models, protocols. Framework-agnostic. | None (pure Swift) |
| **Data** | Concrete repository implementations using local JSON file storage. | Domain (protocols), Foundation |
| **Platform** | Apple framework integrations (Screen Time, Vision, AVFoundation). | Domain (protocols), Apple SDKs |

### Data Flow

```
User Action → View → ViewModel → Use Case → Repository → LocalStore (JSON files)
                                     ↓
                              Platform Service
                         (ScreenTime / Vision / Camera)
```

- **ViewModels** call **Use Cases** for business operations.
- **Use Cases** depend on **protocol abstractions** (not concrete implementations).
- **Repositories** implement domain protocols using the **LocalStore** for persistence.
- **Platform services** implement domain protocols using Apple frameworks.
- **AppDependencies** wires everything together (simple factory pattern).

---

## 2. Core Data Model

### ExerciseType
```swift
enum ExerciseType: String, Codable, CaseIterable {
    case pushup   // 1 rep = 1.0 minute (default)
    case squat    // 1 rep = 0.5 minute (default)
}
```

### ExerciseSession
```swift
struct ExerciseSession: Identifiable, Codable {
    let id: UUID
    let exerciseType: ExerciseType
    let startTime: Date
    var endTime: Date?
    var repCount: Int
    var minutesEarned: Double
}
```

### AppRule
```swift
struct AppRule: Identifiable, Codable {
    let id: UUID
    var categoryName: String          // e.g., "Social Networking"
    var selectionData: Data?          // Serialized FamilyActivitySelection
    var dailyLimitMinutes: Double     // Max screen time per day
    var minutesPerPushup: Double      // Override per-rule
    var minutesPerSquat: Double       // Override per-rule
    var activeStartHour: Int?         // Optional time window
    var activeEndHour: Int?
    var isActive: Bool
}
```

### ScreenTimeBalance
```swift
struct ScreenTimeBalance: Identifiable, Codable {
    let id: UUID
    let date: Date                    // Calendar day
    var earnedMinutes: Double
    var consumedMinutes: Double
    var remainingMinutes: Double      // Computed: max(earned - consumed, 0)
}
```

### UserProgress, Streak, Badge
```swift
struct UserProgress: Codable {
    var totalPushups: Int
    var totalSquats: Int
    var totalMinutesEarned: Double
    var totalMinutesUsed: Double
    var currentStreak: Streak
    var badges: [Badge]
}

struct Streak: Codable {
    var currentDays: Int
    var longestDays: Int
    var lastActiveDate: Date?
}

struct Badge: Identifiable, Codable {
    let id: String              // e.g., "50_pushups_day"
    let displayName: String
    let description: String
    var isEarned: Bool
    var dateEarned: Date?
}
```

### DailyStat (for analytics)
```swift
struct DailyStat: Identifiable, Codable {
    let date: Date
    var pushupReps: Int
    var squatReps: Int
    var minutesEarned: Double
    var minutesUsed: Double
}
```

### Storage Strategy

**JSON file-based storage** using `LocalStore`:

- `exercise_sessions.json` — all exercise sessions
- `app_rules.json` — screen-time rules
- `screen_time_balances.json` — daily balances
- `user_progress.json` — aggregated progress
- `settings.json` — user preferences

**Why not Core Data?**
- The data model is simple with no complex relationships.
- JSON files are easy to debug, export (data-export feature), and migrate.
- Avoids Core Data boilerplate for a v1 with modest data volumes.
- Can be swapped for SwiftData or Core Data later behind the same protocols.

---

## 3. Rep-to-Minutes Formula

```
minutesEarned = reps × minutesPerRep

Default rates:
  - Pushup: 1 rep = 1.0 minute
  - Squat:  1 rep = 0.5 minute (i.e., 2 squats = 1 minute)
```

- Stored in `RepToMinutesRule` (user-configurable via Settings).
- Per-rule overrides are possible via `AppRule.minutesPerPushup/minutesPerSquat`.
- Formula is trivially extensible for future exercises or bonus multipliers.

---

## 4. Screen Time / FamilyControls Plan

### Authorization Flow
1. Call `AuthorizationCenter.shared.requestAuthorization(for: .individual)` on first launch.
2. Must use `.individual` (not `.child`) for a wellbeing app — `.child` requires parental-control branding.
3. Handle denied / restricted states gracefully with clear user messaging.

### App Selection
- Use `FamilyActivityPicker` (SwiftUI) to let the user choose apps/categories.
- Serialize the `FamilyActivitySelection` into `AppRule.selectionData`.

### Applying Restrictions
- Use `ManagedSettingsStore` to shield apps:
  - `store.shield.applications = selection.applicationTokens`
  - `store.shield.applicationCategories = .specific(selection.categoryTokens)`
- When the user has remaining minutes → `store.clearAllSettings()`.

### Usage Monitoring
- Use `DeviceActivityMonitor` extension to detect when restricted apps are opened.
- Decrement `ScreenTimeBalance.consumedMinutes` in real time.

### Shield Customization
- Subclass `ShieldConfigurationDataSource` to show branded block screen.
- Include "Earn Screen Time" button that deep-links back to FitScreen.

### App Store Constraints
- FamilyControls entitlement requires Apple's approval (entitlement request form).
- Wording must use "digital wellbeing" / "screen-time wellness", NOT "parental control".
- Privacy policy must explain what Screen Time data is accessed and that nothing leaves the device.

---

## 5. Feature-to-Phase Mapping

| Phase | Features | Key Files |
|-------|----------|-----------|
| **Phase 0** (this) | Architecture, data model, folder structure, UI design system, code scaffolding | All model/protocol/stub files |
| **Phase 1** | Screen Time / FamilyControls authorization, `AppRule` editing UI with `FamilyActivityPicker`, `ScreenTimeBalance` logic, basic restriction flow, "Earn Screen Time" button | `ScreenTimeManager.swift`, `ScreenTimeSettingsView.swift`, `ManageScreenTimeUseCase.swift` |
| **Phase 2** | AVFoundation camera setup, Vision pose detection, rep-counting state machines (pushup + squat), exercise session UI with live camera, rep → minutes conversion | `VisionPoseDetector.swift`, `PushupRepCounter.swift`, `SquatRepCounter.swift`, `CameraManager.swift`, `ExerciseSessionView.swift` |
| **Phase 3** | Dashboard analytics (charts, 7-day history), streaks logic, badge system, settings (rep-to-minute editing, haptics/sound toggles, data export) | `DashboardView.swift`, `FetchDailyStatsUseCase.swift`, `SettingsView.swift`, `UserProgress.swift` |
| **Phase 4** | UX polish, permission error handling, privacy text, local data clearing, App Store wording review, build guide | All files (refinement pass) |

### Detailed Breakdown

**Phase 1 — App-Blocking + Screen-Time Accounting:**
- [ ] Implement `ScreenTimeManager.requestAuthorization()`
- [ ] Integrate `FamilyActivityPicker` in `ScreenTimeSettingsView`
- [ ] Implement `ManagedSettingsStore` shield logic
- [ ] Wire `ScreenTimeBalance` earn/consume flow
- [ ] Show blocked-app shield with "Earn Screen Time" CTA
- [ ] Handle denied permissions gracefully

**Phase 2 — Pose Detection + Rep Counting:**
- [ ] Set up `AVCaptureSession` with front camera in `CameraManager`
- [ ] Implement `VNDetectHumanBodyPoseRequest` in `VisionPoseDetector`
- [ ] Build pushup rep-state machine (elbow angle: >150° → <90° → >150°)
- [ ] Build squat rep-state machine (knee angle: >160° → <100° → >160°)
- [ ] Wire camera frames → pose detection → rep counter → UI
- [ ] Add `SwiftUI` camera preview layer
- [ ] Convert completed reps to minutes and update balance

**Phase 3 — Dashboard, Analytics, Gamification:**
- [ ] Build 7-day history chart (SwiftUI Charts or custom)
- [ ] Implement streak calculation logic
- [ ] Implement badge evaluation (50 Pushups Day, No-Doom Day, etc.)
- [ ] Settings: rep-to-minute stepper controls
- [ ] Settings: haptics + sound toggles with `UIImpactFeedbackGenerator`
- [ ] Settings: JSON data export to Files app

**Phase 4 — Polish & App Store Prep:**
- [ ] Refine all permission flows with clear error states
- [ ] Add in-app privacy disclosure text
- [ ] Add "Clear All Data" with confirmation
- [ ] Review all user-facing strings for App Store compliance
- [ ] Write build guide / README

---

## 6. Folder & File Structure

```
FitScreen/
├── App/
│   ├── FitScreenApp.swift            # @main entry point
│   ├── MainTabView.swift             # Custom tab bar (dashboard, screen time, settings)
│   └── AppDependencies.swift         # Dependency container / factory
│
├── UI/
│   ├── Common/
│   │   └── DesignSystem.swift        # Colors, fonts, card modifier, button styles
│   ├── Dashboard/
│   │   ├── DashboardView.swift       # Main dashboard with cards
│   │   └── DashboardViewModel.swift
│   ├── Exercise/
│   │   ├── ExerciseSessionView.swift # Camera + rep counter UI
│   │   └── ExerciseSessionViewModel.swift
│   ├── ScreenTime/
│   │   ├── ScreenTimeSettingsView.swift   # Rule management UI
│   │   └── ScreenTimeSettingsViewModel.swift
│   ├── Settings/
│   │   ├── SettingsView.swift        # App settings
│   │   └── SettingsViewModel.swift
│   └── Onboarding/
│       └── OnboardingView.swift      # First-launch flow
│
├── Domain/
│   ├── Models/
│   │   ├── ExerciseType.swift
│   │   ├── ExerciseSession.swift
│   │   ├── AppRule.swift
│   │   ├── ScreenTimeBalance.swift
│   │   ├── UserProgress.swift        # Includes Streak + Badge
│   │   ├── RepToMinutesRule.swift
│   │   └── DailyStat.swift
│   ├── Protocols/
│   │   ├── ScreenTimeManaging.swift
│   │   ├── PoseDetecting.swift       # Includes BodyPose struct
│   │   ├── RepCounting.swift         # Includes RepPhase enum
│   │   ├── ExerciseSessionRepository.swift
│   │   ├── AppRuleRepository.swift
│   │   ├── BalanceRepository.swift
│   │   └── UserProgressRepository.swift
│   └── UseCases/
│       ├── StartExerciseSessionUseCase.swift
│       ├── ManageScreenTimeUseCase.swift
│       └── FetchDailyStatsUseCase.swift
│
├── Data/
│   ├── Persistence/
│   │   └── LocalStore.swift          # JSON file-based storage engine
│   └── Repositories/
│       ├── LocalExerciseSessionRepository.swift
│       ├── LocalAppRuleRepository.swift
│       ├── LocalBalanceRepository.swift
│       └── LocalUserProgressRepository.swift
│
├── Platform/
│   ├── ScreenTime/
│   │   └── ScreenTimeManager.swift   # FamilyControls / ManagedSettings
│   ├── Vision/
│   │   ├── VisionPoseDetector.swift  # Vision body pose detection
│   │   ├── PushupRepCounter.swift    # Pushup state machine
│   │   └── SquatRepCounter.swift     # Squat state machine
│   └── Camera/
│       └── CameraManager.swift       # AVCaptureSession management
│
└── ARCHITECTURE.md                   # This document
```

---

## 7. Design System

The UI follows a **soft pastel, card-based wellness aesthetic**:

- **Background:** Warm beige (`#EDE3D9`)
- **Cards:** White with 20pt rounded corners, subtle shadow
- **Accent colors:** Sage green, lavender-blue, cream-yellow, blush pink, mint
- **Typography:** SF Rounded (`.rounded` design), bold headlines
- **Tab bar:** Custom floating capsule at bottom with 3 tabs
- **Buttons:** Pill-shaped (capsule) with pastel backgrounds
- **Layout:** ScrollView with stacked cards, 2-column grids for exercises

---

## Next Steps

Please review Phase 0 and tell me when I should move to **Phase 1** (App-blocking + Screen Time accounting core).
