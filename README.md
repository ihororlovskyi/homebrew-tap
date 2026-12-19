# homebrew-tap

Homebrew tap for [ihororlovskyi](https://github.com/ihororlovskyi) projects.

## Install

```sh
brew tap ihororlovskyi/tap
brew trust --cask ihororlovskyi/tap/minimon
brew install --cask ihororlovskyi/tap/minimon
```

For Chytanka:

```sh
brew trust --cask ihororlovskyi/tap/chytanka
brew install --cask ihororlovskyi/tap/chytanka
```

## Casks

- [`minimon`](Casks/minimon.rb): menu bar monitor for CPU, GPU, and RAM on Apple Silicon Macs. Replaces `sysbar`.
- [`chytanka`](Casks/chytanka.rb): menu bar app that reads the selected text aloud in Ukrainian.

## Releases

The `minimon` cask is updated by the
[Minimon release workflow](https://github.com/ihororlovskyi/minimon/blob/main/.github/workflows/release.yml).
The `chytanka` cask is updated manually.
