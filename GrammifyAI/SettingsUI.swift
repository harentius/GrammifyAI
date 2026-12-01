import SwiftUI
import KeyboardShortcuts

struct SettingsUI: View {
    @ObservedObject var appState: AppState
    @Environment(\.dismiss) private var dismiss
    @State private var apiUrl: String = SettingsManager.getAIUrl()
    @State private var model: String = SettingsManager.getAIModel()
    @State private var openAIKey: String = SettingsManager.getAIApiToken()
    @State private var launchAtLogin: Bool = SettingsManager.getLaunchAtLogin()
    @State private var openNearSelection: Bool = SettingsManager.getOpenNearSelection()

    var body: some View {
        VStack(alignment: .leading, spacing: 14) {
            GroupBox("AI Provider") {
                Grid(alignment: .leading, horizontalSpacing: 12, verticalSpacing: 10) {
                    GridRow {
                        Text("API Key")
                            .foregroundStyle(.secondary)
                            .frame(width: 72, alignment: .leading)
                        SecureField("API key", text: $openAIKey)
                            .textFieldStyle(.roundedBorder)
                            .disableAutocorrection(true)
                    }

                    GridRow {
                        Text("API URL")
                            .foregroundStyle(.secondary)
                            .frame(width: 72, alignment: .leading)
                        TextField("https://api.openai.com", text: $apiUrl)
                            .textFieldStyle(.roundedBorder)
                            .disableAutocorrection(true)
                    }

                    GridRow {
                        Text("Model")
                            .foregroundStyle(.secondary)
                            .frame(width: 72, alignment: .leading)
                        TextField("gpt-4o-mini", text: $model)
                            .textFieldStyle(.roundedBorder)
                            .disableAutocorrection(true)
                    }
                }
                .padding(8)
            }

            GroupBox("General") {
                VStack(spacing: 10) {
                    HStack {
                        Text("Improve writing shortcut")
                        Spacer()
                        KeyboardShortcuts.Recorder(for: .improveWriting)
                    }

                    Divider()

                    HStack {
                        Text("Launch at Login")
                        Spacer()
                        Toggle("", isOn: $launchAtLogin)
                            .labelsHidden()
                            .toggleStyle(.switch)
                            .controlSize(.small)
                    }

                    Divider()

                    HStack {
                        Text("Open suggestion near selected text")
                        Spacer()
                        Toggle("", isOn: $openNearSelection)
                            .labelsHidden()
                            .toggleStyle(.switch)
                            .controlSize(.small)
                    }
                }
                .padding(8)
            }

            HStack(spacing: 8) {
                Spacer()
                Button("Cancel") {
                    appState.showSettingsUI = false
                    dismiss()
                }
                .keyboardShortcut(.cancelAction)

                Button("Save") {
                    SettingsManager.setAIApiToken(token: openAIKey)
                    SettingsManager.setAIUrl(url: apiUrl)
                    SettingsManager.setAIModel(model: model)
                    SettingsManager.setLaunchAtLogin(enabled: launchAtLogin)
                    SettingsManager.setOpenNearSelection(enabled: openNearSelection)

                    appState.checkPreconditions()
                    appState.showSettingsUI = false
                    dismiss()
                }
                .keyboardShortcut(.defaultAction)
                .buttonStyle(.borderedProminent)
            }
            .padding(.top, 2)
        }
        .padding(20)
        .frame(width: 460)
        .onAppear {
            appState.showSettingsUI = true
            reloadSettings()
        }
        .onDisappear {
            appState.showSettingsUI = false
        }
    }

    private func reloadSettings() {
        apiUrl = SettingsManager.getAIUrl()
        model = SettingsManager.getAIModel()
        openAIKey = SettingsManager.getAIApiToken()
        launchAtLogin = SettingsManager.getLaunchAtLogin()
        openNearSelection = SettingsManager.getOpenNearSelection()
    }
}

#Preview {
    SettingsUI(appState: AppState())
}
