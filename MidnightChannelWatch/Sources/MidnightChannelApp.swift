import SwiftUI

@main
struct MidnightChannelWatchApp: App {
    @StateObject private var workoutManager = WorkoutManager()
    // Hold the singleton here so SwiftUI owns its lifecycle and all views share it
    @StateObject private var playbackReceiver = PlaybackReceiver.shared

    var body: some Scene {
        WindowGroup {
            WatchFaceView()
                .environmentObject(workoutManager)
                .environmentObject(playbackReceiver)
                .onAppear {
                    workoutManager.requestAuthorizationAndStart()
                }
        }
    }
}
