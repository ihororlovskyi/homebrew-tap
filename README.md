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

The formula also installs `sb` and `session-bridge`, the names from 0.0.1, so it conflicts with `ast-bro`, which has
its own `sb`. An older copy installed with `npm link` depends on `npm prefix -g` and `brew --prefix`:

1. Different folders: both copies work, and the first one in `PATH` runs.
1. The same folder: `brew install` stops at the link step and the old command keeps working. To switch, run
   `npm rm -g session-bridge` and `brew link batuta-bridge`; to go back, run `brew unlink batuta-bridge` and
   `npm link` in the clone.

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
