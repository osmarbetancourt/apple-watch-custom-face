import SwiftUI

// MARK: - P4 Golden Weather Icon
// Hand-drawn to match the P4G TV-forecast icons: a bold shape on a dark
// rounded tile — orange sunburst, blue umbrella, grey clouds, lightning, snow.
struct P4WeatherIcon: View {
    let condition: WeatherManager.Condition
    var size: CGFloat = 26

    private let tile = Color(red: 0.13, green: 0.13, blue: 0.13)
    private let orange = Color(red: 0.96, green: 0.55, blue: 0.08)
    private let blue = Color(red: 0.30, green: 0.55, blue: 0.95)
    private let grey = Color(red: 0.78, green: 0.78, blue: 0.78)
    private let bolt = Color(red: 0.98, green: 0.85, blue: 0.20)

    var body: some View {
        icon
            .frame(width: size, height: size)
    }

    @ViewBuilder private var icon: some View {
        switch condition {
        case .sunny:
            Sunburst().fill(orange)
        case .cloudy:
            Image("cloudy_icon").resizable().scaledToFit()
        case .fog:
            Image("fog_icon").resizable().scaledToFit()
        case .rain:
            Image("rain_icon").resizable().scaledToFit()
        case .storm:
            Image("storm_icon").resizable().scaledToFit()
        case .snow:
            Snow().fill(grey)
        case .unknown:
            Image("cloudy_icon").resizable().scaledToFit().opacity(0.6)
        }
    }
}

// Spiky sun: a filled disc with triangular rays.
private struct Sunburst: Shape {
    func path(in rect: CGRect) -> Path {
        var p = Path()
        let c = CGPoint(x: rect.midX, y: rect.midY)
        let rays = 12
        let inner = rect.width * 0.22
        let outer = rect.width * 0.5
        for i in 0..<rays {
            let a0 = (Double(i) / Double(rays)) * 2 * .pi
            let a1 = (Double(i) + 0.5) / Double(rays) * 2 * .pi
            let a2 = (Double(i) + 1) / Double(rays) * 2 * .pi
            func pt(_ a: Double, _ r: CGFloat) -> CGPoint {
                CGPoint(x: c.x + cos(a) * r, y: c.y + sin(a) * r)
            }
            if i == 0 { p.move(to: pt(a0, inner)) }
            p.addLine(to: pt(a1, outer))
            p.addLine(to: pt(a2, inner))
        }
        p.closeSubpath()
        // Solid core disc.
        p.addEllipse(in: CGRect(x: c.x - inner, y: c.y - inner, width: inner * 2, height: inner * 2))
        return p
    }
}

// Two overlapping cloud puffs.
private struct CloudPair: Shape {
    func path(in rect: CGRect) -> Path {
        var p = Path()
        let w = rect.width, h = rect.height
        func cloud(_ ox: CGFloat, _ oy: CGFloat, _ s: CGFloat) {
            let base = CGRect(x: rect.minX + ox, y: rect.minY + oy + h * 0.28 * s,
                              width: w * 0.7 * s, height: h * 0.32 * s)
            p.addRoundedRect(in: base, cornerSize: CGSize(width: h * 0.16, height: h * 0.16))
            p.addEllipse(in: CGRect(x: base.minX + base.width * 0.05, y: base.minY - h * 0.18 * s,
                                    width: w * 0.32 * s, height: h * 0.32 * s))
            p.addEllipse(in: CGRect(x: base.minX + base.width * 0.38, y: base.minY - h * 0.26 * s,
                                    width: w * 0.36 * s, height: h * 0.36 * s))
        }
        cloud(w * 0.0, h * 0.10, 0.85)
        cloud(w * 0.18, h * -0.02, 1.0)
        return p
    }
}

// Umbrella: solid canopy arc + straight handle. Kept simple so it reads at 20px.
private struct Umbrella: Shape {
    func path(in rect: CGRect) -> Path {
        var p = Path()
        let cx = rect.midX
        let cy = rect.minY + rect.height * 0.42
        let r  = rect.width * 0.46
        // Canopy — filled half-disc, flat bottom edge.
        p.move(to: CGPoint(x: cx - r, y: cy))
        p.addArc(center: CGPoint(x: cx, y: cy), radius: r,
                 startAngle: .degrees(180), endAngle: .degrees(0), clockwise: false)
        p.closeSubpath()
        // Straight handle as a thin rect.
        let hw = rect.width * 0.09
        p.addRect(CGRect(x: cx - hw / 2, y: cy, width: hw, height: r * 0.95))
        return p
    }
}

// Storm: grey cloud with a yellow bolt overlapping it — matches P4G reference.
private struct StormSplit: View {
    let blue: Color
    let bolt: Color
    var body: some View {
        ZStack {
            // Grey cloud shifted slightly upward.
            CloudPair()
                .fill(Color(red: 0.68, green: 0.68, blue: 0.68))
                .scaleEffect(0.85)
                .offset(y: -3)
            // Bold yellow bolt in the lower-center.
            Bolt().fill(bolt)
                .frame(width: 9, height: 13)
                .offset(x: 1, y: 4)
        }
    }
}

private struct Bolt: Shape {
    func path(in rect: CGRect) -> Path {
        var p = Path()
        let w = rect.width, h = rect.height
        p.move(to: CGPoint(x: rect.minX + w * 0.55, y: rect.minY))
        p.addLine(to: CGPoint(x: rect.minX + w * 0.15, y: rect.minY + h * 0.55))
        p.addLine(to: CGPoint(x: rect.minX + w * 0.45, y: rect.minY + h * 0.55))
        p.addLine(to: CGPoint(x: rect.minX + w * 0.30, y: rect.maxY))
        p.addLine(to: CGPoint(x: rect.minX + w * 0.85, y: rect.minY + h * 0.40))
        p.addLine(to: CGPoint(x: rect.minX + w * 0.50, y: rect.minY + h * 0.40))
        p.closeSubpath()
        return p
    }
}

private struct Snow: Shape {
    func path(in rect: CGRect) -> Path {
        var p = Path()
        let c = CGPoint(x: rect.midX, y: rect.midY)
        let r = rect.width * 0.42
        for i in 0..<6 {
            let a = Double(i) / 6 * 2 * .pi
            p.move(to: c)
            p.addLine(to: CGPoint(x: c.x + cos(a) * r, y: c.y + sin(a) * r))
        }
        return p.strokedPath(StrokeStyle(lineWidth: rect.width * 0.08, lineCap: .round))
    }
}
