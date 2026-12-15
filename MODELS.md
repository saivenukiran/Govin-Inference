# Models

Govin Inference loads models in the common `.gguf` format. Download one on the **Models** screen
(or `govin pull <name>` on the command line), or load a `.gguf` file you already have from a folder.

## Model families the engine can load

The engine can read the `.gguf` files of many families (for example Llama, Qwen, Gemma, Mistral, Phi, DeepSeek).
Only the five models in the table below were checked for this release; other families and sizes may work or may not.
Not every size fits in your graphics card's memory; the Models screen shows what fits.

## Checked for this release candidate

Each model below was loaded from a `.gguf` file with this release's signed engine on an NVIDIA RTX 5070 Ti (16 GB).
It was asked to finish "The capital of France is" and a chat question about it.

| Model | Result |
|---|---|
| Qwen2.5 0.5B Instruct (Q4_K_M) | works: loaded in 5 s, answered correctly |
| Llama 3.2 1B Instruct (Q4_K_M) | works: loaded in 4 s, answered correctly |
| Llama 3.2 3B Instruct (Q4_K_M) | works: loaded in 4 s, answered correctly |
| Qwen3.5 4B (Q4_K_M) | works: loaded in 4 s, answered correctly (it shows its thinking text separately; give it room, at least a few hundred tokens) |
| Llama 3.1 8B Instruct (Q4_K_M) | works for chat: loaded in 4 s, chat answered correctly (its plain text-completion of that one sentence is not a good test for this model; the same text came from a second engine) |

Other families and sizes were not part of this check. Models have their own licences:
see `MODEL_LICENSES.md`.

## Experimental, off by default

One newer model family is included as an experimental option that is switched off. It was not checked for this release.

## Memory

A 16 GB card is recommended. By default the engine reserves most of the card's memory for its working buffers, so the
memory shown for a small model is much larger than the model itself.
