import SwiftUI

struct CanvasInspectorView: View {
    @Binding var element: CanvasElement
    @FocusState private var textFocus: Bool

    var body: some View {
        VStack(alignment: .leading, spacing: 20) {
            HStack {
                Label("Inspector", systemImage: "paintbrush.pointed")
                    .font(.headline)
                    .foregroundColor(.white.opacity(0.92))
                Spacer()
                Text(element.kind.title)
                    .font(.footnote.weight(.semibold))
                    .foregroundColor(.white.opacity(0.7))
                    .padding(.horizontal, 12)
                    .padding(.vertical, 6)
                    .background(
                        Capsule(style: .continuous)
                            .fill(Color.white.opacity(0.1))
                    )
            }

            Divider()
                .overlay(Color.white.opacity(0.08))

            if element.kind != .symbol {
                VStack(alignment: .leading, spacing: 8) {
                    Text("Content")
                        .font(.subheadline.weight(.semibold))
                        .foregroundColor(.white.opacity(0.72))
                    TextField("Element text", text: $element.text)
                        .textFieldStyle(.roundedBorder)
                        .focused($textFocus)
                        .foregroundColor(.primary)
                }
                .padding(.bottom, 4)
            } else {
                VStack(alignment: .leading, spacing: 8) {
                    Text("SF Symbol")
                        .font(.subheadline.weight(.semibold))
                        .foregroundColor(.white.opacity(0.72))
                    TextField("Symbol name", text: $element.symbolName)
                        .textFieldStyle(.roundedBorder)
                        .foregroundColor(.primary)
                        .textInputAutocapitalization(.never)
                        .disableAutocorrection(true)
                }
            }

            if element.kind != .symbol {
                Toggle("Bold text", isOn: $element.isBold)
                    .toggleStyle(SwitchToggleStyle(tint: Color.accentColor))
                    .foregroundColor(.white.opacity(0.85))
            }

            Group {
                if element.kind == .symbol {
                    LabeledSlider(
                        title: "Icon size",
                        value: Binding(
                            get: { Double(element.size.width) },
                            set: { newValue in
                                let size = CGFloat(newValue)
                                element.size = CGSize(width: size, height: size)
                            }
                        ),
                        range: 44...160,
                        suffix: "pt"
                    )
                } else {
                    LabeledSlider(
                        title: "Font size",
                        value: Binding(
                            get: { Double(element.fontSize) },
                            set: { element.fontSize = CGFloat(newValue) }
                        ),
                        range: 14...72,
                        suffix: "pt"
                    )
                }

                LabeledSlider(
                    title: "Corner radius",
                    value: Binding(
                        get: { Double(element.cornerRadius) },
                        set: { element.cornerRadius = CGFloat(newValue) }
                    ),
                    range: 0...60,
                    suffix: "pt"
                )

                LabeledSlider(
                    title: "Shadow",
                    value: Binding(
                        get: { Double(element.shadow) },
                        set: { element.shadow = max(0, min(CGFloat(newValue), 0.8)) }
                    ),
                    range: 0...0.8,
                    suffix: ""
                )
            }

            HStack(spacing: 18) {
                VStack(alignment: .leading, spacing: 8) {
                    Text(element.kind == .symbol ? "Icon color" : "Text color")
                        .font(.subheadline.weight(.semibold))
                        .foregroundColor(.white.opacity(0.72))
                    ColorPicker("", selection: $element.textColor, supportsOpacity: false)
                        .labelsHidden()
                }

                VStack(alignment: .leading, spacing: 8) {
                    Text("Background")
                        .font(.subheadline.weight(.semibold))
                        .foregroundColor(.white.opacity(0.72))
                    ColorPicker("", selection: $element.backgroundColor)
                        .labelsHidden()
                }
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
    }
}

private struct LabeledSlider: View {
    var title: String
    @Binding var value: Double
    var range: ClosedRange<Double>
    var suffix: String

    var body: some View {
        VStack(alignment: .leading, spacing: 8) {
            HStack {
                Text(title)
                    .font(.subheadline.weight(.semibold))
                    .foregroundColor(.white.opacity(0.72))
                Spacer()
                Text("\(Int(value.rounded()))\(suffix)")
                    .font(.caption)
                    .foregroundColor(.white.opacity(0.6))
            }
            Slider(value: $value, in: range)
                .accentColor(.accentColor)
        }
    }
}
