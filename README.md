# Govin Inference

Run large language models on your own NVIDIA GPU, from a desktop app or an OpenAI-compatible local server.

**Release 0.4.1-rc.1 (release candidate, 2026-12-15).** Free to download, install and use; no licence key, account or sign-in. Proprietary software: see [LEGAL_NOTICE.md](LEGAL_NOTICE.md).

**Download:** [the release page](https://github.com/saivenukiran/Govin-Inference/releases/tag/v0.4.1-rc.1) · [release notes](RELEASE_NOTES_0.4.1-rc.1.md)

## Install

**Windows 11:** download `govin-inference-0.4.1-rc.1-rtx50-windows-x64-setup.exe` from the release page, check it (see "Check what you downloaded"), run it. Or let the script do the download and the checks:

```powershell
powershell -ExecutionPolicy Bypass -File .\install.ps1          # add -Silent to install without pages (administrator shell)
```

**Linux (engine alone):**

```sh
sh install.sh                                     # downloads, checks, then installs (sudo for /opt/govin and the service)
sh install.sh --no-service --prefix "$HOME/govin" # or: without root and without a service
```

Both scripts ([install.ps1](install.ps1), [install.sh](install.sh)) download from this release page, stop if the file hash or the signature does not match, and are short enough to read first. Steps for the first run: [QUICKSTART.md](QUICKSTART.md). To uninstall on Windows: Settings > Apps.

## What is in this release

| File | For |
|---|---|
| `govin-inference-0.4.1-rc.1-rtx50-windows-x64-setup.exe` | Windows installer (the main download; installs for all users and asks for administrator rights) |
| `govin-inference-0.4.1-rc.1-rtx50-windows-x64.msi` | Windows installer package (all users), for managed installs |
| `govin-inference-0.4.1-rc.1-rtx50-windows-x64-engine.exe` | the engine alone (command line and local server), Windows |
| `govin-inference-0.4.1-rc.1-rtx50-linux-x64.tar.gz` (+ `.sig`) | the engine alone for Linux (built on Ubuntu 26.04; needs glibc 2.39 or newer) |
| `SHA256SUMS` (release page), [CERTIFICATE.md](CERTIFICATE.md) | how to check what you downloaded |
| [install.ps1](install.ps1), [install.sh](install.sh) | optional: download, check and install in one step (Windows / Linux) |

All files are built for **NVIDIA RTX 50 series** graphics cards. Builds for RTX 30 and 40 series are planned and
untested; other GPUs are not covered by this release.

## Requirements

- NVIDIA RTX 50 series GPU and driver 570 or newer.
- Windows 11 64-bit (the desktop app uses WebView2, present on Windows 11), or Linux x86_64 (glibc 2.39 or newer) for the engine alone. The Windows installers include the Microsoft Visual C++ runtime files.
- Video memory depends on the model you load; the Models screen shows what fits.

## Start

See [QUICKSTART.md](QUICKSTART.md). The desktop app starts its own engine; there is nothing else to run.
Features: [FEATURES.md](FEATURES.md). Command-line options: [FLAGS.md](FLAGS.md). Models: [MODELS.md](MODELS.md).

## Check what you downloaded

Windows files carry an Authenticode signature and Linux files a detached `.sig`, made with a **self-signed**
certificate issued to Bolla Sai Venu Kiran. It is not issued by a public authority, so Windows shows an
"unknown publisher" / SmartScreen warning until you choose to trust it. Compare the file hash with `SHA256SUMS`
and the certificate fingerprint with `CERTIFICATE.md` first.

## Known limits of this release candidate

See the "Known limits" table in the [release notes](RELEASE_NOTES_0.4.1-rc.1.md).

## Contact

Bolla Sai Venu Kiran: https://www.linkedin.com/in/saivenukiran
