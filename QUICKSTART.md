# Quickstart (Windows)

1. **Check the download.** `Get-FileHash "<file>" -Algorithm SHA256` must equal the line in `SHA256SUMS`.
   Windows may show "Windows protected your PC" because the certificate is self-signed: choose **More info**,
   then **Run anyway** only after the hash matches.
2. **Install.** Run the setup `.exe` (`govin-inference-0.4.1-rc.1-rtx50-windows-x64-setup.exe`, or the `.msi`), accept the licence, finish. It installs for all users (Windows asks for administrator rights) and adds a Start menu entry; the last page of the setup offers a desktop shortcut (a silent install creates it).
3. **Start Govin Inference.** The app starts its own engine on this PC.
4. **Get a model.** On the first-run screen, pick a recommended model and choose **Get and load** (the download
   contacts the model host), or choose **Skip setup** and open **Models** later: **Get and load** on a recommended
   model, **Pull model** / **Browse models to pull** for others, or **Load from a folder** (enter the folder, choose **Scan**,
   then **Load**) for `.gguf` files you already have. The first time you load a model the app asks for a GPU memory
   mode (Light, Balanced or Maximum); **Balanced** is the recommended one.
5. **Chat.** Open **Chat** and send a message.
6. **Use it from another program (optional).** **Settings > Local API** shows the engine address and an access token;
   send the token as a bearer token to the OpenAI-compatible `/v1` API.

## Script install (optional)

Windows: `powershell -ExecutionPolicy Bypass -File .\install.ps1` downloads the installer, checks its hash and signature, then starts it. Linux: `sh install.sh` does the same for the tarball. Both stop with an error if a check fails.

## Engine alone (command line)

```
govin pull llama3.2:1b
govin serve --model llama3.2:1b --port 8080
```

then open `http://127.0.0.1:8080/` or call `http://127.0.0.1:8080/v1/chat/completions`.
All options: [FLAGS.md](FLAGS.md).

## If something goes wrong

The desktop app writes `%LOCALAPPDATA%\ai.govin.desktop\logs\engine.log`. When you report a problem include the
version (`govin --version`), the GPU, the driver version and that log. Never send the access token.

## Uninstall

Windows **Settings > Apps**. Downloaded models stay on disk until you delete them on the **Models** screen.
