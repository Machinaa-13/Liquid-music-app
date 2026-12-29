import SwiftUI

struct ContentView: View {
    @ObservedObject var player: PlayerStore
    @State private var isPresentingPlayer = false

    var body: some View {
        ZStack(alignment: .bottom) {
            currentScreen

            VStack(spacing: 0) {
                MiniPlayerView(player: player) {
                    isPresentingPlayer = true
                }
                FloatingTabBar(selection: $player.selectedTab)
            }
            .glassCard(cornerRadius: 28, tint: player.currentTrack.colors[0])
            .padding(.horizontal, 12)
            .padding(.bottom, 8)
        }
        .background { GlassBackgroundView(track: player.currentTrack) }
        .preferredColorScheme(.dark)
        .fullScreenCover(isPresented: $isPresentingPlayer) {
            NowPlayingView(player: player)
        }
    }

    @ViewBuilder
    private var currentScreen: some View {
        switch player.selectedTab {
        case .forYou:
            ForYouView(player: player)
        case .browse:
            BrowseView(player: player)
        case .library:
            LibraryView(player: player)
        case .search:
            SearchView(player: player)
        }
    }
}
