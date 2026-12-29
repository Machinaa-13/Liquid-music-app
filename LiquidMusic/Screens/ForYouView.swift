import SwiftUI

struct ForYouView: View {
    @ObservedObject var player: PlayerStore

    var body: some View {
        ScrollView(showsIndicators: false) {
            VStack(alignment: .leading, spacing: 20) {
                header

                FeaturedTrackCard(track: SampleData.featuredTrack) {
                    player.select(SampleData.featuredTrack)
                }

                SectionHeaderView(title: "Recently played")

                VStack(spacing: 2) {
                    ForEach(Array(SampleData.tracks.prefix(3))) { track in
                        TrackRowView(
                            track: track,
                            isCurrent: player.currentTrack.id == track.id,
                            isPlaying: player.isPlaying,
                            onSelect: { player.select(track) }
                        )
                    }
                }
            }
            .padding(.horizontal, 20)
            .padding(.top, 12)
            .padding(.bottom, 170)
        }
    }

    private var header: some View {
        HStack(alignment: .top) {
            VStack(alignment: .leading, spacing: 4) {
                Text("Discover what's new")
                    .font(.subheadline)
                    .foregroundStyle(.secondary)
                Text("For You")
                    .font(.largeTitle.bold())
                    .tracking(-0.6)
            }

            Spacer()

            Text("M")
                .font(.headline.weight(.semibold))
                .foregroundStyle(Color.accentColor)
                .frame(width: 44, height: 44)
                .background(.ultraThinMaterial, in: Circle())
                .background(Color.accentColor.opacity(0.12), in: Circle())
                .overlay {
                    Circle()
                        .stroke(.white.opacity(0.28), lineWidth: 0.7)
                }
                .accessibilityLabel("Profile")
        }
    }
}

private struct FeaturedTrackCard: View {
    let track: Track
    let action: () -> Void

    var body: some View {
        Button(action: action) {
            HStack(spacing: 18) {
                ArtworkView(track: track, cornerRadius: 22)
                    .frame(width: 132, height: 132)

                VStack(alignment: .leading, spacing: 7) {
                    Text("FEATURED ALBUM")
                        .font(.caption.weight(.semibold))
                        .tracking(1.2)
                        .foregroundStyle(.white.opacity(0.62))

                    Text(track.album)
                        .font(.title2.bold())
                        .foregroundStyle(.white)
                        .lineLimit(2)

                    Text(track.artist)
                        .font(.subheadline)
                        .foregroundStyle(.white.opacity(0.75))
                        .lineLimit(1)

                    Label("Play album", systemImage: "play.fill")
                        .font(.caption.weight(.semibold))
                        .padding(.horizontal, 12)
                        .padding(.vertical, 7)
                        .background(.white.opacity(0.12), in: Capsule())
                        .foregroundStyle(.white)
                        .padding(.top, 4)
                }

                Spacer(minLength: 0)
            }
            .padding(18)
            .frame(maxWidth: .infinity)
            .background {
                LinearGradient(
                    colors: [track.colors[0].opacity(0.34), track.colors[1].opacity(0.18)],
                    startPoint: .topLeading,
                    endPoint: .bottomTrailing
                )
            }
            .clipShape(RoundedRectangle(cornerRadius: 26, style: .continuous))
            .glassCard(cornerRadius: 26, tint: track.colors[0])
        }
        .buttonStyle(.plain)
        .accessibilityLabel("Play \(track.album) by \(track.artist)")
    }
}
