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

The formula also installs `sb` and `session-bridge`, the names from before the first public release, so it conflicts
with `ast-bro`, which has its own `sb`. If you have the internal `session-bridge`, read
[how to move](https://github.com/ihororlovskyi/batuta-bridge#moving-from-session-bridge) first.

For skl, a command-line tool:

```sh
brew trust --formula ihororlovskyi/tap/skl
brew install ihororlovskyi/tap/skl
```

If you have skl from npm, remove it first: `npm rm -g skl-x`.

## Formulae

- [`batuta-bridge`](Formula/batuta-bridge.rb): reads and prompts local Claude Code and Codex sessions. Command: `batuta-bridge`; `sb` and `session-bridge` are its old names.
- [`skl`](Formula/skl.rb): manages skills for Claude Code, Codex, OpenCode and Pi. Command: `skl`; the npm package is `skl-x`.

## Casks

- [`minimon`](Casks/minimon.rb): menu bar monitor for CPU, GPU, and RAM on Apple Silicon Macs. Replaces `sysbar`.
- [`chytanka`](Casks/chytanka.rb): menu bar app that reads the selected text aloud in Ukrainian.
- [`mova-switch`](Casks/mova-switch.rb): menu bar app that fixes words typed in the wrong English or Ukrainian layout.

## Releases

The `minimon` cask is updated by the
[Minimon release workflow](https://github.com/ihororlovskyi/minimon/blob/main/.github/workflows/release.yml).
The `chytanka` and `mova-switch` casks and the `batuta-bridge` and `skl` formulae are updated manually.
