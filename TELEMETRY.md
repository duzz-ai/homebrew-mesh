# Duzz Mesh telemetry

Duzz Mesh sends a few anonymous usage stats so we know how many people use it, on which devices, and where setup breaks. This page lists everything it sends. Nothing else leaves your Mac unless you link it to a Duzz account.

## Turn it off

Any one of these turns it off:

| How | |
|---|---|
| `duzz-mesh config telemetry off` | Stays off until `duzz-mesh config telemetry on` |
| `DO_NOT_TRACK=1` | The [cross-tool convention](https://consoledonottrack.com). Once Mesh sees it, telemetry stays off (the Mesh service runs without your shell's variables) |
| `DUZZ_MESH_NO_TELEMETRY=1` | Same, Mesh only |

`duzz-mesh config telemetry` shows whether it's on. `DUZZ_MESH_TELEMETRY_DEBUG=1` prints each payload to your terminal and sends nothing. `duzz-mesh config telemetry reset` starts a new random install ID.

Nothing is sent before Mesh shows its notice once (the first `duzz-mesh` command). In CI, only the install is counted.

## What it sends

Every payload carries:

| Field | Example |
|---|---|
| A random install ID, made on your Mac, never tied to your account | `5f0c…` |
| Mesh version | `2026.12.08.3` |
| OS and major version | `macos`, `26` |
| CPU | `arm64` |
| Running in CI | `false` |
| A Duzz teammate's Mac (sent only when true, to keep our own use out of the numbers) | `true` |

And one or more of these events:

| Event | Its fields | When |
|---|---|---|
| `install` | How it was installed (`brew`) | Once |
| `daemon_start` | None | The Mesh service starts |
| `heartbeat` | How many devices of each kind (`ios-sim: 1`), Sessions in the last 24 h, linked or not, how many joined Macs | At most once a day |
| `setup_checked` | Ready or not, the names of failed checks (`xcode-license`), which coding agent ran it | `duzz-mesh setup` / `doctor` |
| `session_started` | Device kind (`ios-sim`), where (`local`, `peer`, `cloud`), which coding agent (`claude`, `cursor`, `codex`, `other`) | Your agent gets a device |
| `cloud_needs_link` | Device kind | Your agent asked for a device only Duzz cloud has |
| `link_started`, `linked` | Where it started (`cli`, `page`, `agent`) | You link this Mac to Duzz |

## What it never sends

Your apps or their bundle IDs, device names, serials or UDIDs, file paths, your Mac's name, usernames, emails, screenshots, recordings, logs, crash reports, what your agent asked or typed, error messages, or your Duzz account.

## Where it goes

To Duzz's own servers (`POST /api/v1/mesh/telemetry`), not a third-party analytics service. Your IP address is used for rate limiting only and is not stored. Events are kept for 12 months. We use them to improve Mesh and decide what to build next.
