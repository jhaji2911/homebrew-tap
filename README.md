# EEntropy Systems Homebrew tap

## inferN

Ask your own documents across your devices with local AI models. Needs a Mac with Apple silicon.

```sh
brew install jhaji2911/tap/infern
open "$(brew --prefix infern)/inferN.app"
```

To list it with your other apps:

```sh
mkdir -p ~/Applications
ln -sfn "$(brew --prefix infern)/inferN.app" ~/Applications/inferN.app
```

Answers come from [Ollama](https://ollama.com). Install it, then run `ollama pull qwen3:4b-instruct`.

Source: [jhaji2911/inferN](https://github.com/jhaji2911/inferN)
