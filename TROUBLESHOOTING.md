# Troubleshooting

| What you see | What to do |
|---|---|
| Windows says "Windows protected your PC" or "unknown publisher" | The files are signed with a self-signed certificate, which Windows does not trust by default. Check the file against `SHA256SUMS` and the certificate against `CERTIFICATE.md`, then choose "More info", "Run anyway" if they match. |
| The installer asks to download WebView2 | The desktop app needs Microsoft's WebView2 runtime (already on Windows 11). The installer fetches it from Microsoft if it is missing. |
| The engine does not start; a message about `VCRUNTIME140` or `MSVCP140` | Use the installer (`setup.exe` or `.msi`): it includes the Microsoft Visual C++ runtime files. If you run `-engine.exe` by itself, install the Microsoft Visual C++ 2015-2022 x64 runtime first. |
| "No model loaded" | Open Models and load one, or finish the first-run screen. |
| The card is not detected | Use an NVIDIA RTX 50 series card and driver 570 or newer. Other cards are not covered by this release. |
| A model will not load or runs out of video memory | Pick a smaller model or a smaller quantisation, or set GPU memory mode to Light in Settings. A 16 GB card is recommended. |
| A "thinking" model answers with an empty message | Such models spend part of the answer on reasoning that is shown separately; give the answer more room (a higher token limit). |
| First use of some models downloads about 0.8 GB | The NVIDIA math library is fetched once the first time a model needs it on Windows. Models that do not need it (most plain text models) do not trigger it. |
| Linux: `GLIBC_2.39 not found` | The Linux download needs glibc 2.39 or newer (Ubuntu 24.04 or newer, Debian 13, Fedora 40 or newer). |
| Windows Defender or another scanner flags the download | Self-signed, unknown-publisher files are sometimes held back. Check the hash against `SHA256SUMS` before you allow it. |
