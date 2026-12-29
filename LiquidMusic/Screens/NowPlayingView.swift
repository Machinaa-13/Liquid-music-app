import SwiftUI

struct NowPlayingView: View {
    @ObservedObject var player: PlayerStore
    @Environment(\.dismiss) private var dismiss

    var body: some View {
        GeometryReader { geometry in
            let artworkSide = min(geometry.size.width - 48, geometry.size.height * 0.42)

            VStack(spacing: 20) {
                HStack {
                    Button {
                        dismiss()
                    } label: {
                        Image(systemName: "chevron.down")
                            .font(.headline)
                            .frame(width: 32, height: 32)
                    }
                    .buttonStyle(.plain)
                    .accessibilityLabel("Close player")

                    Spacer()
                    Text("Now Playing")
                        .font(.headline)
                    Spacer()
                    Image(systemName: "music.note")
                        .frame(width: 32, height: 32)
                        .opacity(0)
                }

                ArtworkView(track: player.currentTrack, cornerRadius: 32)
                    .frame(width: artworkSide, height: artworkSide)

                VStack(spacing: 6) {
                    Text(player.currentTrack.title)
                        .font(.title2.bold())
                        .lineLimit(1)
                    Text(player.currentTrack.artist)
                        .font(.subheadline)
                        .foregroundStyle(.secondary)
                }

                VStack(spacing: 6) {
                    Slider(
                        value: Binding(
                            get: { player.progress },
                            set: { player.seek(to: $0) }
                        ),
                        in: 0...player.currentTrack.duration
                    )
                    .tint(Color.accentColor)

                    HStack {
                        Text(PlayerLogic.formattedTime(player.progress))
                        Spacer()
                        Text(PlayerLogic.formattedTime(player.currentTrack.duration))
                    }
                    .font(.caption.monospacedDigit())
                    .foregroundStyle(.secondary)
                }
                .padding(16)
                .glassCard(cornerRadius: 20, tint: player.currentTrack.colors[0])

                HStack(spacing: 20) {
                    Button {
                        player.toggleRepeat()
                    } label: {
                        Image(systemName: player.repeats ? "repeat.circle.fill" : "repeat")
                            .font(.title3)
                            .foregroundStyle(player.repeats ? Color.accentColor : Color.primary)
                            .frame(width: 30, height: 30)
                    }
                    .buttonStyle(.plain)
                    .accessibilityLabel(player.repeats ? "Disable repeat" : "Enable repeat")

                    Button {
                        player.previous()
                    } label: {
                        Image(systemName: "backward.fill")
                            .font(.title2)
                            .frame(width: 30, height: 30)
                    }
                    .buttonStyle(.plain)
                    .accessibilityLabel("Previous track")

                    Button {
                        player.togglePlayback()
                    } label: {
                        Image(systemName: player.isPlaying ? "pause.fill" : "play.fill")
                            .font(.title2)
                            .foregroundStyle(.white)
                            .frame(width: 58, height: 58)
                            .background(.ultraThinMaterial, in: Circle())
                            .background(Color.accentColor.opacity(0.38), in: Circle())
                            .overlay {
                                Circle()
                                    .stroke(.white.opacity(0.38), lineWidth: 0.8)
                            }
                    }
                    .buttonStyle(.plain)
                    .accessibilityLabel(player.isPlaying ? "Pause" : "Play")

                    Button {
                        player.next()
                    } label: {
                        Image(systemName: "forward.fill")
                            .font(.title2)
                            .frame(width: 30, height: 30)
                    }
                    .buttonStyle(.plain)
                    .accessibilityLabel("Next track")

                    Button {
                        player.toggleLike(player.currentTrack)
                    } label: {
                        Image(systemName: player.isLiked(player.currentTrack) ? "heart.fill" : "heart")
                            .font(.title3)
                            .foregroundStyle(player.isLiked(player.currentTrack) ? Color.pink : Color.primary)
                            .frame(width: 30, height: 30)
                    }
                    .buttonStyle(.plain)
                    .accessibilityLabel("Like current track")
                }
                .padding(.horizontal, 16)
                .padding(.vertical, 12)
                .glassCard(cornerRadius: 28, tint: player.currentTrack.colors[0])

                Spacer(minLength: 0)
            }
            .padding(24)
            .frame(maxWidth: .infinity, maxHeight: .infinity)
            .background { GlassBackgroundView(track: player.currentTrack) }
        }
        .preferredColorScheme(.dark)
    }
}
