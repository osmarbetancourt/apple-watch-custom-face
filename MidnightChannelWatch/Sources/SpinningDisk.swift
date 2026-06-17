import SwiftUI
import MediaPlayer
import WatchConnectivity

final class PlaybackReceiver: NSObject, ObservableObject, WCSessionDelegate {

    static let shared = PlaybackReceiver()

    @Published var isPlaying: Bool = false
    @Published var trackTitle: String = ""
    @Published var trackArtist: String = ""
    @Published var albumArt: UIImage? = nil

    override init() {
        super.init()
        if WCSession.isSupported() {
            WCSession.default.delegate = self
            WCSession.default.activate()
        }
    }

    func session(_ session: WCSession, activationDidCompleteWith state: WCSessionActivationState, error: Error?) {}

    func session(_ session: WCSession, didReceiveMessage message: [String: Any]) {
        handlePayload(message)
    }

    func session(_ session: WCSession, didReceiveUserInfo userInfo: [String: Any]) {
        handlePayload(userInfo)
    }

    private func handlePayload(_ payload: [String: Any]) {
        let playing = payload["isPlaying"] as? Bool ?? false
        let title   = payload["title"]     as? String ?? ""
        let artist  = payload["artist"]    as? String ?? ""
        var art: UIImage? = nil
        if let data = payload["albumArt"] as? Data {
            art = UIImage(data: data)
        }
        DispatchQueue.main.async {
            self.isPlaying   = playing
            self.trackTitle  = title
            self.trackArtist = artist
            // Only update art if we actually received new art data;
            // keep the last known art when the payload has no art key.
            if payload["albumArt"] != nil {
                self.albumArt = art
            }
        }
    }
}

struct SpinningDisk: View {
    let size: CGFloat
    let dimmed: Bool

    @EnvironmentObject private var receiver: PlaybackReceiver

    // Continuous rotation tracked as elapsed seconds × (360/4.6 deg/s)
    @State private var isAnimating: Bool = false
    @State private var angle: Double = 0

    private let degsPerSec: Double = 360.0 / 4.6

    var body: some View {
        VStack(spacing: 3) {
            ZStack {
                diskImage
                    .rotationEffect(.degrees(angle))

                // Center spindle hole
                Circle()
                    .fill(Color.black)
                    .frame(width: size * 0.18, height: size * 0.18)
            }
            .frame(width: size, height: size)

            // Track title — Persona font, black bg pill, cream text
            if !receiver.trackTitle.isEmpty {
                Text(receiver.trackTitle)
                    .font(P4Font.label(9))
                    .foregroundColor(P4Color.cream)
                    .lineLimit(1)
                    .truncationMode(.tail)
                    .padding(.horizontal, 4)
                    .padding(.vertical, 2)
                    .frame(width: size * 1.8)
                    .background(
                        RoundedRectangle(cornerRadius: 3)
                            .fill(Color.black.opacity(0.85))
                    )
            }
        }
        .opacity(dimmed ? 0.4 : 1.0)
        .onChange(of: receiver.isPlaying) { _, playing in
            setSpinning(playing)
        }
        .onAppear {
            setSpinning(receiver.isPlaying)
        }
    }

    @ViewBuilder
    private var diskImage: some View {
        if let art = receiver.albumArt {
            Image(uiImage: art)
                .resizable()
                .scaledToFill()
                .frame(width: size, height: size)
                .clipShape(Circle())
        } else {
            Image("cropped_disk")
                .resizable()
                .scaledToFill()
                .frame(width: size, height: size)
                .clipShape(Circle())
        }
    }

    private func setSpinning(_ playing: Bool) {
        if playing {
            angle = 0
            withAnimation(.linear(duration: 8.0).repeatForever(autoreverses: false)) {
                angle = 360
            }
        } else {
            angle = 0
        }
    }
}
