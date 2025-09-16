import SwiftUI

struct CanvasTemplatePicker: View {
    let templates: [CanvasTemplate]
    @Binding var selection: CanvasTemplate

    var body: some View {
        VStack(alignment: .leading, spacing: 20) {
            HStack(alignment: .center) {
                Label("Templates", systemImage: "square.grid.2x2")
                    .font(.headline)
                    .foregroundColor(.white.opacity(0.92))
                Spacer()
                Text("Tap a style to update the canvas backdrop")
                    .font(.footnote)
                    .foregroundColor(.white.opacity(0.6))
            }

            ScrollView(.horizontal, showsIndicators: false) {
                HStack(spacing: 18) {
                    ForEach(templates) { template in
                        Button {
                            withAnimation(.spring(response: 0.5, dampingFraction: 0.8)) {
                                selection = template
                            }
                        } label: {
                            TemplateCardView(template: template, isSelected: selection.id == template.id)
                        }
                        .buttonStyle(.plain)
                        .accessibilityLabel("Select template \(template.name)")
                    }
                }
                .padding(.vertical, 4)
            }
        }
        .padding(24)
        .background(
            RoundedRectangle(cornerRadius: 32, style: .continuous)
                .fill(Color.white.opacity(0.05))
                .overlay(
                    RoundedRectangle(cornerRadius: 32, style: .continuous)
                        .stroke(Color.white.opacity(0.08), lineWidth: 1)
                )
        )
    }
}

private struct TemplateCardView: View {
    let template: CanvasTemplate
    let isSelected: Bool

    var body: some View {
        VStack(alignment: .leading, spacing: 14) {
            ZStack {
                RoundedRectangle(cornerRadius: 24, style: .continuous)
                    .fill(
                        LinearGradient(
                            colors: template.gradient,
                            startPoint: .topLeading,
                            endPoint: .bottomTrailing
                        )
                    )
                TemplateAccentPreview(template: template)
            }
            .frame(width: 160, height: 190)
            .overlay(
                RoundedRectangle(cornerRadius: 24, style: .continuous)
                    .stroke(Color.white.opacity(isSelected ? 0.9 : 0), lineWidth: 2)
            )
            .shadow(color: Color.black.opacity(0.25), radius: 24, y: 20)
            .scaleEffect(isSelected ? 1.03 : 1)
            .animation(.spring(response: 0.4, dampingFraction: 0.7), value: isSelected)

            VStack(alignment: .leading, spacing: 4) {
                Label(template.name, systemImage: template.iconName)
                    .font(.headline.weight(.semibold))
                    .foregroundColor(.white)
                Text(template.tagline)
                    .font(.footnote)
                    .foregroundColor(.white.opacity(0.72))
                    .lineLimit(2)
            }
            .frame(maxWidth: .infinity, alignment: .leading)
        }
        .padding(20)
        .frame(width: 220)
        .background(
            RoundedRectangle(cornerRadius: 28, style: .continuous)
                .fill(Color.white.opacity(isSelected ? 0.16 : 0.1))
        )
        .overlay(
            RoundedRectangle(cornerRadius: 28, style: .continuous)
                .stroke(Color.white.opacity(isSelected ? 0.4 : 0.12), lineWidth: 1)
        )
    }
}

private struct TemplateAccentPreview: View {
    let template: CanvasTemplate

    var body: some View {
        GeometryReader { geometry in
            let scaleFactor = geometry.size.width / 400
            ZStack {
                ForEach(template.accents) { accent in
                    accentShape(for: accent)
                        .fill(accent.color)
                        .frame(
                            width: accent.size.width * scaleFactor,
                            height: accent.size.height * scaleFactor
                        )
                        .blur(radius: accent.blur * scaleFactor)
                        .opacity(accent.opacity)
                        .rotationEffect(accent.rotation)
                        .offset(
                            x: accent.offset.width * scaleFactor * 0.9,
                            y: accent.offset.height * scaleFactor * 0.9
                        )
                }
            }
        }
        .clipShape(RoundedRectangle(cornerRadius: 24, style: .continuous))
    }

    private func accentShape(for accent: CanvasTemplate.Accent) -> some Shape {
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
