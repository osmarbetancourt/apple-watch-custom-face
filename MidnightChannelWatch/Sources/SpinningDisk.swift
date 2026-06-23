import SwiftUI

// SpinningDisk disabled — MPMusicPlayerController unavailable on watchOS.
// Kept as stub so references compile. WCSession-based rewrite pending.
final class PlaybackReceiver: NSObject, ObservableObject {
    static let shared = PlaybackReceiver()
    @Published var isPlaying: Bool = false
    @Published var trackTitle: String = ""
    @Published var trackArtist: String = ""
    @Published var albumArt: UIImage? = nil
}

struct SpinningDisk: View {
    let size: CGFloat
    let dimmed: Bool
    @EnvironmentObject private var receiver: PlaybackReceiver

    var body: some View { EmptyView() }
}
