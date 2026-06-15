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

    func requestAuthorizationAndStart() {
        guard HKHealthStore.isHealthDataAvailable() else { return }

        let typesToShare: Set = [HKQuantityType.workoutType()]
        let typesToRead:  Set<HKObjectType> = []

        healthStore.requestAuthorization(toShare: typesToShare, read: typesToRead) { [weak self] granted, _ in
            guard granted else { return }
            Task { @MainActor in
                self?.startSession()
            }
        }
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
        } catch {
            // HealthKit session failed — app still works, just won't stay foregrounded as aggressively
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
                                    date: Date) {}

    nonisolated func workoutSession(_ workoutSession: HKWorkoutSession,
                                    didFailWithError error: Error) {}
}

extension WorkoutManager: HKLiveWorkoutBuilderDelegate {
    nonisolated func workoutBuilderDidCollectEvent(_ workoutBuilder: HKLiveWorkoutBuilder) {}

    nonisolated func workoutBuilder(_ workoutBuilder: HKLiveWorkoutBuilder,
                                    didCollectDataOf collectedTypes: Set<HKSampleType>) {}
}
