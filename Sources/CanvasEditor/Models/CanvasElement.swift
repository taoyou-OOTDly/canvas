import SwiftUI

struct CanvasElement: Identifiable, Equatable {
    enum Kind: String, CaseIterable, Identifiable {
        case text
        case label
        case symbol

        var id: String { rawValue }

        var title: String {
            switch self {
            case .text:
                return "Title"
            case .label:
                return "Tag"
            case .symbol:
                return "Icon"
            }
        }

        var systemImage: String {
            switch self {
            case .text:
                return "textformat"
            case .label:
                return "capsule.fill"
            case .symbol:
                return "sparkles"
            }
        }
    }

    var id = UUID()
    var kind: Kind
    var text: String
    var symbolName: String
    var textColor: Color
    var backgroundColor: Color
    var position: CGPoint
    var scale: CGFloat
    var rotation: Angle
    var fontSize: CGFloat
    var isBold: Bool
    var cornerRadius: CGFloat
    var size: CGSize
    var shadow: Double
    var horizontalPadding: CGFloat
    var verticalPadding: CGFloat

    mutating func clampPosition(in canvasSize: CGSize, inset: CGFloat = 36) {
        let minX = inset
        let maxX = max(inset, canvasSize.width - inset)
        let minY = inset
        let maxY = max(inset, canvasSize.height - inset)
        position.x = min(max(position.x, minX), maxX)
        position.y = min(max(position.y, minY), maxY)
    }

    static func make(kind: Kind, at position: CGPoint) -> CanvasElement {
        switch kind {
        case .text:
            return CanvasElement(
                kind: .text,
                text: "Headline",
                symbolName: "",
                textColor: .white,
                backgroundColor: Color(.sRGB, red: 0.55, green: 0.3, blue: 0.98, opacity: 0.55),
                position: position,
                scale: 1,
                rotation: .zero,
                fontSize: 42,
                isBold: true,
                cornerRadius: 24,
                size: CGSize(width: 260, height: 120),
                shadow: 0.35,
                horizontalPadding: 28,
                verticalPadding: 18
            )
        case .label:
            return CanvasElement(
                kind: .label,
                text: "New drop",
                symbolName: "",
                textColor: Color(.sRGB, red: 0.21, green: 0.12, blue: 0.4, opacity: 1),
                backgroundColor: .white.opacity(0.92),
                position: position,
                scale: 1,
                rotation: .degrees(-4),
                fontSize: 20,
                isBold: true,
                cornerRadius: 18,
                size: CGSize(width: 180, height: 52),
                shadow: 0.22,
                horizontalPadding: 22,
                verticalPadding: 12
            )
        case .symbol:
            return CanvasElement(
                kind: .symbol,
                text: "",
                symbolName: "sparkles",
                textColor: .white,
                backgroundColor: Color(red: 0.99, green: 0.57, blue: 0.32),
                position: position,
                scale: 1.2,
                rotation: .degrees(8),
                fontSize: 28,
                isBold: true,
                cornerRadius: 30,
                size: CGSize(width: 80, height: 80),
                shadow: 0.28,
                horizontalPadding: 24,
                verticalPadding: 24
            )
        }
    }

    static var demoElements: [CanvasElement] {
        let center = CGPoint(x: 168, y: 200)
        let subtitle = CGPoint(x: 186, y: 320)
        let badge = CGPoint(x: 280, y: 140)

        var headline = CanvasElement.make(kind: .text, at: center)
        headline.text = "Streetwear"
        headline.fontSize = 46
        headline.rotation = .degrees(-2)

        var caption = CanvasElement.make(kind: .label, at: subtitle)
        caption.text = "Autumn 24 lookbook"
        caption.fontSize = 18
        caption.cornerRadius = 22
        caption.rotation = .degrees(3)

        var icon = CanvasElement.make(kind: .symbol, at: badge)
        icon.symbolName = "bolt.heart"
        icon.backgroundColor = Color(red: 1, green: 0.75, blue: 0.35)
        icon.textColor = Color(red: 0.36, green: 0.15, blue: 0.38)

        return [headline, caption, icon]
    }
}

extension CanvasElement {
    static func == (lhs: CanvasElement, rhs: CanvasElement) -> Bool {
        lhs.id == rhs.id
    }
}
