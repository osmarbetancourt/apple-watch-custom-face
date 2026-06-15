import SwiftUI

// MARK: - Yu Narukami Pixel Sprite
// Hand-coded 16x24 pixel art of Yu in his school uniform + glasses.
// Each row is a bitmask (UInt32). Colors indexed per-pixel.
// Frame 0 = idle A, Frame 1 = idle B (breath), Frame 2 = summon pose

enum YuPixel: UInt8 {
    case clear  = 0
    case skin   = 1  // #F5CBA7
    case hair   = 2  // #1A1A2E (dark navy — Yu's silver rendered dark at small scale)
    case uniform = 3 // #1C2B4A (dark blue-grey school uniform)
    case shirt  = 4  // #F0EFE4 (white shirt)
    case tie    = 5  // #8B0000 (dark red tie)
    case glasses = 6 // #F5C400 (P4 yellow glasses — his signature)
    case glint  = 7  // #FFFFFF (glasses glint flash)
    case shadow = 8  // #0A0A0A (dark outline)
    case sword  = 9  // #C0C0C0 (Izanagi sword — appears in summon pose)
    case swordGlow = 10 // #F5C400 (sword glow)
}

private let skin:      Color = Color(red: 0.961, green: 0.796, blue: 0.655)
private let hair:      Color = Color(red: 0.102, green: 0.102, blue: 0.180)
private let uniform:   Color = Color(red: 0.110, green: 0.169, blue: 0.290)
private let shirt:     Color = Color(red: 0.941, green: 0.937, blue: 0.894)
private let tie:       Color = Color(red: 0.545, green: 0.0,   blue: 0.0  )
private let glasses:   Color = Color(red: 0.961, green: 0.769, blue: 0.0  )
private let glint:     Color = Color.white
private let shadow:    Color = Color(red: 0.039, green: 0.039, blue: 0.039)
private let sword:     Color = Color(red: 0.753, green: 0.753, blue: 0.753)
private let swordGlow: Color = Color(red: 0.961, green: 0.769, blue: 0.0  )

private func pixelColor(_ p: UInt8) -> Color? {
    switch YuPixel(rawValue: p) {
    case .clear:     return nil
    case .skin:      return skin
    case .hair:      return hair
    case .uniform:   return uniform
    case .shirt:     return shirt
    case .tie:       return tie
    case .glasses:   return glasses
    case .glint:     return glint
    case .shadow:    return shadow
    case .sword:     return sword
    case .swordGlow: return swordGlow
    case .none:      return nil
    }
}

// 16 wide x 24 tall — each inner array is one row top→bottom
// p = pixel value from YuPixel enum
private typealias SpriteRow = [UInt8]
private typealias SpriteFrame = [SpriteRow]

// MARK: Idle Frame A — neutral stance
private let yuIdleA: SpriteFrame = [
    // row 0-3: hair top
    [0,0,0,2,2,2,2,2,2,2,2,2,0,0,0,0],
    [0,0,2,2,2,2,2,2,2,2,2,2,2,0,0,0],
    [0,2,2,2,2,2,2,2,2,2,2,2,2,2,0,0],
    [0,2,2,2,1,1,1,1,1,1,1,2,2,2,0,0],
    // row 4-7: face
    [0,2,2,1,1,1,1,1,1,1,1,1,2,2,0,0],
    [0,0,2,1,6,6,1,1,6,6,1,1,2,0,0,0],  // glasses row
    [0,0,2,1,1,1,1,1,1,1,1,1,2,0,0,0],
    [0,0,2,1,1,1,8,1,1,1,1,1,2,0,0,0],  // mouth hint
    // row 8-9: neck / collar
    [0,0,0,2,1,1,1,1,1,1,2,0,0,0,0,0],
    [0,0,0,0,3,1,5,5,1,3,0,0,0,0,0,0],  // collar + tie
    // row 10-15: torso
    [0,0,0,3,3,4,5,5,4,3,3,0,0,0,0,0],
    [0,0,3,3,3,4,5,5,4,3,3,3,0,0,0,0],
    [0,0,3,3,3,4,4,4,4,3,3,3,0,0,0,0],
    [0,0,3,3,3,3,4,4,3,3,3,3,0,0,0,0],
    [0,0,3,3,3,3,3,3,3,3,3,3,0,0,0,0],
    [0,0,3,3,3,3,3,3,3,3,3,3,0,0,0,0],
    // row 16-19: arms + lower torso
    [0,3,3,3,3,3,3,3,3,3,3,3,3,0,0,0],
    [0,3,3,3,3,3,3,3,3,3,3,3,3,0,0,0],
    [0,3,3,1,3,3,3,3,3,3,3,1,3,0,0,0],  // hands peeking
    [0,0,3,1,3,3,3,3,3,3,3,1,0,0,0,0],
    // row 20-23: legs
    [0,0,3,3,3,3,3,3,3,3,3,0,0,0,0,0],
    [0,0,3,3,0,0,3,3,0,0,3,0,0,0,0,0],
    [0,0,3,3,0,0,3,3,0,0,3,0,0,0,0,0],
    [0,0,8,8,0,0,8,8,0,0,8,0,0,0,0,0],  // shoes outline
]

// MARK: Idle Frame B — slight breath (torso shifted 1px down)
private let yuIdleB: SpriteFrame = [
    [0,0,0,2,2,2,2,2,2,2,2,2,0,0,0,0],
    [0,0,2,2,2,2,2,2,2,2,2,2,2,0,0,0],
    [0,2,2,2,2,2,2,2,2,2,2,2,2,2,0,0],
    [0,2,2,2,1,1,1,1,1,1,1,2,2,2,0,0],
    [0,2,2,1,1,1,1,1,1,1,1,1,2,2,0,0],
    [0,0,2,1,6,6,1,1,6,6,1,1,2,0,0,0],
    [0,0,2,1,1,1,1,1,1,1,1,1,2,0,0,0],
    [0,0,2,1,1,1,8,1,1,1,1,1,2,0,0,0],
    [0,0,0,2,1,1,1,1,1,1,2,0,0,0,0,0],
    [0,0,0,0,0,3,1,5,5,1,3,0,0,0,0,0],  // slight shift
    [0,0,0,3,3,4,5,5,4,3,3,3,0,0,0,0],
    [0,0,3,3,3,4,5,5,4,3,3,3,0,0,0,0],
    [0,0,3,3,3,4,4,4,4,3,3,3,0,0,0,0],
    [0,0,3,3,3,3,4,4,3,3,3,3,0,0,0,0],
    [0,0,3,3,3,3,3,3,3,3,3,3,0,0,0,0],
    [0,0,3,3,3,3,3,3,3,3,3,3,0,0,0,0],
    [0,3,3,3,3,3,3,3,3,3,3,3,3,0,0,0],
    [0,3,3,3,3,3,3,3,3,3,3,3,3,0,0,0],
    [0,3,3,1,3,3,3,3,3,3,3,1,3,0,0,0],
    [0,0,3,1,3,3,3,3,3,3,3,1,0,0,0,0],
    [0,0,3,3,3,3,3,3,3,3,3,0,0,0,0,0],
    [0,0,3,3,0,0,3,3,0,0,3,0,0,0,0,0],
    [0,0,3,3,0,0,3,3,0,0,3,0,0,0,0,0],
    [0,0,8,8,0,0,8,8,0,0,8,0,0,0,0,0],
]

// MARK: Summon Frame — arm raised forward, Persona summon pose
private let yuSummon: SpriteFrame = [
    [0,0,0,2,2,2,2,2,2,2,2,0,0,0,0,0],
    [0,0,2,2,2,2,2,2,2,2,2,2,0,0,0,0],
    [0,2,2,2,2,2,2,2,2,2,2,2,2,0,0,0],
    [0,2,2,2,1,1,1,1,1,1,2,2,2,0,0,0],
    [0,2,2,1,1,1,1,1,1,1,1,2,2,0,0,0],
    [0,0,2,1,6,6,1,1,6,7,1,2,0,0,0,0],  // glint on right glass
    [0,0,2,1,1,1,1,1,1,1,1,2,0,0,0,0],
    [0,0,2,1,1,1,8,8,1,1,1,2,0,0,0,0],  // determined mouth
    [0,0,0,2,1,1,1,1,1,2,0,0,0,0,0,0],
    [0,0,0,0,3,1,5,5,1,3,0,0,0,0,0,0],
    [0,0,0,3,3,4,5,5,4,3,3,0,0,0,0,0],
    [0,0,3,3,3,4,4,4,4,3,3,3,0,0,0,0],
    [0,3,3,3,3,4,4,4,3,3,3,0,0,0,0,0],  // right arm raised
    [0,3,1,3,3,3,4,3,3,3,3,0,0,0,0,0],  // arm/hand extended
    [0,1,1,3,3,3,3,3,3,3,0,0,0,0,0,0],
    [0,0,0,3,3,3,3,3,3,3,3,0,0,0,0,0],
    [0,0,3,3,3,3,3,3,3,3,3,3,0,0,0,0],
    [0,0,3,3,3,3,3,3,3,3,3,3,0,0,0,0],
    [0,0,3,3,3,3,3,3,3,3,3,1,3,0,0,0],
    [0,0,3,1,3,3,3,3,3,3,3,1,0,0,0,0],
    [0,0,3,3,3,3,3,3,3,3,3,0,0,0,0,0],
    [0,0,3,3,0,0,3,3,0,0,3,0,0,0,0,0],
    [0,0,3,3,0,0,3,3,0,0,3,0,0,0,0,0],
    [0,0,8,8,0,0,8,8,0,0,8,0,0,0,0,0],
]

// MARK: - Sprite Renderer
struct YuSpriteView: View {
    // scale: multiply each pixel — 2 = 32x48pt, 3 = 48x72pt
    var scale: CGFloat = 2.5
    var showGlint: Bool = false
    var frame: Int = 0  // 0 = idleA, 1 = idleB, 2 = summon

    private var sprite: SpriteFrame {
        switch frame {
        case 1:  return yuIdleB
        case 2:  return yuSummon
        default: return yuIdleA
        }
    }

    private let cols = 16
    private let rows = 24

    var body: some View {
        Canvas { ctx, _ in
            for (rowIdx, row) in sprite.enumerated() {
                for (colIdx, pixelVal) in row.enumerated() {
                    var colorToUse: Color? = pixelColor(pixelVal)
                    // Glasses glint override — flash white on glint frames
                    if showGlint && (pixelVal == YuPixel.glasses.rawValue) {
                        colorToUse = glint
                    }
                    guard let color = colorToUse else { continue }
                    let rect = CGRect(
                        x: CGFloat(colIdx) * scale,
                        y: CGFloat(rowIdx) * scale,
                        width: scale,
                        height: scale
                    )
                    ctx.fill(Path(rect), with: .color(color))
                }
            }
        }
        .frame(width: CGFloat(cols) * scale, height: CGFloat(rows) * scale)
    }
}

// MARK: - Animated Yu
// Handles: idle breath cycle, glasses glint every ~30s, summon pose on hour change
struct AnimatedYu: View {
    @State private var frameIdx: Int = 0
    @State private var showGlint: Bool = false
    @State private var isSummoning: Bool = false

    // Passed in from parent so sprite reacts to the clock
    var currentHour: Int

    var scale: CGFloat = 2.5

    var body: some View {
        YuSpriteView(scale: scale, showGlint: showGlint, frame: isSummoning ? 2 : frameIdx)
            .onAppear {
                startIdleCycle()
                startGlintCycle()
            }
            .onChange(of: currentHour) { _ in
                triggerSummon()
            }
    }

    // Idle breath: alternate frame 0↔1 every 0.9s
    private func startIdleCycle() {
        Timer.scheduledTimer(withTimeInterval: 0.9, repeats: true) { _ in
            guard !isSummoning else { return }
            frameIdx = frameIdx == 0 ? 1 : 0
        }
    }

    // Glasses glint: every 28s, flash for 0.12s
    private func startGlintCycle() {
        Timer.scheduledTimer(withTimeInterval: 28.0, repeats: true) { _ in
            guard !isSummoning else { return }
            showGlint = true
            DispatchQueue.main.asyncAfter(deadline: .now() + 0.12) {
                showGlint = false
            }
        }
    }

    // Summon pose: hold frame 2 for 1.8s then return to idle
    private func triggerSummon() {
        isSummoning = true
        DispatchQueue.main.asyncAfter(deadline: .now() + 1.8) {
            isSummoning = false
        }
    }
}
