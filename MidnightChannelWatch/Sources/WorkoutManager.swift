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

    // Live heart rate (BPM), shown on the face as Persona "HP".
    @Published var heartRate: Int = 0

    func requestAuthorizationAndStart() {
        guard HKHealthStore.isHealthDataAvailable() else { return }

        // Start the session IMMEDIATELY — do not wait for the authorization
        // prompt. On watchOS the Health permission sheet appears on the paired
        // iPHONE, and the auth callback never fires until the user answers it
        // there. Waiting on that callback meant the session never started if
        // the prompt was missed. The session itself doesn't need read/share
        // permission to start and hold the foreground, so we kick it off now
        // and request authorization in parallel (best-effort).
        startSession()

        let typesToShare: Set = [HKQuantityType.workoutType()]
        let typesToRead: Set<HKObjectType> = [HKQuantityType(.heartRate)]
        healthStore.requestAuthorization(toShare: typesToShare, read: typesToRead) { [weak self] _, _ in
            // Start the direct HR stream once auth is resolved (granted or not —
            // if denied the query just returns nothing).
            Task { @MainActor in self?.startHeartRateQuery() }
        }
    }

    // Direct heart-rate stream — independent of the workout builder, so SP
    // populates even if the builder's statistics lag.
    private var hrQuery: HKAnchoredObjectQuery?

    private func startHeartRateQuery() {
        guard hrQuery == nil else { return }
        let hrType = HKQuantityType(.heartRate)
        let unit = HKUnit.count().unitDivided(by: .minute())

        let handler: (HKAnchoredObjectQuery, [HKSample]?, [HKDeletedObject]?, HKQueryAnchor?, Error?) -> Void = { [weak self] _, samples, _, _, _ in
            guard let self,
                  let last = (samples as? [HKQuantitySample])?.last else { return }
            let bpm = Int(last.quantity.doubleValue(for: unit).rounded())
            Task { @MainActor in self.heartRate = bpm }
        }

        let query = HKAnchoredObjectQuery(type: hrType, predicate: nil,
                                          anchor: nil, limit: HKObjectQueryNoLimit,
                                          resultsHandler: handler)
        query.updateHandler = handler
        healthStore.execute(query)
        hrQuery = query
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
                                    didFailWithError error: Error) {
        print("[WorkoutManager] Session failed: \(error)")
    }
}

extension WorkoutManager: HKLiveWorkoutBuilderDelegate {
    nonisolated func workoutBuilderDidCollectEvent(_ workoutBuilder: HKLiveWorkoutBuilder) {}

    nonisolated func workoutBuilder(_ workoutBuilder: HKLiveWorkoutBuilder,
                                    didCollectDataOf collectedTypes: Set<HKSampleType>) {
        let hrType = HKQuantityType(.heartRate)
        guard collectedTypes.contains(hrType),
              let stats = workoutBuilder.statistics(for: hrType),
              let bpm = stats.mostRecentQuantity()?
                .doubleValue(for: HKUnit.count().unitDivided(by: .minute())) else { return }
        Task { @MainActor in self.heartRate = Int(bpm.rounded()) }
    }
}
