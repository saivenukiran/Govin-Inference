# Privacy

Govin Inference runs on your own computer. Your chats, prompts and documents stay on that computer (or on a server you
yourself choose to connect to). They are never sent to the publisher.

## What the software contacts

| What | When | Why |
|---|---|---|
| Hugging Face | when you search for or download a model | to list and fetch model files |
| NVIDIA (`developer.download.nvidia.com`) | the first time a model needs NVIDIA's cuBLAS library, on Windows | to fetch that library once (about 0.8 GB) |
| Microsoft (`go.microsoft.com`) | when you install the Windows app, only if WebView2 is missing | to fetch Microsoft's WebView2 runtime |
| Servers you configure yourself | only if you add them | for example another engine you run |

The program does not check for updates. Windows' own web view (WebView2) may make its own background connections to
Microsoft; that is part of Windows and is not controlled by this program.

## Usage statistics

None. This release has no telemetry address configured, so nothing is sent and there is nothing to turn on. No account,
sign-in or licence key is used.

## What is stored, and where

- Settings, connection profiles and chat history are kept on your computer only.
- Models you download are stored on your own disk, in a folder you can change. Remove them any time on the Models
  screen.
- The desktop app writes a log file on your computer. It is not sent anywhere. Do not share the access token that
  Settings > Local API shows.

## Contact

Bolla Sai Venu Kiran: https://www.linkedin.com/in/saivenukiran
