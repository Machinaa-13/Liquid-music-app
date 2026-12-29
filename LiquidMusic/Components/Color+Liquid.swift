import SwiftUI
import UIKit

extension Color {
    static let liquidBackground = Color(red: 0.025, green: 0.02, blue: 0.06)
    static let liquidCard = Color.white.opacity(0.10)
}

struct GlassBackgroundView: View {
    let track: Track

    private var primaryColor: Color {
        track.colors.first ?? .purple
    }

    private var secondaryColor: Color {
        track.colors.count > 1 ? track.colors[1] : primaryColor
    }

    private var tertiaryColor: Color {
        track.colors.count > 2 ? track.colors[2] : secondaryColor
    }

    var body: some View {
        ZStack {
            LinearGradient(
                colors: [
                    Color.liquidBackground,
                    primaryColor.opacity(0.20),
                    Color.liquidBackground
                ],
                startPoint: .topLeading,
                endPoint: .bottomTrailing
            )

            Circle()
                .fill(RadialGradient(
                    colors: [primaryColor.opacity(0.58), Color.clear],
                    center: .center,
                    startRadius: 0,
                    endRadius: 260
                ))
                .frame(width: 520, height: 520)
                .offset(x: -170, y: -270)

            Circle()
                .fill(RadialGradient(
                    colors: [secondaryColor.opacity(0.42), Color.clear],
                    center: .center,
                    startRadius: 0,
                    endRadius: 240
                ))
                .frame(width: 480, height: 480)
                .offset(x: 190, y: -40)

            Circle()
                .fill(RadialGradient(
                    colors: [tertiaryColor.opacity(0.34), Color.clear],
                    center: .center,
                    startRadius: 0,
                    endRadius: 250
                ))
                .frame(width: 500, height: 500)
                .offset(x: -110, y: 330)
        }
        .overlay {
            LinearGradient(
                colors: [.white.opacity(0.055), .clear, .white.opacity(0.025)],
                startPoint: .topLeading,
                endPoint: .bottomTrailing
            )
            .allowsHitTesting(false)
        }
        .animation(.easeInOut(duration: 0.85), value: track.id)
        .ignoresSafeArea()
    }
}

struct GlassCardModifier: ViewModifier {
    let cornerRadius: CGFloat
    let tint: Color

    func body(content: Content) -> some View {
        content
            .background {
                RoundedRectangle(cornerRadius: cornerRadius, style: .continuous)
                    .fill(.ultraThinMaterial)
                RoundedRectangle(cornerRadius: cornerRadius, style: .continuous)
                    .fill(tint.opacity(0.12))
                RoundedRectangle(cornerRadius: cornerRadius, style: .continuous)
                    .stroke(
                        LinearGradient(
                            colors: [.white.opacity(0.55), .white.opacity(0.08)],
                            startPoint: .topLeading,
                            endPoint: .bottomTrailing
                        ),
                        lineWidth: 0.8
                    )
            }
            .shadow(color: .black.opacity(0.24), radius: 18, y: 10)
    }
}

extension View {
    func glassCard(cornerRadius: CGFloat = 24, tint: Color = .white) -> some View {
        modifier(GlassCardModifier(cornerRadius: cornerRadius, tint: tint))
    }
}
