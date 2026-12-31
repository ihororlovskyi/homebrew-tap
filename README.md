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

For MovaSwitch:

```sh
brew trust --cask ihororlovskyi/tap/mova-switch
brew install --cask ihororlovskyi/tap/mova-switch
```

For Batuta Bridge, a command-line tool:

```sh
brew trust --formula ihororlovskyi/tap/batuta-bridge
brew install ihororlovskyi/tap/batuta-bridge
```

An older `session-bridge` installed with `npm link` can stay: the first copy in `PATH` runs. Only when its Node.js
is from Homebrew do both copies want the same `bin/sb`: `brew install` then stops at the link step, and the
old command keeps working. To switch, run `npm rm -g session-bridge` and `brew link batuta-bridge`; to go back,
run `brew unlink batuta-bridge` and `npm link` in the clone.

## Formulae

- [`batuta-bridge`](Formula/batuta-bridge.rb): reads and prompts local Claude Code and Codex sessions. Command: `batuta-bridge`; `sb` and `session-bridge` are the names from 0.0.1.

## Casks

- [`minimon`](Casks/minimon.rb): menu bar monitor for CPU, GPU, and RAM on Apple Silicon Macs. Replaces `sysbar`.
- [`chytanka`](Casks/chytanka.rb): menu bar app that reads the selected text aloud in Ukrainian.
- [`mova-switch`](Casks/mova-switch.rb): menu bar app that fixes words typed in the wrong English or Ukrainian layout.

## Releases

The `minimon` cask is updated by the
[Minimon release workflow](https://github.com/ihororlovskyi/minimon/blob/main/.github/workflows/release.yml).
The `chytanka` and `mova-switch` casks and the `batuta-bridge` formula are updated manually.
