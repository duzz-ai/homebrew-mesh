# Duzz Mesh

Devices for your coding agent, on your own Macs. Start with one Mac, grow into your own device farm.

**Agent-ready:** an MCP server built for your agent, not a dashboard. Works with Claude Code, Grok Build, Codex and any MCP client.

- **Scale:** start on one Mac, add more Macs or the Duzz cloud. Your agent uses the same MCP for all.
- **Efficient:** few tokens per step. Mesh structures the device's data (screen, UI tree, device log, crashes) so your agent acts on it directly, and it can batch actions in one `act`.
- **Zero setup:** one `brew install`. No Appium or WebDriverAgent to set up.

## Install

Paste into Claude Code or Grok Build:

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

¹ Free Duzz account (`duzz-mesh cloud link`); devices use credits. Linking also lets your Macs reach each other through Duzz, with no network setup.

² We re-sign your IPA for real iPhones, no signing setup needed.

## Grow the mesh

| Step | How you scale | |
|---|---|---|
| 1. Start now | Simulators and emulators on your Mac | A 36 GB Mac runs about 4–5 iOS simulators (~5.5 GB RAM each) |
| 2. Add phones | Plug in iPhones and Android phones over USB, then `duzz-mesh devices add <serial>` | Mesh uses only the phones you add (or any, with `duzz-mesh config phones auto`) |
| 3. Add a Mac | Another Mac becomes your farm, and yours is only a client | Less RAM and CPU on your side. Reach it on your network, or from home and anywhere once linked |
| 4. Share with your team | Teammates' agents use your Mac's devices | They join with your share code, on your network, VPN or Tailscale |
| 5. Duzz cloud | Android emulators and real phones on demand | Free account, devices use credits |
| 6. Your own cloud | Simulators and emulators in your GCP / AWS | Coming soon |

Your agent uses the same MCP at every step. Commands: `duzz-mesh devices` (step 2), `duzz-mesh edges share` / `edges join` (steps 3–4), `duzz-mesh cloud link` (steps 3 and 5).

## What your agent gets (MCP)

| What | MCP tool |
|---|---|
| Device | `devices`, `acquire` (fresh device), `release` (wiped) |
| Your build | `install`, `launch` |
| Screen | `look` screenshot (≤1024 px, so games are driven from it: tap its x,y); `watch` live video (all devices: http://127.0.0.1:47180/) |
| UI tree | `look` with `tree` |
| Actions | `act`: tap, long press, swipe, type, home / back / enter, open URL (deep link), wait |
| Device log | `logs` |
| Device shell | `shell`: one `adb shell` / `simctl spawn` command on the Session's device |
| Crashes | Any app on the device, tagged by app, in the next `look` / `act` |
| Cost | In `devices` / `acquire`: CPU, RAM, disk per device, how many more fit |

**Freestyle mode:** on local devices, your agent can keep driving them the way it does today without Mesh, with `xcrun simctl` and `adb`, alongside the MCP. Mesh doesn't lock it in.

## What stays on your Mac

All under `~/.duzz-mesh`. Nothing goes to Duzz unless you link this Mac, except anonymous usage stats ([Telemetry](#telemetry)).

| What | Kept |
|---|---|
| Session video | While the device is held (35-115 MB/min), deleted on release |
| Device log + session files | While the device is held, deleted on release |
| Session records | Local Postgres database |
| Mesh service logs | `logs/`, until you delete them |

## What goes to Duzz when you link

| What | When |
|---|---|
| This Mac's name and a Mesh-only key | You link (`duzz-mesh cloud link`) |
| Credit balance checks | Linked, when your agent asks |
| Your build (uploaded once per version) | You install on a cloud device |
| Cloud Sessions: video, UI tree, device log, actions | Recorded at Duzz like any Duzz run, so you get replay |
| Your shared Mac's name and share code, plus the traffic to it | Linked and sharing, so your other Macs reach it from anywhere |

| | Local Session | Cloud Session |
|---|---|---|
| Video, logs, UI tree | On your Mac, deleted on release | Stored at Duzz, replayable |
| Your build | Never leaves your Mac | Uploaded to Duzz |

## Telemetry

Mesh sends a few anonymous usage stats (version, macOS, device kinds, setup errors), never your apps, device names, files or logs. Turn off with `duzz-mesh config telemetry off` or `DO_NOT_TRACK=1`. Everything it sends: [TELEMETRY.md](TELEMETRY.md).

## Signed releases

Every release file is signed with [Sigstore](https://www.sigstore.dev) by Duzz's release workflow on GitHub (keyless: no Duzz server or key is involved, and each signature is in Sigstore's public log). Its signature is `FILE.sigstore.json` on the same Release. Check one: `cosign verify-blob --bundle FILE.sigstore.json --certificate-identity https://github.com/duzz-ai/duzz-beta/.github/workflows/mesh-release.yml@refs/heads/main --certificate-oidc-issuer https://token.actions.githubusercontent.com FILE`.

## Use cases

| Use case | Ask your agent |
|---|---|
| Check your change | "Build the app, run it on a simulator, check the new login screen." |
| Reproduce a bug | "Follow these steps, tell me if it crashes, show the logs." |
| Several devices | "Run onboarding on iPhone 17 and iPhone SE and compare." |
| Office device farm | Keep a Mac mini on the mesh; laptops anywhere use its simulators. |
