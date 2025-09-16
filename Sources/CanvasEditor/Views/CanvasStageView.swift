import SwiftUI

struct CanvasStageView: View {
    @Binding var elements: [CanvasElement]
    @Binding var selectedElementID: CanvasElement.ID?
    var template: CanvasTemplate
    var showGuides: Bool
    var showShadows: Bool
    var onSizeChange: (CGSize) -> Void

    private let cornerRadius: CGFloat = 40

    var body: some View {
        GeometryReader { geometry in
            let stageSize = geometry.size

            ZStack {
                stageBackground(size: stageSize)
                stageAccents(size: stageSize)
                if showGuides {
                    StageGuideOverlay(color: template.gridColor)
                        .clipShape(RoundedRectangle(cornerRadius: cornerRadius, style: .continuous))
                        .allowsHitTesting(false)
                }
                ForEach($elements) { $element in
                    CanvasElementLayer(
                        element: $element,
                        canvasSize: stageSize,
                        isSelected: selectedElementID == element.id,
                        showShadow: showShadows,
                        onSelect: {
                            withAnimation(.spring(response: 0.3, dampingFraction: 0.8)) {
                                selectedElementID = element.id
                            }
                        }
                    )
                }
            }
            .frame(width: stageSize.width, height: stageSize.height)
            .clipShape(RoundedRectangle(cornerRadius: cornerRadius, style: .continuous))
            .overlay(
                RoundedRectangle(cornerRadius: cornerRadius, style: .continuous)
                    .stroke(Color.white.opacity(0.08), lineWidth: 1)
            )
            .contentShape(RoundedRectangle(cornerRadius: cornerRadius, style: .continuous))
            .onTapGesture {
                selectedElementID = nil
            }
            .onAppear {
                onSizeChange(stageSize)
            }
            .onChange(of: stageSize) { newValue in
                onSizeChange(newValue)
            }
        }
    }

    @ViewBuilder
    private func stageBackground(size: CGSize) -> some View {
        LinearGradient(
            colors: template.gradient,
            startPoint: .topLeading,
            endPoint: .bottomTrailing
        )
        .frame(width: size.width, height: size.height)
    }

    @ViewBuilder
    private func stageAccents(size: CGSize) -> some View {
        ForEach(template.accents) { accent in
            accentView(for: accent)
                .fill(accent.color)
                .frame(width: accent.size.width, height: accent.size.height)
                .blur(radius: accent.blur)
                .opacity(accent.opacity)
                .rotationEffect(accent.rotation)
                .offset(accent.offset)
        }
    }

    private func accentView(for accent: CanvasTemplate.Accent) -> some Shape {
        switch accent.shape {
        case .circle:
            return Circle()
        case .capsule:
            return Capsule(style: .circular)
        case .roundedRect:
            return RoundedRectangle(cornerRadius: accent.cornerRadius, style: .continuous)
        }
    }
}

private struct StageGuideOverlay: View {
    var color: Color

    var body: some View {
        GeometryReader { geometry in
            let spacing: CGFloat = 80
            let width = geometry.size.width
            let height = geometry.size.height

            Path { path in
                var x: CGFloat = 0
                while x <= width {
                    path.move(to: CGPoint(x: x, y: 0))
                    path.addLine(to: CGPoint(x: x, y: height))
                    x += spacing
                }

                var y: CGFloat = 0
                while y <= height {
                    path.move(to: CGPoint(x: 0, y: y))
                    path.addLine(to: CGPoint(x: width, y: y))
                    y += spacing
                }
            }
            .stroke(color.opacity(0.14), style: StrokeStyle(lineWidth: 0.75, dash: [4, 12]))
        }
    }
}

struct CanvasElementLayer: View {
    @Binding var element: CanvasElement
    var canvasSize: CGSize
    var isSelected: Bool
    var showShadow: Bool
    var onSelect: () -> Void

    @GestureState private var dragOffset: CGSize = .zero
    @GestureState private var pinchScale: CGFloat = 1
    @GestureState private var activeRotation: Angle = .zero

    private var combinedScale: CGFloat { element.scale * pinchScale }
    private var combinedRotation: Angle { element.rotation + activeRotation }

    var body: some View {
        CanvasElementContent(element: element)
            .shadow(
                color: element.backgroundColor.opacity(showShadow ? element.shadow : 0),
                radius: showShadow ? element.shadow * 24 : 0,
                x: 0,
                y: showShadow ? element.shadow * 18 : 0
            )
            .overlay(selectionOverlay)
            .scaleEffect(combinedScale)
            .rotationEffect(combinedRotation)
            .position(
                x: element.position.x + dragOffset.width,
                y: element.position.y + dragOffset.height
            )
            .zIndex(isSelected ? 2 : 1)
            .highPriorityGesture(TapGesture().onEnded(onSelect))
            .simultaneousGesture(dragGesture)
            .simultaneousGesture(magnificationGesture)
            .simultaneousGesture(rotationGesture)
            .accessibilityElement(children: .combine)
            .accessibilityLabel(element.kind.title)
    }

    private var selectionOverlay: some View {
        RoundedRectangle(cornerRadius: element.cornerRadius + 12, style: .continuous)
            .stroke(style: StrokeStyle(lineWidth: isSelected ? 2 : 0, dash: [8, 8]))
            .foregroundColor(Color.accentColor)
            .padding(-12)
            .animation(.easeInOut(duration: 0.2), value: isSelected)
            .opacity(isSelected ? 1 : 0)
    }

    private var dragGesture: some Gesture {
        DragGesture(minimumDistance: 0)
            .updating($dragOffset) { value, state, _ in
                state = value.translation
                onSelect()
            }
            .onEnded { value in
                element.position.x += value.translation.width
                element.position.y += value.translation.height
                element.clampPosition(in: canvasSize)
            }
    }

    private var magnificationGesture: some Gesture {
        MagnificationGesture()
            .updating($pinchScale) { value, state, _ in
                state = value
                onSelect()
            }
            .onEnded { value in
                var newScale = element.scale * value
                newScale = min(max(newScale, 0.35), 3.8)
                element.scale = newScale
            }
    }

    private var rotationGesture: some Gesture {
        RotationGesture()
            .updating($activeRotation) { value, state, _ in
                state = value
                onSelect()
            }
            .onEnded { value in
                element.rotation += value
            }
    }
}

struct CanvasElementContent: View {
    var element: CanvasElement

    var body: some View {
        switch element.kind {
        case .text:
            Text(element.text)
                .font(.system(size: element.fontSize, weight: element.isBold ? .bold : .regular, design: .rounded))
                .foregroundColor(element.textColor)
                .kerning(1.2)
                .multilineTextAlignment(.center)
                .padding(.horizontal, element.horizontalPadding)
                .padding(.vertical, element.verticalPadding)
                .background(
                    RoundedRectangle(cornerRadius: element.cornerRadius, style: .continuous)
                        .fill(element.backgroundColor)
                )
        case .label:
            Text(element.text.uppercased())
                .font(.system(size: element.fontSize, weight: element.isBold ? .semibold : .regular, design: .rounded))
                .foregroundColor(element.textColor)
                .tracking(2)
                .padding(.horizontal, element.horizontalPadding)
                .padding(.vertical, element.verticalPadding)
                .background(
                    RoundedRectangle(cornerRadius: element.cornerRadius, style: .continuous)
                        .fill(element.backgroundColor)
                )
        case .symbol:
            Image(systemName: element.symbolName.isEmpty ? "sparkles" : element.symbolName)
                .font(.system(size: element.fontSize, weight: element.isBold ? .semibold : .regular))
                .foregroundColor(element.textColor)
                .frame(width: element.size.width, height: element.size.height)
                .background(
                    RoundedRectangle(cornerRadius: element.cornerRadius, style: .continuous)
                        .fill(element.backgroundColor)
                )
        }
    }
}
