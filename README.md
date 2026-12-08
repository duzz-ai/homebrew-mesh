# Duzz Mesh

Devices for your coding agent, on your own Macs. Start with one Mac, grow into your own device farm.

**Agent-ready:** an MCP server built for your agent, not a dashboard. Works with Claude Code, Cursor, Codex and any MCP client.

- **Scale:** start on one Mac, add more Macs or the Duzz cloud. Your agent uses the same MCP for all.
- **Efficient:** few tokens per step. Batch actions in one `act`, crashes come in the answer, the UI tree only when asked.
- **Zero setup:** one `brew install`. No Appium or WebDriverAgent to set up.

## Install

Paste into Claude Code or Cursor:

```
Set up Duzz Mesh for me using https://raw.githubusercontent.com/duzz-ai/homebrew-mesh/main/SETUP.md
```

Manual: `brew install duzz-ai/mesh/duzz-mesh && duzz-mesh setup`. Needs an Apple silicon Mac; iOS simulators also need Xcode.

## What's supported

| | Local (your Macs) | Remote (Duzz cloud)¹ |
|---|---|---|
| Real phones (iOS, Android) | ✓ over USB | ✓² |
| iOS simulators (needs Xcode) | ✓ | |
| Android emulators | ✓ | ✓ |
| Pick device model + OS | | ✓ |
| Screen | ✓ | ✓ |
| Live video (H.264) | ✓ **60 fps** | ✓ **60 fps** |
| UI tree | ✓ | ✓ |
| Device log | ✓ | ✓ |
| Audio | | ✓ |
| Session replay | | ✓ |
| Country / residential IP | | ✓ |
| Simulated offline | | ✓ |
| Network traffic recording | | ✓ |

¹ Free Duzz account (`duzz-mesh link`); devices use credits. Linking also lets your Macs reach each other through Duzz, with no network setup.

² We re-sign your IPA for real iPhones, no signing setup needed.

## Grow the mesh

| Where | Command |
|---|---|
| Mac with the devices (e.g. office) | `duzz-mesh share` (prints address + code) |
| Any other Mac | `duzz-mesh join <address> <code>` |
| Optional, both Macs | `duzz-mesh link` (find each other through Duzz) |

## What your agent gets (MCP)

| What | MCP tool |
|---|---|
| Device | `devices`, `acquire` (fresh device), `release` (wiped) |
| Your build | `install`, `launch` |
| Screen | `look` screenshot; `watch` live video (all devices: http://127.0.0.1:47180/) |
| UI tree | `look` with `tree` |
| Actions | `act`: tap, long press, swipe, type, home / back / enter, open URL (deep link), wait |
| Device log | `logs` |
| Crashes | Any app on the device, tagged by app, in the next `look` / `act` |
| Cost | In `devices` / `acquire`: CPU, RAM, disk per device, how many more fit |

**Freestyle mode:** on local devices, your agent can keep driving them the way it does today without Mesh, with `xcrun simctl` and `adb`, alongside the MCP. Mesh doesn't lock it in.

## What stays on your Mac

All under `~/.duzz-mesh`. Nothing goes to Duzz unless you link this Mac.

| What | Kept |
|---|---|
| Session video | While the device is held (35-115 MB/min), deleted on release |
| Device log + session files | While the device is held, deleted on release |
| Session records | Local Postgres database |
| Mesh service logs | `logs/`, until you delete them |

## Use cases

| Use case | Ask your agent |
|---|---|
| Check your change | "Build the app, run it on a simulator, check the new login screen." |
| Reproduce a bug | "Follow these steps, tell me if it crashes, show the logs." |
| Several devices | "Run onboarding on iPhone 17 and iPhone SE and compare." |
| Office device farm | Keep a Mac mini on the mesh; laptops anywhere use its simulators. |
