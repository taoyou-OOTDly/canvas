import SwiftUI

struct CanvasTemplate: Identifiable, Equatable {
    struct Accent: Identifiable {
        enum Shape {
            case circle
            case capsule
            case roundedRect
        }

        var id = UUID()
        var color: Color
        var size: CGSize
        var offset: CGSize
        var rotation: Angle
        var blur: CGFloat
        var opacity: Double
        var shape: Shape
        var cornerRadius: CGFloat

        static func circle(color: Color, diameter: CGFloat, offset: CGSize, opacity: Double = 1, blur: CGFloat = 0, rotation: Angle = .zero) -> Accent {
            Accent(
                color: color,
                size: CGSize(width: diameter, height: diameter),
                offset: offset,
                rotation: rotation,
                blur: blur,
                opacity: opacity,
                shape: .circle,
                cornerRadius: diameter / 2
            )
        }

        static func capsule(color: Color, size: CGSize, offset: CGSize, opacity: Double = 1, rotation: Angle = .zero, blur: CGFloat = 0) -> Accent {
            Accent(
                color: color,
                size: size,
                offset: offset,
                rotation: rotation,
                blur: blur,
                opacity: opacity,
                shape: .capsule,
                cornerRadius: size.height / 2
            )
        }

        static func roundedRect(color: Color, size: CGSize, offset: CGSize, cornerRadius: CGFloat, opacity: Double = 1, rotation: Angle = .zero, blur: CGFloat = 0) -> Accent {
            Accent(
                color: color,
                size: size,
                offset: offset,
                rotation: rotation,
                blur: blur,
                opacity: opacity,
                shape: .roundedRect,
                cornerRadius: cornerRadius
            )
        }
    }

    var name: String
    var tagline: String
    var gradient: [Color]
    var gridColor: Color
    var iconName: String
    var accents: [Accent]

    var id: String { name }

    static func == (lhs: CanvasTemplate, rhs: CanvasTemplate) -> Bool {
        lhs.id == rhs.id
    }
}

extension CanvasTemplate {
    static let examples: [CanvasTemplate] = [
        CanvasTemplate(
            name: "Sunset Bloom",
            tagline: "Warm gradients with creamy accents",
            gradient: [
                Color(.sRGB, red: 0.23, green: 0.05, blue: 0.34, opacity: 1),
                Color(.sRGB, red: 0.86, green: 0.2, blue: 0.43, opacity: 1)
            ],
            gridColor: Color.white,
            iconName: "sunset.fill",
            accents: [
                .circle(color: Color(.sRGB, red: 1, green: 0.76, blue: 0.42, opacity: 0.7), diameter: 260, offset: CGSize(width: -120, height: -220)),
                .circle(color: Color(.sRGB, red: 0.96, green: 0.47, blue: 0.72, opacity: 0.45), diameter: 300, offset: CGSize(width: 140, height: -160), opacity: 1, blur: 18),
                .capsule(color: Color(.sRGB, red: 0.99, green: 0.82, blue: 0.66, opacity: 0.6), size: CGSize(width: 280, height: 120), offset: CGSize(width: -40, height: 180), opacity: 0.7, rotation: .degrees(-18), blur: 0)
            ]
        ),
        CanvasTemplate(
            name: "Cyber Wave",
            tagline: "Electric blues with neon glow",
            gradient: [
                Color(.sRGB, red: 0.02, green: 0.12, blue: 0.35, opacity: 1),
                Color(.sRGB, red: 0.04, green: 0.44, blue: 0.79, opacity: 1)
            ],
            gridColor: Color(.sRGB, red: 0.43, green: 0.72, blue: 0.99, opacity: 1),
            iconName: "bolt.fill",
            accents: [
                .circle(color: Color(.sRGB, red: 0.29, green: 0.89, blue: 0.93, opacity: 0.5), diameter: 300, offset: CGSize(width: -160, height: -110), opacity: 0.7, blur: 26),
                .capsule(color: Color(.sRGB, red: 0.99, green: 0.31, blue: 0.62, opacity: 0.5), size: CGSize(width: 340, height: 120), offset: CGSize(width: 80, height: -40), opacity: 0.7, rotation: .degrees(18), blur: 8),
                .roundedRect(color: Color(.sRGB, red: 0.09, green: 0.13, blue: 0.48, opacity: 0.9), size: CGSize(width: 280, height: 220), offset: CGSize(width: 120, height: 220), cornerRadius: 48, opacity: 0.35, rotation: .degrees(8), blur: 12)
            ]
        ),
        CanvasTemplate(
            name: "Nordic Calm",
            tagline: "Gentle neutrals with airy spacing",
            gradient: [
                Color(.sRGB, red: 0.9, green: 0.92, blue: 0.96, opacity: 1),
                Color(.sRGB, red: 0.68, green: 0.76, blue: 0.81, opacity: 1)
            ],
            gridColor: Color(.sRGB, red: 0.35, green: 0.41, blue: 0.46, opacity: 1),
            iconName: "leaf",
            accents: [
                .circle(color: Color(.sRGB, red: 0.7, green: 0.8, blue: 0.75, opacity: 0.7), diameter: 220, offset: CGSize(width: -130, height: -160), opacity: 0.8, blur: 18),
                .capsule(color: Color(.sRGB, red: 0.98, green: 0.89, blue: 0.74, opacity: 0.75), size: CGSize(width: 320, height: 140), offset: CGSize(width: 60, height: 200), opacity: 0.65, rotation: .degrees(-12), blur: 10),
                .roundedRect(color: Color(.sRGB, red: 0.82, green: 0.86, blue: 0.9, opacity: 0.8), size: CGSize(width: 220, height: 320), offset: CGSize(width: 160, height: -200), cornerRadius: 56, opacity: 0.6, rotation: .degrees(-6), blur: 18)
            ]
        )
    ]
}

extension CanvasTemplate {
    static var defaultTemplate: CanvasTemplate {
        examples.first ?? CanvasTemplate(
            name: "Default",
            tagline: "",
            gradient: [Color.gray, Color.gray.opacity(0.7)],
            gridColor: .white.opacity(0.6),
            iconName: "square",
            accents: []
        )
    }
}
