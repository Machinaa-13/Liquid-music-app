import SwiftUI

struct BrowseView: View {
    @ObservedObject var player: PlayerStore

    var body: some View {
        ScrollView(showsIndicators: false) {
            VStack(alignment: .leading, spacing: 20) {
                VStack(alignment: .leading, spacing: 4) {
                    Text("Find your next favorite")
                        .font(.subheadline)
                        .foregroundStyle(.secondary)
                    Text("Browse")
                        .font(.largeTitle.bold())
                        .tracking(-0.6)
                }
                .padding(.top, 12)

                SectionHeaderView(
                    title: "Made for every moment",
                    detail: "\(SampleData.playlists.count) playlists"
                )

                ForEach(SampleData.playlists) { playlist in
                    PlaylistCardView(playlist: playlist) {
                        guard let track = SampleData.firstTrack(for: playlist) else { return }
                        player.select(track)
                    }
                }
            }
            .padding(.horizontal, 20)
            .padding(.bottom, 200)
        }
        .background(Color.liquidBackground.ignoresSafeArea())
    }
}
