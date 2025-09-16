import SwiftUI

struct CanvasActionBar: View {
    let addElement: (CanvasElement.Kind) -> Void
    let duplicate: () -> Void
    let delete: () -> Void
    let hasSelection: Bool
    @Binding var showGuides: Bool
    @Binding var showShadows: Bool

    var body: some View {
        VStack(alignment: .leading, spacing: 20) {
            HStack {
                Label("Canvas tools", systemImage: "slider.horizontal.3")
                    .font(.headline)
                    .foregroundColor(.white.opacity(0.92))
                Spacer()
                if hasSelection {
                    Text("Editing selection")
                        .font(.footnote.weight(.medium))
                        .foregroundColor(.white.opacity(0.7))
                        .transition(.opacity)
                }
            }

            ScrollView(.horizontal, showsIndicators: false) {
                HStack(spacing: 14) {
                    ForEach(CanvasElement.Kind.allCases) { kind in
                        Button {
                            addElement(kind)
                        } label: {
                            Label(kind.title, systemImage: kind.systemImage)
                                .labelStyle(.titleAndIcon)
                        }
                        .buttonStyle(CanvasToolButtonStyle(tint: tint(for: kind)))
                        .accessibilityLabel("Add \(kind.title.lowercased()) element")
                    }
                }
                .padding(.horizontal, 2)
            }

            Divider()
                .overlay(Color.white.opacity(0.08))
                .padding(.vertical, 8)

            HStack(spacing: 20) {
                Toggle(isOn: $showGuides) {
                    Label("Guides", systemImage: "square.dashed")
                }
                .toggleStyle(SwitchToggleStyle(tint: Color.accentColor))
                .foregroundColor(.white.opacity(0.85))

                Toggle(isOn: $showShadows) {
                    Label("Shadows", systemImage: "drop.fill")
                }
                .toggleStyle(SwitchToggleStyle(tint: Color.accentColor))
                .foregroundColor(.white.opacity(0.85))
            }
            .labelStyle(.titleAndIcon)

            HStack(spacing: 12) {
                Button(action: duplicate) {
                    Label("Duplicate", systemImage: "square.on.square")
                        .font(.subheadline.weight(.semibold))
                }
                .buttonStyle(CanvasSecondaryButtonStyle(tint: Color.accentColor))
                .disabled(!hasSelection)

                Button(role: .destructive, action: delete) {
                    Label("Delete", systemImage: "trash")
                        .font(.subheadline.weight(.semibold))
                }
                .buttonStyle(CanvasSecondaryButtonStyle(tint: Color(.sRGB, red: 0.98, green: 0.32, blue: 0.34, opacity: 1)))
                .disabled(!hasSelection)
            }
        }
        .padding(24)
        .background(
            RoundedRectangle(cornerRadius: 32, style: .continuous)
                .fill(Color.white.opacity(0.05))
        )
        .overlay(
            RoundedRectangle(cornerRadius: 32, style: .continuous)
                .stroke(Color.white.opacity(0.08), lineWidth: 1)
        )
        .animation(.easeInOut(duration: 0.3), value: hasSelection)
    }

    private func tint(for kind: CanvasElement.Kind) -> Color {
        switch kind {
        case .text:
            return Color(.sRGB, red: 0.94, green: 0.26, blue: 0.64, opacity: 1)
        case .label:
            return Color(.sRGB, red: 0.99, green: 0.71, blue: 0.38, opacity: 1)
        case .symbol:
            return Color(.sRGB, red: 0.38, green: 0.79, blue: 0.98, opacity: 1)
        }
    }
}

private struct CanvasToolButtonStyle: ButtonStyle {
    var tint: Color

    func makeBody(configuration: Configuration) -> some View {
        configuration.label
            .font(.footnote.weight(.semibold))
            .foregroundColor(.black.opacity(0.8))
            .padding(.horizontal, 18)
            .padding(.vertical, 12)
            .background(
                Capsule(style: .continuous)
                    .fill(tint.opacity(configuration.isPressed ? 0.75 : 1))
            )
            .overlay(
                Capsule(style: .continuous)
                    .stroke(Color.white.opacity(0.18), lineWidth: 0.5)
            )
            .scaleEffect(configuration.isPressed ? 0.97 : 1)
            .animation(.spring(response: 0.35, dampingFraction: 0.8), value: configuration.isPressed)
    }
}

private struct CanvasSecondaryButtonStyle: ButtonStyle {
    var tint: Color

    func makeBody(configuration: Configuration) -> some View {
        configuration.label
            .foregroundColor(.white)
            .padding(.horizontal, 18)
            .padding(.vertical, 12)
            .frame(maxWidth: .infinity)
            .background(
                RoundedRectangle(cornerRadius: 26, style: .continuous)
                    .fill(tint.opacity(configuration.isPressed ? 0.75 : 1))
            )
            .overlay(
                RoundedRectangle(cornerRadius: 26, style: .continuous)
                    .stroke(Color.white.opacity(0.18), lineWidth: 1)
            )
            .opacity(configuration.isPressed ? 0.9 : 1)
            .animation(.easeOut(duration: 0.2), value: configuration.isPressed)
    }
}
