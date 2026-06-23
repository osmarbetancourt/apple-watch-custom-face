import Foundation
import WatchKit
import HealthKit

// MARK: - Metrics Manager
// Battery (→ HP) and today's step count via HealthKit (strictly midnight→now).
@MainActor
final class MetricsManager: ObservableObject {
    @Published var batteryPercent: Int = 100
    @Published var steps: Int = 0

    let stepGoal = 500

    private let healthStore = HKHealthStore()
    private var batteryTimer: Timer?
    private var stepTimer: Timer?

    func start() {
        // Battery
        WKInterfaceDevice.current().isBatteryMonitoringEnabled = true
        refreshBattery()
        batteryTimer = Timer.scheduledTimer(withTimeInterval: 30, repeats: true) { [weak self] _ in
            Task { @MainActor in self?.refreshBattery() }
        }

        // Steps — request permission then poll every 30s
        guard HKHealthStore.isHealthDataAvailable() else { return }
        let stepType = HKQuantityType(.stepCount)
        healthStore.requestAuthorization(toShare: [], read: [stepType]) { [weak self] ok, _ in
            guard ok else { return }
            Task { @MainActor in
                self?.refreshSteps()
                self?.stepTimer = Timer.scheduledTimer(withTimeInterval: 30, repeats: true) { [weak self] _ in
                    Task { @MainActor in self?.refreshSteps() }
                }
            }
        }
    }

    private func refreshSteps() {
        let stepType = HKQuantityType(.stepCount)
        let startOfDay = Calendar.current.startOfDay(for: Date())
        let predicate = HKQuery.predicateForSamples(withStart: startOfDay, end: Date())
        let query = HKStatisticsQuery(quantityType: stepType, quantitySamplePredicate: predicate, options: .cumulativeSum) { [weak self] _, result, _ in
            let count = result?.sumQuantity()?.doubleValue(for: .count()) ?? 0
            Task { @MainActor in self?.steps = Int(count) }
        }
        healthStore.execute(query)
    }

    private func refreshBattery() {
        let level = WKInterfaceDevice.current().batteryLevel
        if level >= 0 { batteryPercent = Int((level * 100).rounded()) }
    }
}
