# sorr-crossmix-portmaster
PortMaster launch script (SoRR.sh) for running Streets of Rage Remake on CrossMix OS (TrimUI Smart Pro). Fixes paths and LD_LIBRARY_PATH segfaults.

# Streets of Rage Remake (SoRR) Launch Script for CrossMix / PortMaster

A drop-in `SoRR.sh` launch script adapted from Knulli/Batocera to run the self-contained `aarch64` `bgdi` build of *Streets of Rage Remake* through PortMaster on **CrossMix OS** (TrimUI Smart Pro).

> **Note:** This repository does **not** include game data (`sorr.dat`), save files, or the `bgdi` binary. Supply your own existing PortMaster `SorR` files.

## What Changed vs. the Knulli/Batocera Script

- **CrossMix PortMaster detection:** CrossMix leaves `XDG_DATA_HOME` unset when launching from `Roms/PORTS`, so the script checks `/mnt/SDCARD/Apps/PortMaster/PortMaster/control.txt` before falling back to standard paths.
- **CrossMix data path:** Uses `/$directory/ports/SorR` (which resolves to `/mnt/SDCARD/Data/ports/SorR` on CrossMix) instead of `/userdata/roms/ports/SorR`.
- **Scoped `LD_LIBRARY_PATH` (fixes exit code 139 segfault):** Appending CrossMix's `/mnt/SDCARD/System/lib` and `/usr/trimui/lib` paths globally caused `bgdi` to segfault right after `MALI_CreateWindow`. Scoping `LD_LIBRARY_PATH="/usr/lib:/lib"` strictly to `./bgdi` avoids the crash while leaving CrossMix's environment intact for `gptokeyb` and `pm_finish`.
- **Relative lowercase `sorr.dat`:** Calls `./bgdi sorr.dat` directly rather than hardcoding `SorR.dat`.
- **Removed PipeWire overrides:** Drops Knulli-specific `AUDIODEV=default` and `XDG_RUNTIME_DIR=/var/run` lines so CrossMix handles ALSA audio natively.
- **Clean exit handling:** Uses `$GPTOKEYB` and `pm_finish` instead of manual `kill -9 $(pidof gptokeyb)` and `/dev/tty1` resets.

## Tested Environment

Observed from `device_info.txt` during testing:

- **Device:** TrimUI Smart Pro (`a133plus`, `aarch64`, `1280x720`)
- **Firmware / CFW:** `CFW_NAME=TrimUI`, `/etc/version` `1.0.4`, `TRIMUI_VERSION=20240503`, `CFW_GLIBC=233`
- **PortMaster:** `2026.06.23-0015`

Other CrossMix / TrimUI Smart Pro versions will likely work similarly as long as PortMaster sits under `/mnt/SDCARD/Apps/PortMaster/PortMaster`.

## Expected SD Card Layout

```text
/mnt/SDCARD/
├── Roms/
│   └── PORTS/
│       └── SoRR.sh
└── Data/
    └── ports/
        └── sorr/
            ├── bgdi          # aarch64 self-contained binary
            ├── sorr.dat      # lowercase filename
            ├── sorr.gptk     # controller mapping for gptokeyb
            ├── mod/          # (if present in your pack)
            ├── palettes/     # (if present in your pack)
            └── savegame/     # (if present in your pack)
```

## Setup
1. Copy your existing SorR game folder into /mnt/SDCARD/Data/ports/sorr/.
2. Replace the bgdi file: Overwrite the existing bgdi binary in /mnt/SDCARD/Data/ports/sorr/ with the self-contained aarch64 bgdi binary. (The original 32-bit armhf binary will not run on the TrimUI Smart Pro.)
3. Replace the SoRR.sh
4. Run chmod +x on bgdi and SoRR.sh (and ensure Unix LF line endings if edited on Windows)
5. Refresh ROMs if needed and launch SoRR from the Ports menu.
