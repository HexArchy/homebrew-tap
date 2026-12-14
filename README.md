# Homebrew tap for Hex Launcher

Unofficial-style personal tap for [Hex Launcher](https://github.com/HexArchy/hex-launcher), a calm, console-style home screen for the games of all your launchers.

```sh
brew install --cask hexarchy/tap/hex-launcher
```

Or add the tap first:

```sh
brew tap hexarchy/tap
brew install --cask hex-launcher
```

- Apple Silicon and Intel, macOS 11 or newer. The app is signed and notarized.
- Hex Launcher updates itself, so `brew upgrade` is optional; the cask is marked `auto_updates`. Use `brew upgrade --cask --greedy hex-launcher` to update through Homebrew anyway.
- Remove with `brew uninstall --cask hex-launcher` (add `--zap` to delete settings and caches too).

The cask is bumped by the maintainer after each release of the main repository. The launcher itself is distributed under its own license (see the main repository).