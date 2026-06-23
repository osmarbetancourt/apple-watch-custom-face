import SwiftUI

// Slowly spins a P4G arcana card in 3D (front → back → front, looping).
// Uses two half-rotation animations with an explicit image swap at the midpoint
// so the correct face shows on each side.
struct ArcanaCard: View {
    let arcanaName: String
    let dimmed: Bool

    @State private var degrees: Double = 0
    @State private var showFront: Bool = true

    private let cardW: CGFloat = 44
    private let cardH: CGFloat = 62
    private let halfDuration: Double = 5.0

    var body: some View {
        Image(showFront ? arcanaName : "arcana_back_card")
            .resizable()
            .scaledToFill()
            .frame(width: cardW, height: cardH)
            .clipped()
            .opacity(dimmed ? 0.4 : 1.0)
            .rotation3DEffect(.degrees(degrees), axis: (x: 0, y: 1, z: 0))
            .padding(.leading, 12)
            .onAppear { spinHalf() }
    }

    private func spinHalf() {
        // Animate to 90° (edge-on)
        withAnimation(.linear(duration: halfDuration)) {
            degrees = 90
        }
        DispatchQueue.main.asyncAfter(deadline: .now() + halfDuration) {
            // At edge-on: swap image and jump to -90° (same visual edge, other side)
            showFront.toggle()
            degrees = -90
            // Animate to 0° (fully facing)
            withAnimation(.linear(duration: halfDuration)) {
                degrees = 0
            }
            // Schedule next half-flip
            DispatchQueue.main.asyncAfter(deadline: .now() + halfDuration) {
                spinHalf()
            }
        }
    }
}
