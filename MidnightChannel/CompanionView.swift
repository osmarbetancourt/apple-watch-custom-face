import SwiftUI

struct CompanionView: View {
    var body: some View {
        ZStack {
            Color(hex: "#070707").ignoresSafeArea()
            VStack(spacing: 20) {
                Text("MIDNIGHT CHANNEL")
                    .font(.system(size: 22, weight: .black, design: .default))
                    .foregroundColor(Color(hex: "#F5C400"))
                    .tracking(6)
                Text("Open the app on your Apple Watch")
                    .font(.system(size: 14, weight: .medium))
                    .foregroundColor(Color(hex: "#F0EFE4").opacity(0.6))
            }
        }
    }
}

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
