import SwiftUI

struct PlaylistCardView: View {
    let playlist: Playlist
    let action: () -> Void

    var body: some View {
        Button(action: action) {
            ZStack(alignment: .bottomLeading) {
                LinearGradient(
                    colors: playlist.colors.map { $0.opacity(0.46) },
                    startPoint: .topLeading,
                    endPoint: .bottomTrailing
                )

                Image(systemName: playlist.symbolName)
                    .font(.system(size: 110, weight: .light))
                    .foregroundStyle(.white.opacity(0.18))
                    .offset(x: 105, y: -65)

                VStack(alignment: .leading, spacing: 7) {
                    Text(playlist.title)
                        .font(.title2.bold())
                        .foregroundStyle(.white)
                    Text(playlist.subtitle)
                        .font(.subheadline)
                        .foregroundStyle(.white.opacity(0.75))
                    Label("Play playlist", systemImage: "play.fill")
                        .font(.caption.weight(.semibold))
                        .padding(.horizontal, 12)
                        .padding(.vertical, 7)
                        .background(.ultraThinMaterial, in: Capsule())
                        .background(.white.opacity(0.12), in: Capsule())
                        .foregroundStyle(.white)
                        .padding(.top, 5)
                }
                .padding(22)
            }
            .frame(height: 180)
            .clipShape(RoundedRectangle(cornerRadius: 28, style: .continuous))
            .glassCard(cornerRadius: 28, tint: playlist.colors[0])
        }
        .buttonStyle(.plain)
        .accessibilityLabel("Play \(playlist.title)")
    }
}
