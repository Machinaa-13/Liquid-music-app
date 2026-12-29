import SwiftUI

struct ForYouView: View {
    @ObservedObject var player: PlayerStore

    private let columns = [
        GridItem(.flexible(), spacing: 12),
        GridItem(.flexible(), spacing: 12)
    ]

    var body: some View {
        ScrollView(showsIndicators: false) {
            VStack(alignment: .leading, spacing: 24) {
                header

                FeaturedTrackCard(track: SampleData.featuredTrack) {
                    player.select(SampleData.featuredTrack)
                }

                SectionHeaderView(title: "Quick picks", detail: "Made for you")

                LazyVGrid(columns: columns, spacing: 12) {
                    ForEach(Array(SampleData.tracks.prefix(4))) { track in
                        QuickPickCard(
                            track: track,
                            isPlaying: player.currentTrack.id == track.id && player.isPlaying
                        ) {
                            player.select(track)
                        }
                    }
                }

                SectionHeaderView(title: "Recently played")

                VStack(spacing: 10) {
                    ForEach(Array(SampleData.tracks.prefix(4))) { track in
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
            .padding(.horizontal, 20)
            .padding(.top, 12)
            .padding(.bottom, 200)
        }
        .background(Color.liquidBackground.ignoresSafeArea())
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
                .background(Color.accentColor.opacity(0.12), in: Circle())
                .overlay {
                    Circle()
                        .stroke(.white.opacity(0.8), lineWidth: 1)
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
            ZStack(alignment: .bottomLeading) {
                LinearGradient(
                    colors: [
                        Color.black,
                        track.colors[0].opacity(0.72),
                        track.colors[1].opacity(0.5)
                    ],
                    startPoint: .topLeading,
                    endPoint: .bottomTrailing
                )

                VStack {
                    HStack {
                        Spacer()
                        ArtworkView(track: track, cornerRadius: 28)
                            .frame(width: 180, height: 180)
                    }
                    .padding(.top, 26)
                    .padding(.trailing, 18)
                    Spacer()
                }

                VStack(alignment: .leading, spacing: 10) {
                    Text("FEATURED ALBUM")
                        .font(.caption.weight(.semibold))
                        .tracking(1.4)
                        .foregroundStyle(.white.opacity(0.62))

                    Text(track.album)
                        .font(.system(size: 36, weight: .bold, design: .rounded))
                        .foregroundStyle(.white)

                    Text(track.artist)
                        .font(.headline)
                        .foregroundStyle(.white.opacity(0.75))

                    Text("Late-night electronic soul for slow evenings.")
                        .font(.subheadline)
                        .foregroundStyle(.white.opacity(0.65))
                        .fixedSize(horizontal: false, vertical: true)

                    Label("Play album", systemImage: "play.fill")
                        .font(.subheadline.weight(.semibold))
                        .padding(.horizontal, 18)
                        .padding(.vertical, 11)
                        .background(.white, in: Capsule())
                        .foregroundStyle(.black)
                        .padding(.top, 4)
                }
                .padding(24)
            }
            .frame(height: 440)
            .clipShape(RoundedRectangle(cornerRadius: 32, style: .continuous))
            .overlay {
                RoundedRectangle(cornerRadius: 32, style: .continuous)
                    .stroke(.white.opacity(0.16), lineWidth: 0.8)
            }
        }
        .buttonStyle(.plain)
        .shadow(color: track.colors[0].opacity(0.24), radius: 22, y: 12)
        .accessibilityLabel("Play \(track.album) by \(track.artist)")
    }
}

private struct QuickPickCard: View {
    let track: Track
    let isPlaying: Bool
    let action: () -> Void

    var body: some View {
        Button(action: action) {
            VStack(alignment: .leading, spacing: 10) {
                ArtworkView(track: track, cornerRadius: 18)
                    .frame(height: 116)

                Text(track.title)
                    .font(.subheadline.weight(.semibold))
                    .lineLimit(1)
                Text(track.artist)
                    .font(.caption)
                    .foregroundStyle(.secondary)
                    .lineLimit(1)

                Label(isPlaying ? "Playing" : "Play", systemImage: isPlaying ? "waveform" : "play.fill")
                    .font(.caption.weight(.semibold))
                    .foregroundStyle(Color.accentColor)
            }
            .padding(12)
            .background(Color.liquidCard, in: RoundedRectangle(cornerRadius: 22, style: .continuous))
        }
        .buttonStyle(.plain)
        .accessibilityLabel("Play \(track.title) by \(track.artist)")
    }
}
