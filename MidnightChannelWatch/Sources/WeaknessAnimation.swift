import SwiftUI
import AVFoundation

// MARK: - Weakness Glasses Animation
// The P4 "weakness hit" glasses flash (Yu + 「カッ」), synced to the persona
// scream. The 16 chroma-keyed frames are stretched to span the full scream
// duration so the visual and the audio land together, then it fades out.
struct WeaknessAnimation: View {
    /// Set true to start a playthrough; the view flips it back to false when done.
    @Binding var isPlaying: Bool

    private let frameCount = 16
    // The persona_scream.mp3 is ~1.128s — drive the frame cadence off it so the
    // animation and the scream finish together.
    private let screamDuration: Double = 1.128
    private let fadeDuration: Double = 0.3

    @State private var startTime: Date? = nil
    @State private var audio = ScreamPlayer()

    var body: some View {
        TimelineView(.animation(paused: !isPlaying)) { timeline in
            let frame = currentFrame(now: timeline.date)
            ZStack {
                if isPlaying {
                    Color.black.ignoresSafeArea()
                    Image("glasses_\(String(format: "%02d", frame.index))")
                        .resizable()
                        .scaledToFit()
                        .padding(.horizontal, 8)
                        // The visible glasses sit in the lower part of the frame;
                        // nudge up so they land in the true vertical center.
                        .offset(y: -18)
                        .opacity(frame.opacity)
                }
            }
            .ignoresSafeArea()
        }
        .onChange(of: isPlaying) { _, playing in
            if playing {
                startTime = nil
                audio.play()
            }
        }
    }

    private struct FrameState { let index: Int; let opacity: Double }

    private func currentFrame(now: Date) -> FrameState {
        guard isPlaying else { return FrameState(index: 0, opacity: 0) }

        // Anchor the start on the first tick after a trigger.
        if startTime == nil {
            DispatchQueue.main.async { self.startTime = now }
            return FrameState(index: 0, opacity: 1)
        }
        let elapsed = now.timeIntervalSince(startTime ?? now)

        if elapsed < screamDuration {
            // Spread the 16 frames across the whole scream.
            let progress = elapsed / screamDuration
            let idx = min(frameCount - 1, Int(progress * Double(frameCount)))
            return FrameState(index: idx, opacity: 1)
        } else {
            // Scream done — fade the last frame out, then end the playthrough.
            let fadeT = (elapsed - screamDuration) / fadeDuration
            if fadeT >= 1 {
                DispatchQueue.main.async {
                    self.isPlaying = false
                    self.startTime = nil
                }
                return FrameState(index: frameCount - 1, opacity: 0)
            }
            return FrameState(index: frameCount - 1, opacity: 1 - fadeT)
        }
    }
}

// MARK: - Scream audio
// Holds one preloaded AVAudioPlayer so the scream fires instantly on trigger.
private final class ScreamPlayer {
    private var player: AVAudioPlayer?

    init() {
        guard let url = Bundle.main.url(forResource: "persona_scream", withExtension: "mp3") else { return }
        do {
            try AVAudioSession.sharedInstance().setCategory(.playback, mode: .default)
            player = try AVAudioPlayer(contentsOf: url)
            player?.prepareToPlay()
        } catch {
            print("[ScreamPlayer] load failed: \(error)")
        }
    }

    func play() {
        try? AVAudioSession.sharedInstance().setActive(true)
        player?.currentTime = 0
        player?.play()
    }
}
