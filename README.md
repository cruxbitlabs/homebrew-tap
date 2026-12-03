# cruxbitlabs/homebrew-tap

Homebrew formulae from Cruxbit Labs.

```
brew install cruxbitlabs/tap/agent-bridge
agent-bridge setup
```

[agent-bridge](https://github.com/cruxbitlabs/agent-bridge) links coding agents across your machines over SSH:
offload builds and tests, sync code, message agents. The install guide:
https://cruxbitlabs.github.io/agent-bridge/docs/install.html

Each formula is written by agent-bridge's `tools/release.sh` for a release, and pins the checksum of that release's
archive, built from its signed tag. Don't edit it here: change the script.
Homebrew updates it (`brew upgrade agent-bridge`).
