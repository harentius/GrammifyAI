import SwiftUI

struct PreconditionsUI: View {
    @ObservedObject var appState: AppState
    var onOpenSettings: () -> Void = {}

    var body: some View {
        if !appState.openAIKeySetUp {
            Button {
                onOpenSettings()
            } label: {
                Label("Set OpenAI Key in Settings…", systemImage: "exclamationmark.triangle")
            }
        }

        if !appState.accessibilityAPIPermissionSetUp {
            Text("Accessibility Access Required")
            Button {
                appState.requestAccessibilityPermission()
            } label: {
                Label("Grant Permission…", systemImage: "hand.raised")
            }
            Button {
                appState.openAccessibilitySettings()
            } label: {
                Label("Open System Settings…", systemImage: "gear")
            }
        }

        if !appState.openAIKeySetUp || !appState.accessibilityAPIPermissionSetUp {
            Divider()
        }
    }
}

#Preview {
    let appState = AppState()
    appState.openAIKeySetUp = false
    appState.accessibilityAPIPermissionSetUp = false

    return VStack(alignment: .leading) {
        PreconditionsUI(appState: appState)
    }
    .padding()
    .frame(width: 300, height: 200)
}
