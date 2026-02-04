---
name: xcode-simulator-snap
description: Capture a single Xcode Simulator screenshot to a known path using `xcrun simctl io booted screenshot`. Use when the user wants a one-off snapshot of the currently booted Simulator (e.g., "snap", "grab a screenshot", "show me the current simulator frame") and no auto-refresh loop is needed.
---

# Xcode Simulator Snap

IMPORTANT (Codex): Always run the snapshot script with escalated permissions. Non-escalated runs can silently fail or drop the CoreSimulatorService connection.

## Quick use

- In Codex, always run the snapshot script with escalated permissions to avoid CoreSimulatorService connection failures.
- Prefer the bundled script to avoid typos.
- Default output path: `<repo-root>/sim-snapshots/YYYY-MM-DD_HH-MM-SS.png` (uses git repo root when available; otherwise current directory).
- Accept a custom output path as the first argument. If you pass a directory (existing or ending with `/`), the script writes a timestamped file into that directory.

### Run the snapshot script

```bash
$CODEX_HOME/skills/xcode-simulator-snap/scripts/snap_simulator.sh
$CODEX_HOME/skills/xcode-simulator-snap/scripts/snap_simulator.sh /path/to/output.png
$CODEX_HOME/skills/xcode-simulator-snap/scripts/snap_simulator.sh /path/to/sim-snapshots/
```

### Direct command (if needed)

```bash
ROOT="$(pwd)"
if command -v git >/dev/null 2>&1; then
  ROOT="$(git rev-parse --show-toplevel 2>/dev/null || pwd)"
fi
OUT_DIR="$ROOT/sim-snapshots"
STAMP="$(date +%Y-%m-%d_%H-%M-%S)"
mkdir -p "$OUT_DIR"
xcrun simctl io booted screenshot --type=png "$OUT_DIR/$STAMP.png"
```

## Troubleshooting

- If the screenshot file is missing, rerun with escalated permissions in Codex.
- If you see "CoreSimulatorService connection became invalid" or "Unable to locate device set", ensure a Simulator device is booted and the Simulator app is open.
- If running inside a sandboxed environment fails, rerun the command with escalated permissions.
- In Codex, always run the snapshot script with escalated permissions to avoid CoreSimulatorService connection failures.
- If multiple booted devices exist and the run is non-interactive, use the `request_user_input` tool to show button choices (device name + runtime) and then run `xcrun simctl io <udid> screenshot ...` with the selected UDID.
- If the screenshot file is missing, confirm the output directory exists.
