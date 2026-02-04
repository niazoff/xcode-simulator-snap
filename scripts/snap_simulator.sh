#!/usr/bin/env bash
set -euo pipefail

timestamp="$(date +%Y-%m-%d_%H-%M-%S)"

if command -v git >/dev/null 2>&1; then
  default_root="$(git rev-parse --show-toplevel 2>/dev/null || pwd)"
else
  default_root="$(pwd)"
fi

default_dir="$default_root/sim-snapshots"
default_path="$default_dir/$timestamp.png"

if [ "${1-}" != "" ]; then
  out_path="$1"
  if [ -d "$out_path" ] || [[ "$out_path" == */ ]]; then
    out_dir="${out_path%/}"
    out_path="$out_dir/$timestamp.png"
  fi
else
  out_path="$default_path"
fi

out_dir="$(dirname "$out_path")"

if [ ! -d "$out_dir" ]; then
  mkdir -p "$out_dir"
fi

selected_info="$(python3 - <<'PY'
import json
import subprocess
import sys

data = json.loads(subprocess.check_output(["xcrun", "simctl", "list", "devices", "booted", "-j"]))
booted = []
for runtime, devices in data.get("devices", {}).items():
    for device in devices:
        if device.get("state") == "Booted":
            booted.append((device.get("name", ""), device.get("udid", ""), runtime))

if not booted:
    print("ERROR: No booted Simulator devices found.", file=sys.stderr)
    sys.exit(1)

if len(booted) == 1:
    name, udid, runtime = booted[0]
    print(f"{udid}|{name}|{runtime}")
    sys.exit(0)

if not sys.stdin.isatty():
    print("ERROR: Multiple booted devices found; run in a terminal to choose:", file=sys.stderr)
    for idx, (name, udid, runtime) in enumerate(booted, 1):
        print(f"  {idx}) {name} ({runtime}) {udid}", file=sys.stderr)
    sys.exit(1)

print("Multiple booted devices found:", file=sys.stderr)
for idx, (name, udid, runtime) in enumerate(booted, 1):
    print(f"  {idx}) {name} ({runtime})", file=sys.stderr)

while True:
    choice = input(f"Select a device [1-{len(booted)}]: ").strip()
    if choice.isdigit():
        index = int(choice)
        if 1 <= index <= len(booted):
            name, udid, runtime = booted[index - 1]
            print(f"{udid}|{name}|{runtime}")
            sys.exit(0)
    print("Invalid selection. Please try again.", file=sys.stderr)
PY
)"

IFS='|' read -r selected_udid selected_name selected_runtime <<< "$selected_info"

xcrun simctl io "$selected_udid" screenshot --type=png "$out_path"
printf 'Wrote screenshot to: %s\n' "$out_path"
if [ -n "$selected_name" ] && [ -n "$selected_runtime" ]; then
  printf 'Source: booted device - %s (%s)\n' "$selected_name" "$selected_runtime"
else
  printf 'Source: booted device\n'
fi
