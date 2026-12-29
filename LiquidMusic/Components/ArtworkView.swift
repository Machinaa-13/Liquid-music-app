import SwiftUI

struct ArtworkView: View {
    let track: Track
    var cornerRadius: CGFloat = 24

    var body: some View {
        GeometryReader { proxy in
            let side = min(proxy.size.width, proxy.size.height)
            ZStack {
                RoundedRectangle(cornerRadius: cornerRadius, style: .continuous)
                    .fill(.ultraThinMaterial)

                LinearGradient(
                    colors: track.colors.map { $0.opacity(0.76) },
                    startPoint: .topLeading,
                    endPoint: .bottomTrailing
                )

                Circle()
                    .fill(.white.opacity(0.13))
                    .frame(width: side * 0.95, height: side * 0.95)
                    .offset(x: side * 0.35, y: -side * 0.35)

                Circle()
                    .stroke(.white.opacity(0.24), lineWidth: 1)
                    .frame(width: side * 0.72, height: side * 0.72)
                    .offset(x: -side * 0.28, y: side * 0.3)

                Image(systemName: track.symbolName)
                    .font(.system(size: max(18, side * 0.25), weight: .semibold))
                    .foregroundStyle(.white.opacity(0.94))
                    .shadow(color: .black.opacity(0.2), radius: 8, y: 4)
            }
            .clipShape(RoundedRectangle(cornerRadius: cornerRadius, style: .continuous))
            .overlay {
                RoundedRectangle(cornerRadius: cornerRadius, style: .continuous)
                    .stroke(
                        LinearGradient(
                            colors: [.white.opacity(0.65), .white.opacity(0.12)],
                            startPoint: .topLeading,
                            endPoint: .bottomTrailing
                        ),
                        lineWidth: 0.8
                    )
            }
        }
        .shadow(color: .black.opacity(0.24), radius: 14, y: 9)
        .accessibilityHidden(true)
    }
}
