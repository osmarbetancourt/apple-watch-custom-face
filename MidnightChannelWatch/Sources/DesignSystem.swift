import SwiftUI

// MARK: - Persona 4 Color Palette
enum P4Color {
    static let background    = Color.black
    static let staticBg      = Color(red: 0.10,  green: 0.083, blue: 0.0)
    // P4 saturated golden yellow — exact brand color #F3C719
    static let yellow        = Color(red: 0.953, green: 0.780, blue: 0.098)
    static let yellowDim     = Color(red: 0.953, green: 0.780, blue: 0.098).opacity(0.2)
    static let yellowGlow    = Color(red: 1.0,   green: 0.9,   blue: 0.2)
    // Cream / off-white panel blocks (P4 comic-panel accent)
    static let cream         = Color(red: 0.97,  green: 0.93,  blue: 0.78)
    // P4 orange
    static let orange        = Color(red: 0.96,  green: 0.42,  blue: 0.0)
    static let orangeDim     = Color(red: 0.96,  green: 0.42,  blue: 0.0).opacity(0.6)
    // Off-white
    static let white         = Color(red: 0.96,  green: 0.94,  blue: 0.88)
    static let whiteDim      = Color(red: 0.96,  green: 0.94,  blue: 0.88).opacity(0.45)
    // HP / SP bars
    static let hpRed         = Color(red: 0.95,  green: 0.15,  blue: 0.15)
    static let spTeal        = Color(red: 0.10,  green: 0.78,  blue: 0.86)
    // Sunburst ray color (semi-transparent yellow-orange)
    static let sunburst      = Color(red: 1.0,   green: 0.75,  blue: 0.0).opacity(0.07)
    // Always-on
    static let dimOverlay    = Color.black.opacity(0.75)
}

// MARK: - Typography
enum P4Font {
    private static let name = "Fontsona 4 Golden"

    static func time(_ size: CGFloat) -> Font {
        .custom(name, size: size)
    }
    static func label(_ size: CGFloat) -> Font {
        .custom(name, size: size)
    }
    static func mono(_ size: CGFloat) -> Font {
        .custom(name, size: size)
    }
    static func body(_ size: CGFloat) -> Font {
        .custom(name, size: size)
    }
}

// MARK: - Layout Constants
enum P4Layout {
    static let borderWidth: CGFloat   = 3
    static let dividerHeight: CGFloat = 1.5
    static let headerHeight: CGFloat  = 20
    static let footerHeight: CGFloat  = 22
    static let cornerRadius: CGFloat  = 4
    static let horizontalPad: CGFloat = 8
    static let tracking: CGFloat      = 3
}

// MARK: - Arcana Labels (P4 Major Arcana for flavor text)
enum Arcana: String, CaseIterable {
    case fool       = "FOOL"
    case magician   = "MAGICIAN"
    case priestess  = "PRIESTESS"
    case empress    = "EMPRESS"
    case emperor    = "EMPEROR"
    case hierophant = "HIEROPHANT"
    case lovers     = "LOVERS"
    case chariot    = "CHARIOT"
    case justice    = "JUSTICE"
    case hermit     = "HERMIT"
    case fortune    = "FORTUNE"
    case strength   = "STRENGTH"
    case hanged     = "HANGED MAN"
    case death      = "DEATH"
    case temperance = "TEMPERANCE"
    case devil      = "DEVIL"
    case tower      = "TOWER"
    case star       = "STAR"
    case moon       = "MOON"
    case sun        = "SUN"
    case judgement  = "JUDGEMENT"
    case world      = "WORLD"
}

// MARK: - Helpers
extension Color {
    init(hex: String) {
        let hex = hex.trimmingCharacters(in: CharacterSet.alphanumerics.inverted)
        var int: UInt64 = 0
        Scanner(string: hex).scanHexInt64(&int)
        let r = Double((int >> 16) & 0xFF) / 255
        let g = Double((int >> 8) & 0xFF) / 255
        let b = Double(int & 0xFF) / 255
        self.init(red: r, green: g, blue: b)
    }
}
