# Xcode Simulator Snap

Capture a single screenshot from the currently booted Xcode Simulator using `xcrun simctl`.

## What it does
- Finds booted Simulator devices.
- Prompts you to choose a device if more than one is booted.
- Saves a PNG screenshot to a timestamped path.
- Prints the output path and device info.

## Requirements
- macOS with Xcode (or Xcode Command Line Tools) installed
- A booted Simulator device
- `xcrun` available (comes with Xcode)
- `python3` available

## Install (Codex skill)
1. Clone the repo:

```bash
git clone https://github.com/niazoff/xcode-simulator-snap.git
cd xcode-simulator-snap
```

2. Add it to your Codex skills directory (symlink or copy):

```bash
mkdir -p "$CODEX_HOME/skills"
ln -s "$(pwd)" "$CODEX_HOME/skills/xcode-simulator-snap"
```

3. Restart Codex to pick up the new skill.

## Install (standalone)
1. Clone the repo:

```bash
git clone https://github.com/niazoff/xcode-simulator-snap.git
cd xcode-simulator-snap
```

2. Run the script:

```bash
./scripts/snap_simulator.sh
```

## Usage

```bash
$CODEX_HOME/skills/xcode-simulator-snap/scripts/snap_simulator.sh
$CODEX_HOME/skills/xcode-simulator-snap/scripts/snap_simulator.sh /path/to/output.png
$CODEX_HOME/skills/xcode-simulator-snap/scripts/snap_simulator.sh /path/to/output-dir/
```

If you run inside a git repo, the default output directory is `<repo-root>/sim-snapshots/` with a timestamped file name. Otherwise, it defaults to the current directory.

## Troubleshooting
- If no screenshot is written, ensure a Simulator device is booted and the Simulator app is open.
- If multiple devices are booted, run interactively to select one.
- If you see "CoreSimulatorService connection became invalid", try again with the Simulator app open.
- In Codex, always run the script with escalated permissions to avoid CoreSimulatorService connection failures.

## Files
- `scripts/snap_simulator.sh` - main script
- `SKILL.md` - Codex skill metadata and instructions
- `agents/openai.yaml` - UI metadata for Codex
- `assets/` - icons
