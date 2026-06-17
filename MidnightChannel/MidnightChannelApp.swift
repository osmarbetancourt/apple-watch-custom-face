import SwiftUI

@main
struct MidnightChannelApp: App {
    // Keep alive for the lifetime of the app process
    private let musicRelay = MusicRelay.shared

    var body: some Scene {
        WindowGroup {
            CompanionView()
                .environmentObject(musicRelay)
        }
    }
}
