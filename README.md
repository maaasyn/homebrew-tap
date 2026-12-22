# Homebrew Tap

Homebrew packages maintained by maaasyn.

## pi

[Pi](https://pi.dev/) — AI agent toolkit, installed as a pure platform binary
from the [upstream GitHub releases](https://github.com/earendil-works/pi/releases)
(no Node.js or npm required).

```sh
brew install maaasyn/tap/pi
```

A daily GitHub Actions workflow (`bump-pi`) tracks the latest upstream release
and keeps the formula's version and checksums current, so `brew upgrade` always
delivers the newest binary.

## tuible

[tuible](https://crates.io/crates/tuible) — keyboard-driven SQLite and DynamoDB
client for terminals and agents.

```sh
brew install maaasyn/tap/tuible
```

The formula builds the published crates.io source release, avoiding
architecture-specific binary assets.