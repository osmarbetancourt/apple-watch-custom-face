import SwiftUI

@main
struct MidnightChannelWatchApp: App {
    @StateObject private var workoutManager = WorkoutManager()

    var body: some Scene {
        WindowGroup {
            WatchFaceView()
                .environmentObject(workoutManager)
                .onAppear {
                    workoutManager.requestAuthorizationAndStart()
                }
        }
    }
}
