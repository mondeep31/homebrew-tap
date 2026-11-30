# mondeep31/tap

Homebrew formulae for [mbright](https://github.com/mondeep31/mbright), per-monitor brightness control for Apple Silicon Macs.

```bash
brew tap mondeep31/tap
brew trust --formula mondeep31/tap/mbright   # Homebrew 7+ only loads trusted third-party formulae
brew install mbright
mbright install                              # menu bar app, hotkeys, start at login
```

The formula builds from source with Swift (Command Line Tools or Xcode).
