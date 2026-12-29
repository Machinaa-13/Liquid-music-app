import SwiftUI

struct LibraryView: View {
    @ObservedObject var player: PlayerStore

    private var likedTracks: [Track] {
        SampleData.tracks.filter { player.likedTrackIDs.contains($0.id) }
    }

    var body: some View {
        ScrollView(showsIndicators: false) {
            VStack(alignment: .leading, spacing: 20) {
                VStack(alignment: .leading, spacing: 4) {
                    Text("Your collection")
                        .font(.subheadline)
                        .foregroundStyle(.secondary)
                    Text("Library")
                        .font(.largeTitle.bold())
                        .tracking(-0.6)
                }
                .padding(.top, 12)

                HStack(spacing: 16) {
                    Label("\(player.likedTrackIDs.count) liked songs", systemImage: "heart.fill")
                    Spacer()
                    Label("\(SampleData.tracks.count) tracks", systemImage: "music.note")
                }
                .font(.subheadline.weight(.semibold))
                .foregroundStyle(Color.accentColor)
                .padding(18)
                .background(Color.liquidCard, in: RoundedRectangle(cornerRadius: 20, style: .continuous))

                SectionHeaderView(title: "Playlists")

                ForEach(SampleData.playlists) { playlist in
                    PlaylistCardView(playlist: playlist) {
                        guard let track = SampleData.firstTrack(for: playlist) else { return }
                        player.select(track)
                    }
                }

                SectionHeaderView(title: "Liked songs", detail: "\(likedTracks.count) songs")

                VStack(spacing: 10) {
                    ForEach(likedTracks) { track in
                        TrackRowView(
                            track: track,
                            isCurrent: player.currentTrack.id == track.id,
                            isPlaying: player.isPlaying,
                            isLiked: true,
                            onSelect: { player.select(track) },
                            onLike: { player.toggleLike(track) }
                        )
                    }
                }
            }
            .padding(.horizontal, 20)
            .padding(.bottom, 200)
        }
        .background(Color.liquidBackground.ignoresSafeArea())
    }
}
