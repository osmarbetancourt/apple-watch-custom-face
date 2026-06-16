import SwiftUI

// MARK: - CRT / Midnight Channel Effect
// Heavy old-TV overlay: animated static snow, scanlines, a rolling bright band,
// flicker, and a CRT vignette. Animates while the wrist is up; freezes to a
// static frame when luminance is reduced (always-on) to save battery.
struct CRTEffect: View {
    let dimmed: Bool

    var body: some View {
        GeometryReader { geo in
            let w = geo.size.width
            let h = geo.size.height

            ZStack {
                if dimmed {
                    // Always-on: a single static frame, no animation.
                    staticFrame(w: w, h: h, t: 0)
                } else {
                    TimelineView(.periodic(from: .now, by: 1.0 / 12.0)) { ctx in
                        let t = ctx.date.timeIntervalSinceReferenceDate
                        staticFrame(w: w, h: h, t: t)
                    }
                }
            }
            .allowsHitTesting(false)
            .blendMode(.normal)
        }
        .ignoresSafeArea()
    }

    @ViewBuilder
    private func staticFrame(w: CGFloat, h: CGFloat, t: TimeInterval) -> some View {
        ZStack {
            // 1. Animated static snow — random grey specks.
            Canvas { ctx, size in
                let cols = 60
                let rows = 75
                let cw = size.width / CGFloat(cols)
                let ch = size.height / CGFloat(rows)
                // Cheap deterministic noise that shifts each frame.
                let seed = Int(t * 12)
                for r in 0..<rows {
                    for c in 0..<cols {
                        let n = (c * 73856093) ^ (r * 19349663) ^ (seed * 83492791)
                        let v = Double((n >> 8) & 0xFF) / 255.0
                        if v > 0.78 {
                            let rect = CGRect(x: CGFloat(c) * cw, y: CGFloat(r) * ch, width: cw, height: ch)
                            ctx.fill(Path(rect), with: .color(.white.opacity((v - 0.78) * 1.3)))
                        }
                    }
                }
            }
            .opacity(0.22)

            // 2. Scanlines — dark horizontal lines.
            Canvas { ctx, size in
                let gap: CGFloat = 3
                var y: CGFloat = 0
                while y < size.height {
                    let rect = CGRect(x: 0, y: y, width: size.width, height: 1)
                    ctx.fill(Path(rect), with: .color(.black.opacity(0.45)))
                    y += gap
                }
            }

            // 3. Rolling bright band — a horizontal sweep drifting down.
            let bandY = (t.truncatingRemainder(dividingBy: 4.0) / 4.0) * h
            LinearGradient(
                colors: [.clear, .white.opacity(0.10), .clear],
                startPoint: .top, endPoint: .bottom
            )
            .frame(height: h * 0.18)
            .position(x: w / 2, y: bandY)

            // 4. CRT vignette — darkened curved corners.
            RadialGradient(
                colors: [.clear, .clear, .black.opacity(0.55)],
                center: .center,
                startRadius: w * 0.30,
                endRadius: w * 0.75
            )

            // 5. Flicker — faint full-screen brightness wobble.
            Color.white.opacity(0.02 + 0.02 * abs(sin(t * 9)))
        }
    }
}
