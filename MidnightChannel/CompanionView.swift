import SwiftUI

struct CompanionView: View {
    @ObservedObject private var relay = MusicRelay.shared

    var body: some View {
        ZStack {
            Color(hex: "#070707").ignoresSafeArea()
            ScrollView {
                VStack(alignment: .leading, spacing: 8) {
                    Text("MIDNIGHT CHANNEL")
                        .font(.system(size: 18, weight: .black))
                        .foregroundColor(Color(hex: "#F5C400"))
                        .tracking(4)
                        .frame(maxWidth: .infinity, alignment: .center)
                        .padding(.bottom, 8)

                    Text("isPlaying: \(relay.isPlaying ? "YES" : "NO")")
                        .font(.system(size: 13, weight: .bold, design: .monospaced))
                        .foregroundColor(relay.isPlaying ? .green : .red)

                    Divider().background(Color.gray)

                    Text("NowPlayingInfo:")
                        .font(.system(size: 12, weight: .bold, design: .monospaced))
                        .foregroundColor(Color(hex: "#F5C400"))

                    ForEach(relay.nowPlayingLines, id: \.self) { line in
                        Text(line)
                            .font(.system(size: 11, design: .monospaced))
                            .foregroundColor(Color(hex: "#F0EFE4"))
                    }

                    if relay.nowPlayingLines.isEmpty {
                        Text("(nil)")
                            .font(.system(size: 11, design: .monospaced))
                            .foregroundColor(.gray)
                    }
                }
                .padding(16)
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
