import Foundation
import AVFoundation
import MediaPlayer
import WatchConnectivity

private func slog(_ msg: String) { print("[MusicRelay] \(msg)") }

final class MusicRelay: NSObject, ObservableObject, WCSessionDelegate {

    static let shared = MusicRelay()

    @Published var isPlaying: Bool = false
    @Published var nowPlayingLines: [String] = []

    private let player = MPMusicPlayerController.systemMusicPlayer
    private var lastIsPlaying: Bool? = nil
    private var pollTimer: Timer?

    override init() {
        super.init()
        activateAudioSession()
        setupWCSession()
        setupAppleMusicObserver()
        setupAudioFallback()
    }

    private func activateAudioSession() {
        let session = AVAudioSession.sharedInstance()
        try? session.setCategory(.playback, mode: .default, options: [.mixWithOthers, .allowAirPlay])
        try? session.setActive(true)
    }

    // MARK: - WatchConnectivity

    private func setupWCSession() {
        guard WCSession.isSupported() else { return }
        WCSession.default.delegate = self
        WCSession.default.activate()
    }

    func session(_ session: WCSession, activationDidCompleteWith activationState: WCSessionActivationState, error: Error?) {
        slog("WCSession activated: state=\(activationState.rawValue) reachable=\(WCSession.default.isReachable)")
        lastIsPlaying = nil
        checkAndSend()
    }

    func sessionDidBecomeInactive(_ session: WCSession) {}
    func sessionDidDeactivate(_ session: WCSession) { WCSession.default.activate() }

    func sessionReachabilityDidChange(_ session: WCSession) {
        guard session.isReachable else { return }
        checkAndSend()
    }

    // MARK: - Apple Music (primary, precise play/pause)

    private func setupAppleMusicObserver() {
        player.beginGeneratingPlaybackNotifications()
        NotificationCenter.default.addObserver(
            self,
            selector: #selector(appleMusicStateChanged),
            name: .MPMusicPlayerControllerPlaybackStateDidChange,
            object: player
        )
        NotificationCenter.default.addObserver(
            self,
            selector: #selector(appleMusicStateChanged),
            name: .MPMusicPlayerControllerNowPlayingItemDidChange,
            object: player
        )
    }

    @objc private func appleMusicStateChanged() {
        checkAndSend()
    }

    // MARK: - AVAudioSession fallback (YouTube Music / Spotify / other)
    // Only used when Apple Music is not the active player.

    private func setupAudioFallback() {
        NotificationCenter.default.addObserver(
            self,
            selector: #selector(audioHintChanged),
            name: AVAudioSession.silenceSecondaryAudioHintNotification,
            object: AVAudioSession.sharedInstance()
        )
        NotificationCenter.default.addObserver(self, selector: #selector(appDidEnterBackground),
            name: UIApplication.didEnterBackgroundNotification, object: nil)
        NotificationCenter.default.addObserver(self, selector: #selector(appDidEnterForeground),
            name: UIApplication.willEnterForegroundNotification, object: nil)
        checkAndSend()
        startPollTimer()
    }

    private func startPollTimer() {
        pollTimer?.invalidate()
        pollTimer = Timer.scheduledTimer(withTimeInterval: 2.0, repeats: true) { [weak self] _ in
            self?.checkAndSend()
        }
    }

    @objc private func appDidEnterBackground() {
        pollTimer?.invalidate()
        pollTimer = nil
        checkAndSend()
    }

    @objc private func appDidEnterForeground() {
        startPollTimer()
        checkAndSend()
    }

    @objc private func audioHintChanged() { checkAndSend() }

    // MARK: - State check

    private func checkAndSend() {
        let appleMusicPlaying = player.playbackState == .playing
        let anyAudioPlaying = AVAudioSession.sharedInstance().secondaryAudioShouldBeSilencedHint
        let playing = appleMusicPlaying || anyAudioPlaying

        var lines: [String] = []
        if let item = player.nowPlayingItem {
            let title  = item.title  ?? "Unknown"
            let artist = item.artist ?? "Unknown"
            let album  = item.albumTitle ?? "Unknown"
            lines = ["title: \(title)", "artist: \(artist)", "album: \(album)"]
            slog("Apple Music: \(title) — \(artist)")
        } else {
            lines = ["(no Apple Music track)"]
        }
        lines.append("appleMusicPlaying: \(appleMusicPlaying)")
        lines.append("anyAudioPlaying: \(anyAudioPlaying)")

        slog("isPlaying=\(playing) appleMusic=\(appleMusicPlaying) anyAudio=\(anyAudioPlaying)")

        let title = player.nowPlayingItem?.title ?? ""
        let artist = player.nowPlayingItem?.artist ?? ""
        var artData: Data? = nil
        if let artwork = player.nowPlayingItem?.artwork,
           let img = artwork.image(at: CGSize(width: 80, height: 80)) {
            artData = img.jpegData(compressionQuality: 0.6)
        }

        DispatchQueue.main.async { self.isPlaying = playing }

        sendToWatch(isPlaying: playing, title: title, artist: artist, artData: artData)
        lastIsPlaying = playing
    }

    // MARK: - Send to Watch

    private func sendToWatch(isPlaying: Bool, title: String, artist: String, artData: Data? = nil) {
        var payload: [String: Any] = ["isPlaying": isPlaying, "title": title, "artist": artist]
        if let data = artData { payload["albumArt"] = data }
        slog("→ Watch: isPlaying=\(isPlaying) title=\(title) art=\(artData != nil) reachable=\(WCSession.default.isReachable)")
        // Always queue via transferUserInfo so delivery works in background.
        // Also try sendMessage when reachable for instant foreground updates.
        WCSession.default.transferUserInfo(payload)
        if WCSession.default.isReachable {
            WCSession.default.sendMessage(payload, replyHandler: nil, errorHandler: nil)
        }
    }
}
