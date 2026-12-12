# GrammifyAI

[![Latest Release](https://img.shields.io/github/v/release/harentius/GrammifyAI?include_prereleases&label=release&color=blue)](https://github.com/harentius/GrammifyAI/releases)
[![Downloads](https://img.shields.io/github/downloads/harentius/GrammifyAI/total?color=success)](https://github.com/harentius/GrammifyAI/releases)
[![Platform](https://img.shields.io/badge/platform-macOS%2014.5%2B-lightgrey)](https://github.com/harentius/GrammifyAI/releases)
[![License: MIT](https://img.shields.io/badge/license-MIT-green.svg)](LICENSE)

**Minimalist, native macOS menu bar grammar checker and writing assistant that works in any app, any language, and with any OpenAI-compatible or local LLM.**

Select text anywhere on macOS, press `⌘ + U`, review the word-level diff and categorized grammar mistakes in a floating popup, and press `↩` (Enter) to replace the text directly in your active app.

<p align="center">
  <img width="800" alt="GrammifyAI Workflow Demo" src="docs/images/demo.gif" />
</p>

GrammifyAI uses **your own LLM API key** (or a local model via **Ollama** / **LM Studio**). There are no subscriptions, quotas, or middleman servers—your text goes directly from your Mac to your chosen LLM endpoint.

---

## Why GrammifyAI?

| Capability | GrammifyAI | Grammarly / SaaS Tools | ChatGPT / Web UI |
| :--- | :--- | :--- | :--- |
| **System-wide workflow** | `⌘ + U` → `↩` replaces text in-place | Browser extension / heavy desktop agent | Manual copy, switch window, paste |
| **Visual word-level diff** | Color-coded additions & deletions before applying | Single-error underlines or blind rewrite | Plain text output without diff |
| **Custom writing prompts** | Tailor tone & strictness while keeping diffs & analytics intact | Fixed presets only | Re-type prompt every session |
| **Error category analytics** | Tracks recurring grammar blind spots over time + CSV export | Basic weekly email summaries | None |
| **Multilingual & language learning** | Any language + dedicated **German** & **English** grammar categories | Primarily English-focused | Manual prompting required |
| **Pricing & privacy** | **Free & Open Source** (BYOK or 100% offline with Ollama) | \$12–\$30/month subscription | \$20/month or cloud-only |

---

## Features

* **Works Everywhere (Native, Web, Electron & Canvas Apps):** Uses a two-tier Accessibility API + smart clipboard fallback to work seamlessly across native macOS apps, browsers, Electron apps (**VS Code**, **Slack**, **Notion**), and canvas-rendered editors like **Google Docs**.
* **Word-Level Visual Diff & Error Badges:** Inspect exact additions (green) and deletions (red strikethrough) alongside classified error badges (hover any badge to see the exact `"original" → "corrected"` fragment).
* **One-Key Direct Replace (`↩`):** Press `↩` (Enter) in the suggestion popup to immediately replace the selected text in the source application, or `⎋` (Escape) to dismiss. Suggestions are also automatically copied to your clipboard.
* **Floating Popup Near Selection:** Optionally anchor a compact, auto-sized suggestion popup right next to your selected text.
* **Custom Writing Prompts:** Customize how the LLM edits your writing (e.g., fix grammar only while keeping casual Slack tone, polish into concise business prose, or enforce idiomatic target-language phrasing) while JSON formatting and error classification stay protected automatically.
* **Writing Statistics & Error Classification:** Automatically detects the language of your text, classifies mistakes into universal and language-specific grammar categories, and charts your error rate trends over time.
* **Any OpenAI-Compatible or Local LLM:** Defaults to OpenAI (`gpt-4o-mini`), or point it to **Ollama**, **LM Studio** (no API key required for local endpoints), **Groq**, **OpenRouter**, or any OpenAI-compatible endpoint.
* **Native Menu Bar App:** Built with SwiftUI with a native macOS menu (`Settings…` via `⌘,`, `Statistics…`, **Launch at Login**, and built-in updates via **Check for Updates…**).

<p align="center">
  <img width="450" alt="Suggestion Diff View" src="docs/images/suggestion.png" />
  &nbsp;&nbsp;
  <img width="340" alt="Settings Window" src="docs/images/settings.png" />
</p>

<details>
<summary><strong>Example Custom Prompts you can paste into Settings</strong></summary>

* **Grammar & Typos Only (Preserve Casual Tone):**
  > `Detect the language of the provided text and fix only clear grammar, spelling, and punctuation mistakes. Keep my original casual tone, word choices, and sentence structure intact.`
* **Concise Professional Polish:**
  > `Detect the language of the provided text, fix grammar mistakes, and tighten wordy phrasing so it reads clearly, naturally, and concisely in a professional setting.`
* **Strict Native Idioms (Language Learning):**
  > `Detect the language of the provided text, correct all grammar mistakes, and replace unnatural or literal translations with phrasing a native speaker would naturally write.`

</details>

---

## Writing Statistics & Language Learning Analytics

Unlike tools that silently fix your typos without helping you improve, GrammifyAI records your mistake categories locally so you can spot and eliminate recurring grammar habits over time:

* **Universal Categories:** `SYN` (Syntax), `VOC` (Vocabulary), `PREP` (Prepositions), `IDM` (Idiomatics), `REG` (Register), `ORT` (Orthography)
* **German-Specific Categories:** `CAS` (Case: Dativ/Akkusativ/Genitiv), `GEN` (Genus: der/die/das), `V-POS` (Verb Position: V2 vs. subordinate clause), `ADJ` (Adjective Endings)
* **English-Specific Categories:** `ART` (Articles: a/an/the), `TNS` (Tenses), `ASP` (Aspect: simple vs. progressive)

Filter your error rates by language, time period (Daily, Weekly, Monthly, Yearly), or specific error type, and export your full correction history to **CSV** for custom review or flashcards.

<p align="center">
  <img width="720" alt="Writing Statistics Demo" src="docs/images/statistics-demo.gif" />
</p>

---

## Supported LLM Providers

You can use any OpenAI-compatible `/chat/completions` endpoint in **Settings**:

| Provider | API URL | Example Model Name | Notes |
| :--- | :--- | :--- | :--- |
| **OpenAI** *(Default)* | `https://api.openai.com/v1` | `gpt-4o-mini` | Fast, accurate, fractions of a cent per day |
| **Ollama** *(Local / Offline)* | `http://localhost:11434/v1` | `llama3.1:8b` / `qwen2.5:14b` | 100% private & free on Apple Silicon (no API key needed) |
| **LM Studio** *(Local)* | `http://localhost:1234/v1` | `local-model` | Run any local GGUF/MLX model (no API key needed) |
| **Groq** | `https://api.groq.com/openai/v1` | `llama-3.3-70b-versatile` | Near-instant inference |
| **OpenRouter** | `https://openrouter.ai/api/v1` | `anthropic/claude-3.5-haiku` | Access 100+ models with one key |

---

## Installation

> **Requirements:** macOS 14.5 (Sonoma) or later.

1.  Download the latest [release](https://github.com/harentius/GrammifyAI/releases) and move **GrammifyAI.app** to your **Applications** folder.
2.  Right-click the GrammifyAI app and select **Open** to bypass the initial Gatekeeper check. Grant permission to open it if prompted.
    * *Note:* If the app is blocked, go to **System Settings > Privacy & Security** and allow the app to open.
    <img width="500" alt="open-app" src="https://github.com/user-attachments/assets/2d495b93-0f91-4e36-8163-5bf2b295d43e" />  
3.  **Grant Accessibility permissions:** On first launch, macOS will automatically prompt you to grant Accessibility access. Click **Open System Settings** in the prompt (or click the warning item in the GrammifyAI menu bar menu) and toggle **GrammifyAI** on in **System Settings > Privacy & Security > Accessibility**.  
    <img width="500" alt="accessibility" src="https://github.com/user-attachments/assets/ca8d366c-7685-4da6-a108-4b805bc66e77" />
4.  Click the GrammifyAI menu bar icon and select **Settings…** (`⌘ + ,`):
    * Enter your **API Key** *(optional when using a local `localhost` endpoint such as Ollama or LM Studio)*.
    * *(Optional)* Customize the **API URL** (default: `https://api.openai.com/v1`), **Model** (default: `gpt-4o-mini`), **Prompt**, keyboard shortcut, **Launch at Login**, or **Open suggestion near selected text**, and click **Test Connection** to verify your setup.

## Updating the App

1.  Click the GrammifyAI menu bar icon and select **Check for Updates…** to install updates in-app, or download the latest release manually from GitHub.
2.  GrammifyAI signs releases with a persistent certificate so your macOS Accessibility permission is preserved across updates. If macOS ever requires re-authorization after a manual install, GrammifyAI automatically resets the stale entry and prompts you to toggle it back on.

---

## Usage

1.  Select the text you want to improve in any application.
2.  Press `⌘ + U` (or your custom shortcut).
3.  Review the suggested correction and error category badges in the diff view.
4.  Press `↩` (Enter) to replace the selected text directly in the source app, or press `⎋` (Escape) to dismiss (the suggestion is also copied to your clipboard automatically for manual `⌘ + V` pasting).
5.  *(Optional)* Open **Statistics…** from the menu bar to track your writing accuracy and most common error categories across languages over time, or export your history to CSV.

### Known Successful Use Cases
Used daily in *Google Docs*, *VS Code*, *Slack*, *Chrome*, *Notion*, *Messenger*, *Mail*, *Notes*, and standard web forms.

### Known Limitations
* Since it uses an LLM, suggestions for sensitive or nuanced topics may occasionally alter the original meaning.

### Screen Recording

https://github.com/user-attachments/assets/0ce6d724-68ee-4fa7-a468-54584888e801

---

## Building from Source

Open `GrammifyAI.xcodeproj` in Xcode and press `⌘ + R`, or build from the terminal:

```bash
xcodebuild -scheme GrammifyAI -configuration Release build
```

---

## Appendix

### 1. Motivation
I am currently learning German, which I find challenging. My thinking patterns differ from those of native speakers, and I wanted a way to receive immediate feedback on my writing without friction.

I built this tool to get quick, one-shortcut corrections without needing to engage in long conversations with ChatGPT or switch windows, and to track recurring grammar mistakes (such as German articles, cases, and verb positions) over time. While tools like Grammarly are great, they primarily support English, and their AI subscriptions can be expensive compared to using your own API key with modern LLMs.

### 2. Privacy & Security
Your API key is used **solely** to connect with the specified host (default: OpenAI) to provide functionality. It is not shared with anyone else.
* **API Key Storage:** Stored locally on your device encrypted with AES-GCM (`CryptoKit`) in `~/Library/Application Support/harentius.GrammifyAI/credentials.enc`.
* **Correction History & Statistics:** Stored strictly locally on your Mac (`~/Library/Application Support/harentius.GrammifyAI/GrammifyAI.store`) and can be cleared at any time from **Statistics > Clear History…**.
* Feel free to review the code and build the app yourself if you have any security concerns! ;)
