import SwiftUI

struct HaikuView: View {
    @State private var topic = ""
    @State private var haiku = ""
    @State private var isLoading = false
    @FocusState private var focused: Bool

    var body: some View {
        VStack(alignment: .leading, spacing: 12) {

            // Header
            HStack {
                Text("🌸 Haiku Machine")
                    .font(.headline)
                Spacer()
                if !haiku.isEmpty {
                    Button {
                        NSPasteboard.general.clearContents()
                        NSPasteboard.general.setString(haiku, forType: .string)
                    } label: {
                        Image(systemName: "doc.on.doc")
                            .font(.caption)
                    }
                    .buttonStyle(.plain)
                    .foregroundStyle(.secondary)
                    .help("Kopieer haiku")
                }
            }

            // Input
            TextField("Een onderwerp...", text: $topic)
                .textFieldStyle(.roundedBorder)
                .focused($focused)
                .onSubmit { Task { await generate() } }
                .disabled(isLoading)

            // Button
            Button(action: { Task { await generate() } }) {
                HStack {
                    if isLoading {
                        ProgressView().scaleEffect(0.7)
                    }
                    Text(isLoading ? "Bezig..." : "Genereer haiku →")
                }
                .frame(maxWidth: .infinity)
            }
            .disabled(topic.isEmpty || isLoading)
            .buttonStyle(.borderedProminent)
            .controlSize(.regular)

            // Haiku output
            if !haiku.isEmpty {
                Divider()
                Text(haiku)
                    .font(.system(.body, design: .serif))
                    .italic()
                    .multilineTextAlignment(.center)
                    .lineSpacing(4)
                    .frame(maxWidth: .infinity)
                    .padding(10)
                    .background(Color.accentColor.opacity(0.07))
                    .clipShape(RoundedRectangle(cornerRadius: 8))
                    .textSelection(.enabled)
                    .transition(.opacity.combined(with: .move(edge: .bottom)))
            }

            Spacer(minLength: 0)
        }
        .padding(16)
        .frame(width: 300)
        .onAppear { focused = true }
        .animation(.easeInOut(duration: 0.2), value: haiku)
    }

    func generate() async {
        guard !topic.isEmpty else { return }
        isLoading = true
        haiku = ""
        haiku = await ClaudeService.generateHaiku(about: topic)
        isLoading = false
    }
}

#Preview {
    HaikuView()
}
