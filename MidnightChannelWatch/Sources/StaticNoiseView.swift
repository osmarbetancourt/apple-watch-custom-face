import SwiftUI

// Midnight Channel TV static renderer.
// Uses Canvas + TimelineView for GPU-accelerated per-frame noise.
// The "tune-in" effect: on appear, static is dense → fades out over ~0.6s.
struct StaticNoiseView: View {
    // 0 = full static, 1 = clear
    var clarity: Double = 1.0
    // true when wrist is down (always-on) — kills the animation for battery
    var isLuminanceReduced: Bool = false

    // Tile size — larger = chunkier CRT-style static, smaller = film grain
    private let tileSize: CGFloat = 3

    var body: some View {
        TimelineView(.animation(minimumInterval: 1.0 / 12.0, paused: isLuminanceReduced)) { context in
            Canvas { ctx, size in
                drawStatic(ctx: ctx, size: size, date: context.date, clarity: clarity)
            }
        }
        .allowsHitTesting(false)
    }

    private func drawStatic(ctx: GraphicsContext, size: CGSize, date: Date, clarity: Double) {
        let opacity = max(0, 1.0 - clarity) * 0.55
        guard opacity > 0.01 else { return }

        let cols = Int(size.width  / tileSize) + 1
        let rows = Int(size.height / tileSize) + 1

        // Seed from date so each frame differs — pseudo-random without Date.now
        var seed = UInt64(bitPattern: Int64(date.timeIntervalSince1970 * 1000)) &* 6364136223846793005 &+ 1442695040888963407

        for row in 0..<rows {
            for col in 0..<cols {
                seed = seed &* 6364136223846793005 &+ 1442695040888963407
                let val = Double((seed >> 33) & 0xFF) / 255.0

                // Yellow-tinted static — feels like P4's fog, not pure grey
                let r = val * 0.96
                let g = val * 0.77
                let b = val * 0.0
                let color = Color(red: r, green: g, blue: b).opacity(opacity)

                let rect = CGRect(
                    x: CGFloat(col) * tileSize,
                    y: CGFloat(row) * tileSize,
                    width: tileSize,
                    height: tileSize
                )
                ctx.fill(Path(rect), with: .color(color))
            }
        }
    }
}

// MARK: - Tune-in animation wrapper
// Drives clarity from 0 → 1 over tuneDuration seconds on appear.
struct TuneInStaticView: View {
    @State private var clarity: Double = 0.0
    @Environment(\.isLuminanceReduced) private var isLuminanceReduced

    private let tuneDuration: Double = 0.65

    var body: some View {
        StaticNoiseView(clarity: clarity, isLuminanceReduced: isLuminanceReduced)
            .onAppear {
                withAnimation(.easeOut(duration: tuneDuration)) {
                    clarity = 1.0
                }
            }
            .onChange(of: isLuminanceReduced) { reduced in
                // When wrist raises again, re-trigger the tune-in
                if !reduced {
                    clarity = 0.0
                    withAnimation(.easeOut(duration: tuneDuration)) {
                        clarity = 1.0
                    }
                }
            }
    }
}
