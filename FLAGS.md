# Command-line options (`govin`, release 0.4.1-rc.1)

Taken from `govin --help` of this release and run on the release build. Only what was checked is listed;
anything not listed here was not checked for this release.

| Command | What it does |
|---|---|
| `govin serve` | start the local server (OpenAI-compatible `/v1`) |
| `govin pull <model>` | download a model |
| `govin list` | list models (downloaded and available) |
| `govin rm <model>` | remove a downloaded model |
| `govin cuda-pack status` / `install` / `path` | inspect or install NVIDIA's cuBLAS libraries (needed only by some models) |
| `govin profile detect` | show the detected graphics card |
| `govin version`, `--version`, `--help` | version / usage |

## `govin serve` options

| Option | Meaning |
|---|---|
| `--model <name or path>` | model to serve (for example `llama3.1:8b`, or a path to a `.gguf` file) |
| `--port <port>` | HTTP port (default 8080) |
| `--mode <auto, gpu or cpu>` | `auto` (default) uses the GPU and falls back to the CPU; `gpu` stops with a message if the GPU cannot be used |
| `--profile consumer` | the setting for this release (one user at a time); it is the default |
| `--model-dir <path>` | where models are stored |
| `--log-json` | logs as JSON on stderr |
| `--serve-ui <path>` | serve the web console from this folder at `/` (the desktop app does this for you) |

The server listens on this PC only (127.0.0.1) unless you change its address, and its API asks for an access token.
This release does not send usage statistics.
