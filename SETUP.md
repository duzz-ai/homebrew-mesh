# Duzz Mesh setup (for coding agents)

You are setting up Duzz Mesh for the user: a local MCP server that lets you drive Android emulators, USB phones and iOS simulators on this Mac. Follow these steps in order. Keep the user's messages short. Ask before any step that downloads gigabytes or needs their password.

## 1. Check the Mac

Run `uname -m`. Mesh needs `arm64` (Apple silicon). Xcode is optional: Android works without it, and iOS simulators need it. Don't check Xcode yourself (`xcode-select -p` prints a Command Line Tools path even when Xcode is missing): `duzz-mesh setup` in step 3 does it.

## 2. Install

```
HOMEBREW_NO_AUTO_UPDATE=1 brew install duzz-ai/mesh/duzz-mesh
```

It downloads about 250 MB and can take several minutes: run it in the background (or with a long timeout) and wait for it to finish.
If `brew` is missing, tell the user to install Homebrew from https://brew.sh and stop.
If Duzz Mesh is already installed, run `HOMEBREW_NO_AUTO_UPDATE=1 brew upgrade duzz-ai/mesh/duzz-mesh` instead (not `brew reinstall`).

## 3. Check what's missing

```
duzz-mesh setup
```

It runs every check at once and prints a checklist: `✓` passes, `✗` blocks setup, `–` is optional (it says which devices it adds). The summary says whether Android and iOS are ready; one of them is enough.
- Run each other `fix:` command yourself, then run `duzz-mesh setup` again.
- If the user wants iOS and the Xcode line says Xcode is missing, tell them to install it from the App Store and open it once, then run `duzz-mesh setup` again.
- Commands that need `sudo` are listed together at the end as one command. Ask the user to run that one command in their own terminal (it needs their password once).
- If a fix says it downloads several GB (the iOS runtime), tell the user the size and ask first.

## 4. Connect Mesh to this agent

First check if you already have it (Claude Code: `claude mcp get mesh`; Grok Build: a `mesh` entry in `~/.cursor/mcp.json`). If you do, skip this step, and ignore `setup`'s lines about other agents.

At the end, `duzz-mesh setup` prints the command for each agent on this Mac ("Add it yourself any time"). Run the one for the agent you are:
- Claude Code: `claude mcp add --scope user mesh -- duzz-mesh mcp` (use the full path `setup` printed)
- Grok Build: add the `mesh` entry it prints to `~/.cursor/mcp.json`
- Codex: `codex mcp add mesh -- duzz-mesh mcp`

## 5. Confirm and hand over

Run `duzz-mesh status` and tell the user, in two or three lines:
- which devices are ready (and, if iOS isn't, that installing Xcode adds iOS simulators),
- that they can watch them live at http://127.0.0.1:47180/,
- that Mesh sends anonymous usage stats (never their apps, device names, files or logs), and `duzz-mesh config telemetry off` turns them off (`setup` printed this notice the first time; say it once),
- that the Mesh tools load in a new session (Claude Code: start a new chat; Grok Build: switch `mesh` off and on in Customize if the tools don't show).

Then offer: "Want me to build and run your app on a device?"

## Phones

Mesh uses only the phones the user adds. If `acquire` answers `not_added`, ask the user whether Mesh may use that phone, then run the `duzz-mesh devices add <serial>` it names. After the first phone, it asks whether to use any phone plugged in from now on: pass that question to the user, and run `duzz-mesh config phones auto` only if they say yes. `duzz-mesh devices` lists every phone and whether Mesh uses it.

## Using Mesh

The tools: `devices`, `acquire`, `install`, `launch`, `look`, `act`, `shell`, `logs`, `watch`, `release`. Games (Unity and other engines) have no UI tree: read `look`'s screenshot and tap its x,y. Release a device when you're done with it.
