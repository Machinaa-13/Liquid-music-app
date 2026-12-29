import SwiftUI

struct SearchView: View {
    @ObservedObject var player: PlayerStore
    @State private var query = ""

    private var results: [Track] {
        PlayerLogic.filteredTracks(SampleData.tracks, query: query)
    }

    var body: some View {
        ScrollView(showsIndicators: false) {
            VStack(alignment: .leading, spacing: 20) {
                Text("Search")
                    .font(.largeTitle.bold())
                    .tracking(-0.6)
                    .padding(.top, 12)

                HStack(spacing: 10) {
                    Image(systemName: "magnifyingglass")
                        .foregroundStyle(.secondary)

                    TextField("Songs, artists, or albums", text: $query)
                        .textInputAutocapitalization(.never)
                        .autocorrectionDisabled()
                        .submitLabel(.search)

                    if !query.isEmpty {
                        Button {
                            query = ""
                        } label: {
                            Image(systemName: "xmark.circle.fill")
                                .foregroundStyle(.secondary)
                        }
                        .buttonStyle(.plain)
                        .accessibilityLabel("Clear search")
                    }
                }
                .padding(14)
                .background(Color.liquidCard, in: RoundedRectangle(cornerRadius: 16, style: .continuous))

                if results.isEmpty {
                    ContentUnavailableView(
                        "No Results",
                        systemImage: "magnifyingglass",
                        description: Text("Try another song, artist, or album.")
                    )
                    .frame(maxWidth: .infinity)
                    .padding(.top, 40)
                } else {
                    SectionHeaderView(
                        title: query.isEmpty ? "All songs" : "Results",
                        detail: "\(results.count) songs"
                    )

                    VStack(spacing: 10) {
                        ForEach(results) { track in
                            TrackRowView(
                                track: track,
                                isCurrent: player.currentTrack.id == track.id,
                                isPlaying: player.isPlaying,
                                isLiked: player.isLiked(track),
                                onSelect: { player.select(track) },
                                onLike: { player.toggleLike(track) }
                            )
                        }
                    }
                }
            }
            .padding(.horizontal, 20)
            .padding(.bottom, 200)
        }
        .background(Color.liquidBackground.ignoresSafeArea())
    }
}
