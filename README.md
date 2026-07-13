# homebrew-polylogue

Homebrew tap for [Polylogue](https://github.com/Sinity/polylogue) — a local
archive for AI coding/chat sessions.

```
brew tap sinity/polylogue
brew install polylogue
```

Status: early tap; the formula installs from PyPI into a bundled virtualenv.
Not yet CI-tested on macOS — please open an issue if it misbehaves.
Alternatives: `pipx install polylogue`, `uv tool install polylogue`, or the
Nix flake in the main repo.
