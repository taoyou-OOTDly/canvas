import SwiftUI

struct CanvasEditorView: View {
    @State private var elements: [CanvasElement] = CanvasElement.demoElements
    @State private var selectedElementID: CanvasElement.ID? = CanvasElement.demoElements.first?.id
    @State private var selectedTemplate: CanvasTemplate = CanvasTemplate.defaultTemplate
    @State private var canvasSize: CGSize = CGSize(width: 320, height: 480)
    @State private var showGuides: Bool = true
    @State private var showShadows: Bool = true

    private let templates = CanvasTemplate.examples

    private var selectedElementBinding: Binding<CanvasElement>? {
        guard let identifier = selectedElementID,
              let index = elements.firstIndex(where: { $0.id == identifier }) else {
            return nil
        }
        return $elements[index]
    }

    var body: some View {
        NavigationView {
            ScrollView(.vertical, showsIndicators: false) {
                VStack(spacing: 28) {
                    CanvasTemplatePicker(templates: templates, selection: $selectedTemplate)

                    CanvasStageView(
                        elements: $elements,
                        selectedElementID: $selectedElementID,
                        template: selectedTemplate,
                        showGuides: showGuides,
                        showShadows: showShadows,
                        onSizeChange: { size in
                            canvasSize = size
                        }
                    )
                    .aspectRatio(3 / 4, contentMode: .fit)
                    .frame(maxWidth: 520)
                    .padding(.top, 8)
                    .animation(.spring(response: 0.5, dampingFraction: 0.8), value: selectedTemplate.id)

                    if let binding = selectedElementBinding {
                        CanvasInspectorView(element: binding)
                            .transition(
                                .asymmetric(
                                    insertion: .move(edge: .top).combined(with: .opacity),
                                    removal: .opacity
                                )
                            )
                    }

                    CanvasActionBar(
                        addElement: addElement,
                        duplicate: duplicateSelectedElement,
                        delete: deleteSelectedElement,
                        hasSelection: selectedElementBinding != nil,
                        showGuides: $showGuides,
                        showShadows: $showShadows
                    )
                }
                .padding(.top, 36)
                .padding(.bottom, 80)
                .padding(.horizontal, 20)
            }
            .background(editorBackground)
            .navigationTitle("Canvas Studio")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .navigationBarTrailing) {
                    Menu {
                        Button(role: .destructive, action: deleteSelectedElement) {
                            Label("Delete Selection", systemImage: "trash")
                        }
                        .disabled(selectedElementID == nil)

                        Button(action: duplicateSelectedElement) {
                            Label("Duplicate", systemImage: "square.on.square")
                        }
                        .disabled(selectedElementID == nil)
                        Divider()
                        Button(action: resetCanvas) {
                            Label("Reset Canvas", systemImage: "arrow.uturn.backward")
                        }
                        Button(action: randomizeTemplate) {
                            Label("Random Template", systemImage: "shuffle")
                        }
                    } label: {
                        Image(systemName: "ellipsis.circle")
                            .font(.title3)
                            .accessibilityLabel("Editor actions")
                    }
                }
            }
        }
        .navigationViewStyle(StackNavigationViewStyle())
    }

    private var editorBackground: some View {
        LinearGradient(
            colors: [
                Color(.sRGB, red: 0.06, green: 0.05, blue: 0.12, opacity: 1),
                Color(.sRGB, red: 0.1, green: 0.08, blue: 0.17, opacity: 1)
            ],
            startPoint: .topLeading,
            endPoint: .bottomTrailing
        )
        .ignoresSafeArea()
    }

    private func addElement(of kind: CanvasElement.Kind) {
        let basePosition = CGPoint(
            x: max(canvasSize.width / 2, 120),
            y: max(canvasSize.height / 2, 160)
        )
        var element = CanvasElement.make(kind: kind, at: basePosition)

        let offsetMagnitude = CGFloat(elements.count % 4) * 22
        element.position.x += offsetMagnitude
        element.position.y += offsetMagnitude / 2

        withAnimation(.spring(response: 0.45, dampingFraction: 0.82)) {
            elements.append(element)
            selectedElementID = element.id
        }
    }

    private func duplicateSelectedElement() {
        guard let binding = selectedElementBinding else { return }
        var duplicate = binding.wrappedValue
        duplicate.id = UUID()
        duplicate.position.x += 32
        duplicate.position.y += 32

        withAnimation(.spring(response: 0.45, dampingFraction: 0.82)) {
            elements.append(duplicate)
            selectedElementID = duplicate.id
        }
    }

    private func deleteSelectedElement() {
        guard let identifier = selectedElementID else { return }
        withAnimation(.easeInOut) {
            elements.removeAll { $0.id == identifier }
            selectedElementID = nil
        }
    }

    private func resetCanvas() {
        withAnimation(.spring(response: 0.6, dampingFraction: 0.85)) {
            elements = CanvasElement.demoElements
            selectedElementID = elements.first?.id
            selectedTemplate = CanvasTemplate.defaultTemplate
        }
    }

    private func randomizeTemplate() {
        guard let newTemplate = templates.filter({ $0.id != selectedTemplate.id }).randomElement() else { return }
        withAnimation(.spring(response: 0.5, dampingFraction: 0.85)) {
            selectedTemplate = newTemplate
        }
    }
}
