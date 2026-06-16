import Foundation
import HealthKit

// Starts and holds a silent HKWorkoutSession.
// This is the trick that keeps our app pinned in the watch foreground
// even after notifications, wrist-down, or crown presses — same technique Clockology uses.
@MainActor
final class WorkoutManager: NSObject, ObservableObject {
    private let healthStore = HKHealthStore()
    private var session: HKWorkoutSession?
    private var builder: HKLiveWorkoutBuilder?

    // DEBUG: surfaced on-screen so we can see if the session actually runs.
    @Published var debugStatus: String = "init"

    func requestAuthorizationAndStart() {
        guard HKHealthStore.isHealthDataAvailable() else {
            debugStatus = "no-healthdata"
            return
        }

        // Start the session IMMEDIATELY — do not wait for the authorization
        // prompt. On watchOS the Health permission sheet appears on the paired
        // iPHONE, and the auth callback never fires until the user answers it
        // there. Waiting on that callback meant the session never started if
        // the prompt was missed. The session itself doesn't need read/share
        // permission to start and hold the foreground, so we kick it off now
        // and request authorization in parallel (best-effort).
        startSession()

        let typesToShare: Set = [HKQuantityType.workoutType()]
        let typesToRead:  Set<HKObjectType> = []
        healthStore.requestAuthorization(toShare: typesToShare, read: typesToRead) { _, _ in }
    }

    private func startSession() {
        let config = HKWorkoutConfiguration()
        config.activityType = .other
        config.locationType  = .unknown

        do {
            let newSession = try HKWorkoutSession(healthStore: healthStore, configuration: config)
            let newBuilder = newSession.associatedWorkoutBuilder()
            newBuilder.dataSource = HKLiveWorkoutDataSource(healthStore: healthStore, workoutConfiguration: config)
            newSession.delegate = self
            newBuilder.delegate = self
            self.session = newSession
            self.builder = newBuilder
            newSession.startActivity(with: .now)
            newBuilder.beginCollection(withStart: .now) { _, _ in }
            debugStatus = "started:\(newSession.state.rawValue)"
        } catch {
            // HealthKit session failed — app still works, just won't stay foregrounded as aggressively
            debugStatus = "ERR:\(error.localizedDescription)"
            print("[WorkoutManager] Failed to start session: \(error)")
        }
    }

    func stop() {
        session?.end()
        builder?.endCollection(withEnd: .now) { [weak self] _, _ in
            self?.builder?.finishWorkout { _, _ in }
        }
        session = nil
        builder = nil
    }
}

extension WorkoutManager: HKWorkoutSessionDelegate {
    nonisolated func workoutSession(_ workoutSession: HKWorkoutSession,
                                    didChangeTo toState: HKWorkoutSessionState,
                                    from fromState: HKWorkoutSessionState,
                                    date: Date) {
        Task { @MainActor in self.debugStatus = "state:\(toState.rawValue)" }
    }

    nonisolated func workoutSession(_ workoutSession: HKWorkoutSession,
                                    didFailWithError error: Error) {
        Task { @MainActor in self.debugStatus = "FAIL:\(error.localizedDescription)" }
    }
}

extension WorkoutManager: HKLiveWorkoutBuilderDelegate {
    nonisolated func workoutBuilderDidCollectEvent(_ workoutBuilder: HKLiveWorkoutBuilder) {}

    nonisolated func workoutBuilder(_ workoutBuilder: HKLiveWorkoutBuilder,
                                    didCollectDataOf collectedTypes: Set<HKSampleType>) {}
}
