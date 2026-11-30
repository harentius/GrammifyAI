import SwiftUI

struct MenuBarContentUI: View {
    @ObservedObject var appState: AppState
    @ObservedObject var checkForUpdatesViewModel: CheckForUpdatesViewModel
    @Environment(\.openWindow) private var openWindow

    var body: some View {
        Text("GrammifyAI \(getAppVersion())")

        Divider()

        PreconditionsUI(appState: appState) {
            appState.showSettingsUI = true
            openAppWindow(id: "settings")
        }

        Button("Statistics…") {
            appState.showStatisticsUI = true
            openAppWindow(id: "statistics")
        }

        Button("Settings…") {
            appState.showSettingsUI = true
            openAppWindow(id: "settings")
        }
        .keyboardShortcut(",", modifiers: .command)

        Button("Check for Updates…") {
            checkForUpdatesViewModel.checkForUpdates()
        }
        .disabled(!checkForUpdatesViewModel.canCheckForUpdates)

        Divider()

        Button("Quit GrammifyAI") {
            NSApp.terminate(nil)
        }
        .keyboardShortcut("q", modifiers: .command)
    }

    private func openAppWindow(id: String) {
        openWindow(id: id)
        DispatchQueue.main.async {
            NSApplication.shared.activate(ignoringOtherApps: true)
            if let window = NSApplication.shared.windows.first(where: {
                $0.identifier?.rawValue == id || $0.title.lowercased() == id
            }) {
                window.makeKeyAndOrderFront(nil)
            }
        }
    }

    func getAppVersion() -> String {
        if let appVersion = Bundle.main.infoDictionary?["CFBundleShortVersionString"] as? String {
            return appVersion
        }
        return "Unknown"
    }
}

#Preview {
    let appState = AppState()
    appState.openAIKeySetUp = false

    return VStack(alignment: .leading) {
        MenuBarContentUI(appState: appState, checkForUpdatesViewModel: CheckForUpdatesViewModel())
    }
    .padding()
    .frame(width: 300, height: 200)
}
