# Govin Inference 0.4.1-rc.1 (release candidate), 2026-12-15

First public release candidate. Free to download, install and use; no licence key, account or sign-in.
Proprietary software, see [LEGAL_NOTICE.md](LEGAL_NOTICE.md).

## What is in it

- Windows desktop app: first-run model picker, Overview, Chat, Knowledge, Images, Models, Performance, Benchmark, Compare,
  Agents and Settings (see [FEATURES.md](FEATURES.md)).
- Local OpenAI-compatible server and the engine alone, for Windows (`-engine.exe`) and Linux (`.tar.gz`).
- Windows installers: `setup.exe` and `.msi`. They include the Microsoft Visual C++ runtime files the engine needs.

| File | What |
|---|---|
| `govin-inference-0.4.1-rc.1-rtx50-windows-x64-setup.exe` | Windows installer (main download) |
| `govin-inference-0.4.1-rc.1-rtx50-windows-x64.msi` | Windows installer package; Windows lists it as version 0.4.1 |
| `govin-inference-0.4.1-rc.1-rtx50-windows-x64-engine.exe` | engine alone, Windows |
| `govin-inference-0.4.1-rc.1-rtx50-linux-x64.tar.gz` + `.sig` | engine alone, Linux |
| `SHA256SUMS` | file hashes; certificate details in `CERTIFICATE.md` |

## Requirements

- NVIDIA RTX 50 series graphics card, driver 570 or newer. A 16 GB card is recommended.
- Windows 11 64-bit (desktop app and engine), or 64-bit Linux with glibc 2.39 or newer (engine alone).

## First run

Start the app, look at the card it found, pick a model that fits, load it and chat. Or skip the first-run screen and use
the Models screen later.

## What was checked, and on what

All checks used one machine: Windows 11, NVIDIA RTX 5070 Ti (16 GB), driver 621.24. See the table in
[MODELS.md](MODELS.md) for the five models loaded and answered with this release's signed engine. The signed installer
was installed on a PC, every screen of the app was opened, a model was loaded and a chat answered, and the installed
program's network connections were listed. The Linux engine was checked on Ubuntu 26.04 under Windows (WSL2), not on a
separate Linux PC.

## Known limits

| Limit | Detail |
|---|---|
| Self-signed | The files are signed with a self-signed certificate, so Windows shows an "unknown publisher" / SmartScreen warning. Check hashes and the certificate fingerprint first. |
| One GPU generation | Built for RTX 50 series only. RTX 30 and 40 builds are planned and untested. |
| Measured on one card | Everything above was checked on one RTX 5070 Ti only. |
| Linux | Needs glibc 2.39 or newer (Ubuntu 24.04 or newer, Debian 13, Fedora 40 or newer). Checked on Ubuntu 26.04 under WSL2 only. |
| Model memory | A 16 GB card is recommended. Large models and long contexts may not fit smaller cards. |
| NVIDIA library | Some models make the engine download NVIDIA's cuBLAS library once (about 0.8 GB). Most plain text models do not. |
| Windows version number | Windows lists the MSI as 0.4.1 (Windows cannot show the "-rc.1" part). The app and engine show 0.4.1-rc.1. |
| Uninstall | Uninstalling removes the program, its shortcuts and its Windows entry. It leaves your chats and settings and the downloaded NVIDIA library; delete those by hand if you want them gone. |
| WebView2 | Windows' web view makes its own connections to Microsoft; that is part of Windows. |
| Thinking models | Models that show their reasoning (for example Qwen3.5) need room; give them a few hundred tokens or more. |
| Llama 3.1 8B | Plain text completion of the one-line test was poor, as it was with a second engine; chat answered correctly. |
| Experimental model family | One newer family is included but switched off, and was not checked. |
| Not in this release | Accounts, teams, administrator pages, enterprise features, other GPU vendors. |

## Build information

Windows engine and installers were built from the project's source of 2026-12-15 with Rust 1.98.0; the Linux
engine was built on Ubuntu 26.04 with Rust 1.100.1. Both with CUDA 12.8.
