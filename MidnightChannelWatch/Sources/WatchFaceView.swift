import SwiftUI
import AVKit

struct WatchFaceView: View {
    @Environment(\.isLuminanceReduced) private var isLuminanceReduced

    var body: some View {
        P4Mosaic(isLuminanceReduced: isLuminanceReduced)
            .ignoresSafeArea()
            // Invisible VideoPlayer — watchOS auto-hides the status-bar time.
            .background(TimeHider())
    }
}

// MARK: - Status-bar time hider
private struct TimeHider: View {
    var body: some View {
        VideoPlayer(player: nil, videoOverlay: { EmptyView() })
            .focusable(false)
            .disabled(true)
            .opacity(0)
            .allowsHitTesting(false)
            .accessibilityHidden(true)
    }
}

// MARK: - P4 Mosaic Background
// Frame-style tile mosaic from the sketch:
//   Top row:        [ Y | Y ]  + tall CREAM top-right (extends down)
//   Left column:    CREAM (upper) / YELLOW (lower)
//   Right-lower:    YELLOW
//   Center:         big YELLOW stage
//   Bottom:         wide YELLOW strip
// Fills the whole screen, yellow base, thin black separators.
private struct P4Mosaic: View {
    let isLuminanceReduced: Bool

    private var yellow: Color { isLuminanceReduced ? P4Color.yellow.opacity(0.35) : P4Color.yellow }
    private var cream:  Color { isLuminanceReduced ? P4Color.cream.opacity(0.30)  : P4Color.cream }
    private var line:   Color { Color.black.opacity(isLuminanceReduced ? 0.5 : 0.85) }

    // Layout fractions
    private let topH:   CGFloat = 0.22    // top row height
    private let botY:   CGFloat = 0.85    // bottom strip starts here
    private let sideW:  CGFloat = 0.18    // side column width (SAME for left & right)
    // Left column: Yellow (top) / Cream (tall middle) / Yellow (bottom)
    private let leftCreamTop: CGFloat = 0.22   // left cream starts here (yellow above)
    private let leftCreamBot: CGFloat = 0.62   // left cream ends here (yellow below)
    // Right column: Cream (from very top) / Yellow (bottom)
    private let rightCreamBot: CGFloat = 0.58  // right cream ends here (yellow below)

    var body: some View {
        GeometryReader { geo in
            let w = geo.size.width
            let h = geo.size.height
            let rightX = 1.0 - sideW   // right column starts here

            ZStack {
                // Yellow base — fills everything
                yellow

                // ── CREAM tiles (same width, asymmetric vertical placement) ──
                // LEFT cream — tall, in the middle band (yellow above + below)
                tile(cream, 0.0, leftCreamTop, sideW, leftCreamBot - leftCreamTop, geo)
                // RIGHT cream — tall, from the very top (yellow only below)
                tile(cream, rightX, 0.0, sideW, rightCreamBot, geo)

                // ── BLACK separator lines ──
                Canvas { ctx, size in
                    func stroke(_ a: CGPoint, _ b: CGPoint, _ lw: CGFloat) {
                        var p = Path(); p.move(to: a); p.addLine(to: b)
                        ctx.stroke(p, with: .color(line), lineWidth: lw)
                    }

                    // Top row horizontal divider (above the center stage, left portion)
                    stroke(CGPoint(x: 0, y: h*topH), CGPoint(x: w*sideW, y: h*topH), 2.5)
                    // Top row vertical: Y | Y split (top-left area)
                    stroke(CGPoint(x: w*0.42, y: 0), CGPoint(x: w*0.42, y: h*topH), 2.5)
                    stroke(CGPoint(x: w*sideW, y: h*topH), CGPoint(x: w*rightX, y: h*topH), 2.5)

                    // LEFT column: right edge + cream top/bottom splits
                    stroke(CGPoint(x: w*sideW, y: h*topH), CGPoint(x: w*sideW, y: h*botY), 2.5)
                    stroke(CGPoint(x: 0, y: h*leftCreamTop), CGPoint(x: w*sideW, y: h*leftCreamTop), 2.0)
                    stroke(CGPoint(x: 0, y: h*leftCreamBot), CGPoint(x: w*sideW, y: h*leftCreamBot), 2.0)

                    // RIGHT column: left edge + cream/yellow split
                    stroke(CGPoint(x: w*rightX, y: 0), CGPoint(x: w*rightX, y: h*botY), 2.5)
                    stroke(CGPoint(x: w*rightX, y: h*rightCreamBot), CGPoint(x: w, y: h*rightCreamBot), 2.0)

                    // Bottom strip divider
                    stroke(CGPoint(x: 0, y: h*botY), CGPoint(x: w, y: h*botY), 2.5)
                }
            }
            .frame(width: w, height: h)
        }
    }

    private func tile(_ color: Color, _ x: CGFloat, _ y: CGFloat, _ rw: CGFloat, _ rh: CGFloat,
                      _ geo: GeometryProxy) -> some View {
        Rectangle()
            .fill(color)
            .frame(width: geo.size.width * rw, height: geo.size.height * rh)
            .position(x: geo.size.width * (x + rw/2), y: geo.size.height * (y + rh/2))
    }
}
