import Foundation
import WatchKit
import CoreMotion

// MARK: - Metrics Manager
// Battery (→ HP) and live step count (via CoreMotion, real-time).
@MainActor
final class MetricsManager: ObservableObject {
    @Published var batteryPercent: Int = 100   // → HP
    @Published var steps: Int = 0

    let stepGoal = 500

    private let pedometer = CMPedometer()
    private var batteryTimer: Timer?

    func start() {
        // Battery
        WKInterfaceDevice.current().isBatteryMonitoringEnabled = true
        refreshBattery()
        batteryTimer = Timer.scheduledTimer(withTimeInterval: 30, repeats: true) { [weak self] _ in
            Task { @MainActor in self?.refreshBattery() }
        }

        // Live steps since start of day
        guard CMPedometer.isStepCountingAvailable() else { return }
        let startOfDay = Calendar.current.startOfDay(for: Date())
        pedometer.startUpdates(from: startOfDay) { [weak self] data, _ in
            guard let data else { return }
            let n = data.numberOfSteps.intValue
            Task { @MainActor in self?.steps = n }
        }
    }

    private func refreshBattery() {
        let level = WKInterfaceDevice.current().batteryLevel
        if level >= 0 { batteryPercent = Int((level * 100).rounded()) }
    }
}
