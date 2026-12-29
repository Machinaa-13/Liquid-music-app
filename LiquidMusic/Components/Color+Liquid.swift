import SwiftUI
import UIKit

extension Color {
    static let liquidBackground = Color(red: 0.025, green: 0.02, blue: 0.06)
    static let liquidCard = Color.white.opacity(0.10)
}

struct GlassBackgroundView: View {
    var body: some View {
        ZStack {
            Color.liquidBackground

            Circle()
                .fill(RadialGradient(
                    colors: [Color.purple.opacity(0.55), Color.clear],
                    center: .center,
                    startRadius: 0,
                    endRadius: 260
                ))
                .frame(width: 520, height: 520)
                .offset(x: -170, y: -270)

            Circle()
                .fill(RadialGradient(
                    colors: [Color.pink.opacity(0.38), Color.clear],
                    center: .center,
                    startRadius: 0,
                    endRadius: 240
                ))
                .frame(width: 480, height: 480)
                .offset(x: 190, y: -40)

            Circle()
                .fill(RadialGradient(
                    colors: [Color.cyan.opacity(0.30), Color.clear],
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
