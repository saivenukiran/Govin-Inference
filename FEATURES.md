# Features

What you can do with Govin Inference 0.4.1-rc.1. Everything runs on your own computer; your chats, documents and prompts stay on it. Rows marked "opened" were looked at on the installed app but not exercised.

## Desktop app (Windows)

| Screen | What you can do | Checked on the installed app |
|---|---|---|
| First run | Shows your graphics card and video memory, recommends models that fit, and loads one with a click. You can skip it and pick a model later. | opened and skipped |
| Overview | See which model is loaded, how fast it is answering, how busy the card is (use, video memory, temperature, power), and jump to a new chat. | opened; values seen live |
| Chat | Talk to the loaded model. Answers stream in; each reply shows speed, tokens and time to first word. Copy, rate and regenerate answers, attach files and images, set a system prompt and sampling options per chat, use `/` commands. | used: a model answered in the installed app |
| Knowledge | Add documents (PDF, DOCX, Markdown, HTML, JSON, CSV, TXT, up to 10 MB each) and ask the model about them. Files are read and indexed on your computer. Re-index and test what the search finds. | opened (screen shown, not exercised) |
| Images | Create an image from a description or change an image you have, when an image model is loaded. | opened (screen shown, not exercised) |
| Models | Load, unload and download quantised models; see what fits on your card, what is loaded and how much video memory is free. One chat model and one helper model can be loaded at the same time. | opened; models loaded from disk |
| Performance | Live view of throughput, first-word time, how often repeated prompts are reused, and video memory. | opened (screen shown, not exercised) |
| Benchmark | Measure your own machine: throughput at different numbers of simultaneous requests, for the model you choose. | opened (screen shown, not exercised) |
| Compare | Send one prompt to several loaded models and see the answers side by side with what each cost to produce. | opened (screen shown, not exercised) |
| Agents | Copy the connection settings that OpenAI-compatible tools need, then see what each session asked, which tools it called and what you allowed. | opened (screen shown, not exercised) |
| Settings | General (sidebar, density), Appearance (theme, text size, chat font, reduced motion), GPU memory mode (Light, Balanced, Maximum), chat defaults (send key, default model, temperature, system prompt), privacy and data, servers (add other engines, export and import the list), local API, connect a harness, keyboard shortcuts, about. | opened (screen shown, not exercised) |
| Search and shortcuts | `Ctrl+K` opens the command palette; `Ctrl+B` shows or hides the sidebar. | not exercised |
| Privacy, Security, FAQ, Terms | Plain-language pages inside the app. | not exercised |

## Local server

- An OpenAI-compatible API on your own computer (`127.0.0.1`), protected by a local access token. Use it from scripts, editors and other apps.
- The same engine is available alone, without the desktop app, on Windows (`-engine.exe`) and Linux (tar.gz), with a browser interface served locally.

## Privacy

- No account, no sign-in, no licence key.
- No usage statistics are sent: this build has no telemetry address configured.
- The app contacts the internet only for what you ask it to do (searching or downloading a model from Hugging Face), to fetch NVIDIA's math library the first time a model needs it on Windows, and, when installing, to fetch Microsoft's WebView2 runtime if your PC lacks it. It does not check for updates.
- Windows' own web view (WebView2) may make its own background connections to Microsoft; that is part of Windows, not of this program.

## Not in this release

- Accounts, teams, administrator pages and enterprise features.
- RTX 30 and RTX 40 builds (planned, untested). Other GPU vendors.
