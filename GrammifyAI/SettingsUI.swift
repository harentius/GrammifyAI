import SwiftUI
import KeyboardShortcuts

struct SettingsUI: View {
    @ObservedObject var appState: AppState
    @Environment(\.dismiss) private var dismiss
    @State private var apiUrl: String = SettingsManager.getAIUrl()
    @State private var model: String = SettingsManager.getAIModel()
    @State private var openAIKey: String = SettingsManager.getAIApiToken()
    @State private var prompt: String = SettingsManager.getAIPrompt()
    @State private var launchAtLogin: Bool = SettingsManager.getLaunchAtLogin()
    @State private var openNearSelection: Bool = SettingsManager.getOpenNearSelection()

    private var isPromptCustomized: Bool {
        let trimmed = prompt.trimmingCharacters(in: .whitespacesAndNewlines)
        return !trimmed.isEmpty && trimmed != SettingsManager.defaultAIPrompt
    }

    private var canResetPrompt: Bool {
        prompt != SettingsManager.defaultAIPrompt
    }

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

            GroupBox {
                VStack(alignment: .leading, spacing: 8) {
                    TextEditor(text: $prompt)
                        .font(.body)
                        .autocorrectionDisabled(true)
                        .scrollContentBackground(.hidden)
                        .padding(6)
                        .frame(height: 88)
                        .background(
                            RoundedRectangle(cornerRadius: 6)
                                .fill(Color(nsColor: .textBackgroundColor))
                        )
                        .overlay(
                            RoundedRectangle(cornerRadius: 6)
                                .stroke(Color(nsColor: .separatorColor), lineWidth: 1)
                        )

                    HStack(alignment: .center, spacing: 8) {
                        Text("Response format and error categories are managed automatically.")
                            .font(.caption)
                            .foregroundStyle(.secondary)

                        Spacer()

                        Button("Reset to Default") {
                            prompt = SettingsManager.defaultAIPrompt
                        }
                        .controlSize(.small)
                        .disabled(!canResetPrompt)
                    }
                }
                .padding(8)
            } label: {
                HStack(spacing: 6) {
                    Text("Prompt")
                    if isPromptCustomized {
                        Text("Customized")
                            .font(.caption2)
                            .fontWeight(.medium)
                            .padding(.horizontal, 6)
                            .padding(.vertical, 1)
                            .background(Color.accentColor.opacity(0.15))
                            .foregroundStyle(Color.accentColor)
                            .clipShape(Capsule())
                    }
                }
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
                    SettingsManager.setAIPrompt(prompt: prompt)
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
        prompt = SettingsManager.getAIPrompt()
        launchAtLogin = SettingsManager.getLaunchAtLogin()
        openNearSelection = SettingsManager.getOpenNearSelection()
    }
}

#Preview {
    SettingsUI(appState: AppState())
}
