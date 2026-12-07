# Duzz Mesh setup (for coding agents)

You are setting up Duzz Mesh for the user: a local MCP server that lets you drive iOS simulators on this Mac (Android emulators need a free Duzz account: `duzz-mesh link`). Follow these steps in order. Keep the user's messages short. Ask before any step that downloads gigabytes or needs their password.

## 1. Check the Mac

Run `uname -m` and `xcode-select -p`. Mesh needs `arm64` (Apple silicon) and Xcode. If Xcode is missing, tell the user to install it from the App Store and stop.

## 2. Install

```
brew install duzz-ai/mesh/duzz-mesh
```

If `brew` is missing, tell the user to install Homebrew from https://brew.sh and stop.
If Duzz Mesh is already installed, run `brew upgrade duzz-ai/mesh/duzz-mesh` instead (not `brew reinstall`).

## 3. Check what's missing

```
duzz-mesh setup
```

It prints a checklist. Each `✗` line has a `fix:` command. Run each fix yourself, one at a time, then run `duzz-mesh setup` again until every line is `✓`.
- If a fix uses `sudo`, ask the user to run it in their own terminal (it needs their password).
- If a fix says it downloads several GB (the iOS runtime), tell the user the size and ask first.

## 4. Connect Mesh to this agent

First check if you already have it (Claude Code: `claude mcp get mesh`; Cursor: a `mesh` entry in `~/.cursor/mcp.json`). If you do, skip this step, and ignore `setup`'s lines about other agents.

At the end, `duzz-mesh setup` prints the command for each agent on this Mac ("Add it yourself any time"). Run the one for the agent you are:
- Claude Code: `claude mcp add --scope user mesh -- duzz-mesh mcp` (use the full path `setup` printed)
- Cursor: add the `mesh` entry it prints to `~/.cursor/mcp.json`
- Codex: `codex mcp add mesh -- duzz-mesh mcp`

## 5. Confirm and hand over

Run `duzz-mesh status` and tell the user, in two or three lines:
- which devices are ready,
- that they can watch them live at http://127.0.0.1:47180/,
- that the Mesh tools load in a new session (Claude Code: start a new chat; Cursor: reload MCP in settings if the tools don't show).

Then offer: "Want me to build and run your app on the simulator?"

## Using Mesh

The tools: `devices`, `acquire`, `install`, `launch`, `look`, `act`, `logs`, `watch`, `release`. Release a device when you're done with it.
