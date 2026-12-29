import SwiftUI

@main
struct LiquidMusicApp: App {
    @StateObject private var player = PlayerStore()

    var body: some Scene {
        WindowGroup {
            ContentView(player: player)
                .tint(Color.accentColor)
        }
    }
}
