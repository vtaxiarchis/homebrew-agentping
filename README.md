# homebrew-agentping

Homebrew tap for [AgentPing](https://github.com/vtaxiarchis/AgentPing), a native
macOS menu bar app that notifies you when a terminal AI agent (Claude Code,
Copilot CLI, OpenCode) is waiting for you.

## Install

```bash
brew tap vtaxiarchis/homebrew-agentping
brew install --cask agentping
```

Then install the CLI hooks so your agents can reach it:

```bash
git clone https://github.com/vtaxiarchis/AgentPing.git
cd AgentPing
./scripts/install-hooks.sh
```

(The cask installs the app; the hooks are per-CLI config files under
`~/.claude`, `~/.copilot`, and `~/.config/opencode`.)

## Notes

- The app is **ad-hoc signed**, so macOS Gatekeeper prompts the first time you
  open it: right-click → **Open**.
- Source and build instructions live in the main
  [AgentPing](https://github.com/vtaxiarchis/AgentPing) repository.
