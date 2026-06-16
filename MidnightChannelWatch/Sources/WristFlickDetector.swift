import Foundation
import CoreMotion
import Combine

// MARK: - Wrist Flick Detector
// Apple's own "Wrist Flick" gesture is system-only (no public API), so we roll
// our own off CoreMotion. We watch the gyro's rotationRate for a sharp twist of
// the forearm — a quick flick spikes rotationRate.x/z well above normal motion.
// The HKWorkoutSession keeps these updates alive even when the wrist drops.
@MainActor
final class WristFlickDetector: ObservableObject {
    /// Fires once per detected flick.
    let flicked = PassthroughSubject<Void, Never>()

    private let motion = CMMotionManager()
    private let queue = OperationQueue()

    // Tuning: a deliberate flick spins fast; everyday motion stays well under this.
    private let spikeThreshold: Double = 6.0      // rad/s — sharp twist
    private let refractory: TimeInterval = 1.6    // ignore re-fires during/after the animation
    private var lastFire: Date = .distantPast

    func start() {
        guard motion.isDeviceMotionAvailable, !motion.isDeviceMotionActive else { return }
        motion.deviceMotionUpdateInterval = 1.0 / 50.0   // 50 Hz — responsive, modest battery
        motion.startDeviceMotionUpdates(to: queue) { [weak self] dm, _ in
            guard let self, let dm else { return }
            let r = dm.rotationRate
            let magnitude = (r.x * r.x + r.y * r.y + r.z * r.z).squareRoot()
            if magnitude > self.spikeThreshold {
                Task { @MainActor in self.fireIfReady() }
            }
        }
    }

    func stop() {
        motion.stopDeviceMotionUpdates()
    }

    private func fireIfReady() {
        let now = Date()
        guard now.timeIntervalSince(lastFire) > refractory else { return }
        lastFire = now
        flicked.send()
    }
}
