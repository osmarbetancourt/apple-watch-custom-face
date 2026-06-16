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
        ZStack {
            RoundedRectangle(cornerRadius: size * 0.18)
                .fill(tile)
            icon
                .frame(width: size * 0.74, height: size * 0.74)
        }
        .frame(width: size, height: size)
    }

    @ViewBuilder private var icon: some View {
        switch condition {
        case .sunny:           Sunburst().fill(orange)
        case .cloudy, .fog:    CloudPair().fill(grey)
        case .rain:            Umbrella().fill(blue)
        case .storm:           StormSplit(blue: blue, bolt: bolt)
        case .snow:            Snow().fill(grey)
        case .unknown:         CloudPair().fill(grey.opacity(0.6))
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

// Umbrella: canopy arc + handle.
private struct Umbrella: Shape {
    func path(in rect: CGRect) -> Path {
        var p = Path()
        let c = CGPoint(x: rect.midX, y: rect.midY - rect.height * 0.05)
        let r = rect.width * 0.45
        // Canopy (half disc).
        p.move(to: CGPoint(x: c.x - r, y: c.y))
        p.addArc(center: c, radius: r, startAngle: .degrees(180), endAngle: .degrees(0), clockwise: false)
        // Scalloped bottom.
        let scallops = 4
        for i in stride(from: scallops, through: 1, by: -1) {
            let x0 = c.x - r + (CGFloat(i) / CGFloat(scallops)) * 2 * r
            let xMid = x0 - r / CGFloat(scallops)
            p.addQuadCurve(to: CGPoint(x: x0 - 2 * r / CGFloat(scallops), y: c.y),
                           control: CGPoint(x: xMid, y: c.y + r * 0.22))
        }
        p.closeSubpath()
        // Handle.
        let hw = rect.width * 0.07
        p.addRect(CGRect(x: c.x - hw / 2, y: c.y, width: hw, height: r * 1.05))
        let hook = rect.width * 0.12
        p.addEllipse(in: CGRect(x: c.x - hook, y: c.y + r * 0.85, width: hook, height: hook))
        return p
    }
}

// Storm: umbrella on the left, lightning bolt on the right, split corner-to-corner.
private struct StormSplit: View {
    let blue: Color
    let bolt: Color
    var body: some View {
        ZStack {
            Umbrella().fill(blue)
                .mask(TriangleTopLeft())
            Bolt().fill(bolt)
                .frame(width: 12, height: 16)
                .offset(x: 7, y: 4)
        }
    }
}

private struct TriangleTopLeft: Shape {
    func path(in rect: CGRect) -> Path {
        var p = Path()
        p.move(to: CGPoint(x: rect.minX, y: rect.minY))
        p.addLine(to: CGPoint(x: rect.maxX, y: rect.minY))
        p.addLine(to: CGPoint(x: rect.minX, y: rect.maxY))
        p.closeSubpath()
        return p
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
