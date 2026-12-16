import SwiftUI

public struct GlassyHaloLogoView: View {
    public let size: CGFloat

    public init(size: CGFloat = 36) {
        self.size = size
    }

    private var scale: CGFloat {
        size / 64.0
    }

    public var body: some View {
        ZStack {
            // Rounded dark slate-to-midnight background
            RoundedRectangle(cornerRadius: 16 * scale, style: .continuous)
                .fill(
                    LinearGradient(
                        colors: [
                            Color(red: 15.0 / 255.0, green: 23.0 / 255.0, blue: 42.0 / 255.0),
                            Color(red: 2.0 / 255.0, green: 6.0 / 255.0, blue: 23.0 / 255.0),
                        ],
                        startPoint: .topLeading,
                        endPoint: .bottomTrailing
                    )
                )

            // Dynamic Island pill with cyan-to-violet neon border
            ZStack {
                Capsule(style: .continuous)
                    .fill(Color.black)

                Capsule(style: .continuous)
                    .strokeBorder(
                        LinearGradient(
                            colors: [
                                Color(red: 0.0, green: 242.0 / 255.0, blue: 254.0 / 255.0),
                                Color(red: 127.0 / 255.0, green: 0.0, blue: 1.0),
                            ],
                            startPoint: .topLeading,
                            endPoint: .bottomTrailing
                        ),
                        lineWidth: 3 * scale
                    )

                HStack(spacing: 4.5 * scale) {
                    Circle()
                        .fill(Color(red: 0.0, green: 242.0 / 255.0, blue: 254.0 / 255.0))
                        .frame(width: 9 * scale, height: 9 * scale)

                    Capsule(style: .continuous)
                        .fill(Color.white.opacity(0.22))
                        .frame(width: 14 * scale, height: 8 * scale)
                }
            }
            .frame(width: 44 * scale, height: 22 * scale)
        }
        .frame(width: size, height: size)
    }
}
