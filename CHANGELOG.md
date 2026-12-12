# Changelog

## 0.18.0

* Allow empty API keys when using local LLM endpoints (such as Ollama or LM Studio on localhost)
* Add 'Test Connection' button in Settings to verify API URL, key, model, and prompt configuration inline
* Normalize custom API URLs automatically (defaulting bare hosts to /v1/chat/completions, upgrading Groq and OpenRouter base paths, and avoiding duplicate /chat/completions suffixes)
* Automatically retry LLM requests when a provider or reasoning model rejects JSON response_format or custom temperature parameters
* Distinguish unchanged checks ('Perfect — no errors found') from error-free stylistic or custom-prompt rewrites ('Updated — no grammar errors') and wrap input text in delimiters to prevent prompt injection

## 0.17.0

* Add custom prompt editor in Settings with a 'Customized' badge and 'Reset to Default' button while keeping JSON output formatting and error categorization protected
* Preserve user-edited prompts across app updates while automatically refreshing unedited default prompts
* Move correction history item count and 'Clear History…' management from Settings to the Statistics window

## 0.16.0

* Move Settings into a dedicated popup window with grouped sections, aligned input fields, and Cancel (⎋) / Save (↩) actions
* Switch the menu bar dropdown to a native macOS menu with version header, keyboard shortcuts (⌘, for Settings and ⌘Q for Quit), and actionable setup warnings

## 0.15.0

* Support text selection and in-place replacement in Electron, web, and canvas applications (such as VS Code and Google Docs) using a two-tier Accessibility API + ⌘ + C clipboard fallback with automatic clipboard restoration
* Detect VS Code empty-selection copies so triggering the shortcut without selected text reports an error instead of copying the entire line
* Improve suggestion window dismissal and focus restoration timing when applying or dismissing corrections

## 0.14.0

* Add Apply (↩) action to replace selected text directly in the source application (via Accessibility API with automatic ⌘ + V fallback)
* Add Dismiss (⎋) action and Escape key support to close the suggestion popup and return focus to the source application
* Sign releases with a persistent code-signing certificate and store the API key encrypted with AES-GCM in Application Support to prevent repeated macOS Keychain and Accessibility password prompts across updates and rebuilds

## 0.13.1

* Word-level diff rendering in the suggestion window for cleaner, more readable corrections
* Display detected error category badges with hover tooltips (or a 'no errors found' badge) in the suggestion popup
* Improved Statistics view: error-free vs. with-errors summary breakdown, descriptive chart legends, calendar-aligned X-axis labels, steppers for period filters, full text in CSV export, and a Clear History action
* Prevent duplicate Suggestion and Statistics windows by using single-instance Window scenes
* Improved LLM integration: separate system and user messages, request structured JSON output with low temperature (0.1), and support custom API URLs without forcing port 443
* Fix CI release pipeline handling of release notes and remote tag checks

## 0.12.0

* Added setting to open the suggestion window next to the selected text with automatic content-fitted window resizing

## 0.11.1

* Fixed: Store statistics database in an app-specific Application Support directory (`~/Library/Application Support/harentius.GrammifyAI/GrammifyAI.store`) with automatic migration from `default.store` to prevent data loss

## 0.11.0

* Store API key securely in macOS Keychain with automatic migration from `UserDefaults`

## 0.10.0

* Automatically prompt for Accessibility permission on launch and reset stale TCC entries after app updates
* Added quick-action buttons to request Accessibility permission or open System Settings directly
* Live-poll Accessibility permission status so the UI updates immediately once enabled

## 0.9.0

* Fixed: Statistics calculation, trend line rendering, date bucketing, and LLM error classification parsing
* Fixed: Prevent duplicate history records and synchronize SwiftData context across windows

## 0.8.6

* Fixed: Migrate statistics when update the version

## 0.8.5

* Fixed: Error state not refreshing after access attempt to inaccessible element.

## 0.8.4

* Fix clear history button color
* Add updates system


## 0.8.3

* Calculate statistics using relative value

## 0.8.2

* Improve reading of release notes

## 0.8.1

* Fix a bug with displaying a window
* CI release is marked as "Pre-release" by default

## 0.7.2

* Fix a bug with history cleaning

## 0.7.1

* Fix autorelease

## 0.7.0

* Add statistics
* Improved build system
* Experiment with agentic workflows

## 0.6.1

* GrammifyAI can now be set to launch automatically on startup

## 0.6.0

* Replaced 3rd Party OpenAI client with own LLM Client implementation

This reduced the package size, and most importantly, improved error handling, which led to the next improved point:

* Improved error handling and display debug information when unable to connect to the LLM

## 0.5.0

* Fix Model Saving
* Update LLM client

## 0.4.0

* Simplified custom model URL configuration

## 0.3.0

* Added ability to use any LLM API via REST API

At the beginning it was limited only by OpenAI API

## 0.2.1

* Display version number

## 0.2.0

* Better visualize string differences

## 0.1.0

* Fix the Accessibility API for the release build.

## 0.0.1

Initial Release
