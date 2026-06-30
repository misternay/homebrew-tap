# misternay/homebrew-tap

Homebrew tap for installing my macOS apps.

## Usage

```bash
brew tap misternay/tap
brew install --cask arise-credit-checker
```

Or as a one-liner:

```bash
brew install --cask misternay/tap/arise-credit-checker
```

## Available casks

| Cask | Description |
|------|-------------|
| [`arise-credit-checker`](https://github.com/misternay/arise-credit-checker) | Native macOS menu bar app to track Arise (LiteLLM) API credit |

> **Note on Gatekeeper:** these apps are **unsigned** (no paid Apple Developer ID).
> Homebrew installs casks with `--no-quarantine`, so they open without the
> "unidentified developer" prompt. If you download manually instead, see each
> project's README for the right-click → Open workaround.
