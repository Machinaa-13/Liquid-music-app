import SwiftUI

struct MiniPlayerView: View {
    @ObservedObject var player: PlayerStore
    let onExpand: () -> Void

    var body: some View {
        HStack(spacing: 12) {
            Button(action: onExpand) {
                HStack(spacing: 12) {
                    ArtworkView(track: player.currentTrack, cornerRadius: 12)
                        .frame(width: 44, height: 44)

                    VStack(alignment: .leading, spacing: 2) {
                        Text(player.currentTrack.title)
                            .font(.subheadline.weight(.semibold))
                            .lineLimit(1)
                        Text(player.currentTrack.artist)
                            .font(.caption)
                            .foregroundStyle(.secondary)
                            .lineLimit(1)
                    }

                    Spacer(minLength: 8)
                }
                .frame(maxWidth: .infinity)
                .contentShape(Rectangle())
            }
            .buttonStyle(.plain)
            .accessibilityLabel("Open player for \(player.currentTrack.title)")

            Button {
                player.togglePlayback()
            } label: {
                Image(systemName: player.isPlaying ? "pause.fill" : "play.fill")
                    .font(.system(size: 18, weight: .semibold))
                    .foregroundStyle(Color.accentColor)
                    .frame(width: 40, height: 40)
                    .background(.ultraThinMaterial, in: Circle())
                    .background(Color.accentColor.opacity(0.18), in: Circle())
                    .overlay {
                        Circle()
                            .stroke(.white.opacity(0.28), lineWidth: 0.7)
                    }
            }
            .buttonStyle(.plain)
            .accessibilityLabel(player.isPlaying ? "Pause" : "Play")
        }
        .padding(10)
        .glassCard(cornerRadius: 22, tint: player.currentTrack.colors[0])
    }
}
