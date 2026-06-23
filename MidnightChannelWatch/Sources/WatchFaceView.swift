import SwiftUI
import AVKit

struct WatchFaceView: View {
    @Environment(\.isLuminanceReduced) private var isLuminanceReduced
    @EnvironmentObject private var workoutManager: WorkoutManager

    // Triggers the weakness glasses animation overlay.
    @State private var playWeakness = false

    // Triggers the persona fusion screen.
    @State private var showFusion = false

    // Live face metrics.
    @StateObject private var metrics = MetricsManager()
    @StateObject private var weather = WeatherManager()

    // Time plate aligns to the mosaic grid:
    // left edge = first-tile divider (0.42); plate sits anchored to the top,
    // ~70% in the top tile and ~30% spilling into the tile below (top-row line = 0.20)
    private let plateStartX: CGFloat = 0.42
    private let plateTopY: CGFloat = 0.07
    private let plateBottomY: CGFloat = 0.27

    private static let arcanaNames = [
        "arcana_fool", "arcana_magician", "arcana_priestess", "arcana_empress",
        "arcana_emperor", "arcana_hierophant", "arcana_lovers", "arcana_chariot",
        "arcana_justice", "arcana_hermit", "arcana_fortune", "arcana_strength",
        "arcana_hanged", "arcana_death", "arcana_temperance", "arcana_devil",
        "arcana_tower", "arcana_star", "arcana_moon", "arcana_sun",
        "arcana_judgement", "arcana_world_a", "arcana_world_b", "arcana_aeon",
        "arcana_back_card"
    ]
    private var todayArcana: String {
        let day = Calendar.current.component(.day, from: Date())
        return Self.arcanaNames[(day - 1) % Self.arcanaNames.count]
    }

    private func locationLine(label: String, value: String, dimmed: Bool) -> some View {
        VStack(spacing: 1) {
            Text(label)
                .font(P4Font.label(9))
                .foregroundColor(P4Color.yellow)
            Text(value)
                .font(P4Font.label(11))
                .foregroundColor(dimmed ? P4Color.cream.opacity(0.6) : P4Color.cream)
                .lineLimit(1)
                .minimumScaleFactor(0.5)
        }
        .frame(maxWidth: .infinity)
        .padding(.vertical, 4)
        .background(Color.black.opacity(dimmed ? 0.6 : 0.85))
    }

    var body: some View {
        ZStack {
            // ── The resting face ──
            TimelineView(.periodic(from: .now, by: 1.0)) { context in
                GeometryReader { geo in
                    let w = geo.size.width
                    let h = geo.size.height
                    let plateW = w * (1.0 - plateStartX)
                    let plateH = h * (plateBottomY - plateTopY)
                    ZStack(alignment: .topLeading) {
                        // Top-left P4 logo — pinned to true top-left corner.
                        // Tapping it triggers the weakness animation (intentional).
                        Image("p4g_logo")
                            .resizable()
                            .scaledToFit()
                            .frame(height: 38)
                            .opacity(isLuminanceReduced ? 0.5 : 1.0)
                            .padding(.leading, 6)
                            .padding(.top, 4)
                            .contentShape(Rectangle())
                            .onTapGesture {
                                guard !playWeakness else { return }
                                playWeakness = true
                            }

                        // Left cream tile — spinning arcana card, tap opens fusion
                        ArcanaCard(arcanaName: todayArcana, dimmed: isLuminanceReduced)
                            .onTapGesture { showFusion = true }
                            .position(x: w * 0.09, y: h * 0.38)

                        // P4G quarter-ring — top-right, behind the time plate
                        let ringSize = w * (1.0 - plateStartX) * 0.715
                        Image("yellow_circle")
                            .resizable()
                            .scaledToFit()
                            .frame(width: ringSize, height: ringSize)
                            .opacity(isLuminanceReduced ? 0.4 : 1.0)
                            .position(x: w - ringSize / 2, y: ringSize / 2)

                        // Right cream tile — country / city / floor
                        LocationTile(
                            country: weather.country,
                            city: weather.city,
                            dimmed: isLuminanceReduced
                        )
                        .frame(width: w * 0.18, height: h * 0.53)
                        .position(x: w - w * 0.09, y: h * 0.265)

                        // Black time plate — lower band, left edge on the grid line
                        TimePlate(date: context.date, isLuminanceReduced: isLuminanceReduced)
                            .frame(width: plateW, height: plateH, alignment: .center)
                            .position(x: w * plateStartX + plateW / 2,
                                      y: h * plateTopY + plateH / 2)

                        // Bottom P4G stat strips: HP (battery), SP (heart rate),
                        // steps, weather.
                        StatStrips(
                            hp: metrics.batteryPercent,
                            sp: workoutManager.heartRate,
                            steps: metrics.steps,
                            stepGoal: metrics.stepGoal,
                            tempC: weather.tempC,
                            condition: weather.condition,
                            dimmed: isLuminanceReduced
                        )
                        .frame(width: w, height: h * 0.22)
                        .position(x: w * 0.5, y: h * 0.89)

                        // Yu Narukami — anchored on TOP of the stat strips and
                        // above everything else (last = highest z-order).
                        Image("yu_narukami")
                            .resizable()
                            .scaledToFit()
                            .frame(width: w * 0.70, height: h * 0.52, alignment: .bottom)
                            .opacity(isLuminanceReduced ? 0.45 : 1.0)
                            .position(x: w * 0.5, y: h * 0.78 - (h * 0.52) / 2)
                    }
                }
                .ignoresSafeArea()
                // Mosaic fills the whole screen behind the content.
                .background {
                    P4Mosaic(isLuminanceReduced: isLuminanceReduced)
                        .ignoresSafeArea()
                }
            }
            // Invisible VideoPlayer — watchOS auto-hides the status-bar time.
            .background(TimeHider())

            // ── CRT / Midnight Channel overlay (over the face, under the anim) ──
            CRTEffect(dimmed: isLuminanceReduced)

            // ── Weakness animation overlay (on top of everything) ──
            WeaknessAnimation(isPlaying: $playWeakness)
                .allowsHitTesting(false)

            // ── Persona fusion overlay (same ZStack layer = no system chrome) ──
            if showFusion {
                FusionView(isPresented: $showFusion)
                    .ignoresSafeArea()
            }
        }
        .onAppear {
            metrics.start()
            weather.start()
        }
    }
}

// MARK: - Stat Strips (P4G bottom bar)
private struct StatStrips: View {
    let hp: Int
    let sp: Int
    let steps: Int
    let stepGoal: Int
    let tempC: Int?
    let condition: WeatherManager.Condition
    let dimmed: Bool

    private var ink: Color { dimmed ? P4Color.cream.opacity(0.6) : P4Color.cream }

    var body: some View {
        VStack(spacing: 3) {
            HStack(spacing: 4) {
                stat(label: "HP", value: "\(hp)")
                stat(label: "SP", value: sp > 0 ? "\(sp)" : "--")
            }
            HStack(spacing: 4) {
                stat(label: "STEP", value: "\(steps)")
                weatherStat
            }
        }
        .padding(.horizontal, 6)
    }

    private func stat(label: String, value: String) -> some View {
        HStack(spacing: 4) {
            Text(label)
                .font(P4Font.label(11))
                .foregroundColor(P4Color.yellow)
            Text(value)
                .font(P4Font.label(13))
                .foregroundColor(ink)
                .lineLimit(1)
                .minimumScaleFactor(0.6)
            Spacer(minLength: 0)
        }
        .padding(.horizontal, 6)
        .padding(.vertical, 3)
        .frame(maxWidth: .infinity)
        .background(Rectangle().fill(Color.black.opacity(dimmed ? 0.6 : 0.85)))
    }

    private var weatherStat: some View {
        HStack(spacing: 4) {
            P4WeatherIcon(condition: condition, size: 20)
            Text(tempC.map { "\($0)°" } ?? "--")
                .font(P4Font.label(13))
                .foregroundColor(ink)
            Spacer(minLength: 0)
        }
        .padding(.horizontal, 6)
        .padding(.vertical, 3)
        .frame(maxWidth: .infinity)
        .background(Rectangle().fill(Color.black.opacity(dimmed ? 0.6 : 0.85)))
    }
}

// MARK: - Time Plate (black overlay, top-right, P4G font)
private struct TimePlate: View {
    let date: Date
    let isLuminanceReduced: Bool

    private var cal: Calendar { Calendar.current }
    private var hourStr:   String { String(format: "%02d", cal.component(.hour, from: date)) }
    private var minuteStr: String { String(format: "%02d", cal.component(.minute, from: date)) }
    private var dateLine:  String {
        date.formatted(.dateTime.weekday(.abbreviated).month(.abbreviated).day()).uppercased()
    }

    private var ink: Color { isLuminanceReduced ? P4Color.cream.opacity(0.5) : P4Color.cream }

    var body: some View {
        VStack(alignment: .trailing, spacing: -2) {
            Text(dateLine)
                .font(P4Font.label(11))
                .foregroundColor(ink)
                .tracking(1)
                .lineLimit(1)
                .fixedSize()
            Text("\(hourStr):\(minuteStr)")
                .font(P4Font.time(32))
                .foregroundColor(ink)
                .lineLimit(1)
                .fixedSize()
        }
        .frame(maxWidth: .infinity, maxHeight: .infinity, alignment: .trailing)
        .padding(.trailing, 10)
        .background(
            Rectangle()
                .fill(isLuminanceReduced ? Color.black.opacity(0.7) : Color.black)
        )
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
    private let topH:   CGFloat = 0.20    // top row height (trimmed slightly)
    private let botY:   CGFloat = 0.78    // bottom strip starts here (taller footer)
    private let sideW:  CGFloat = 0.18    // side column width (SAME for left & right)
    // Left column: Yellow (top) / Cream (tall middle) / Yellow (bottom)
    private let leftCreamTop: CGFloat = 0.20   // left cream starts here (yellow above)
    private let leftCreamBot: CGFloat = 0.56   // left cream ends here (yellow below)
    // Right column: Cream (from very top) / Yellow (bottom)
    private let rightCreamBot: CGFloat = 0.53  // right cream ends here (yellow below)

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

                // ── CYAN inner-accent outline inside each tile (P4 print registration look) ──
                Canvas { ctx, size in
                    let accent = isLuminanceReduced ? P4Color.spTeal.opacity(0.18) : P4Color.spTeal.opacity(0.45)
                    let inset: CGFloat = 2
                    func frameRect(_ x: CGFloat, _ y: CGFloat, _ rw: CGFloat, _ rh: CGFloat) {
                        let r = CGRect(x: w*x + inset, y: h*y + inset,
                                       width: w*rw - inset*2, height: h*rh - inset*2)
                        ctx.stroke(Path(roundedRect: r, cornerRadius: 0.5), with: .color(accent), lineWidth: 1.0)
                    }
                    // Top row tiles (Y | Y) above the center, spanning 0..rightX
                    frameRect(0,      0,    0.42,          topH)             // top-left Y
                    frameRect(0.42,   0,    rightX - 0.42, topH)             // top-center Y
                    // Center stage
                    frameRect(sideW,  topH, rightX - sideW, botY - topH)     // center stage
                    // Left column tiles
                    frameRect(0,      topH,          sideW, leftCreamTop - topH)        // left top Y
                    frameRect(0,      leftCreamTop,  sideW, leftCreamBot - leftCreamTop) // left cream
                    frameRect(0,      leftCreamBot,  sideW, botY - leftCreamBot)        // left bottom Y
                    // Right column tiles
                    frameRect(rightX, 0,             sideW, rightCreamBot)              // right cream
                    frameRect(rightX, rightCreamBot, sideW, botY - rightCreamBot)       // right bottom Y
                    // Bottom strip
                    frameRect(0,      botY, 1.0, 1.0 - botY)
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

// MARK: - Location Tile (right cream column)
private struct LocationTile: View {
    let country: String?
    let city: String?
    let dimmed: Bool

    var body: some View {
        VStack {
            Spacer()
            VStack(spacing: 2) {
                Text(country ?? "--")
                    .font(P4Font.label(11))
                    .foregroundColor(.black)
                    .lineLimit(1)
                    .minimumScaleFactor(0.6)
                Text(city ?? "--")
                    .font(P4Font.label(10))
                    .foregroundColor(.black)
                    .lineLimit(1)
                    .minimumScaleFactor(0.5)
                    .multilineTextAlignment(.center)
            }
            .frame(maxWidth: .infinity)
            .padding(.horizontal, 2)
            .padding(.bottom, 6)
        }
        .frame(maxWidth: .infinity, maxHeight: .infinity)
    }
}
