#!/bin/bash

# Locate PortMaster on CrossMix (XDG_DATA_HOME is unset at launch)
if [ -f "/mnt/SDCARD/Apps/PortMaster/PortMaster/control.txt" ]; then
  controlfolder="/mnt/SDCARD/Apps/PortMaster/PortMaster"
elif [ -f "/opt/system/Tools/PortMaster/control.txt" ]; then
  controlfolder="/opt/system/Tools/PortMaster"
elif [ -f "/opt/tools/PortMaster/control.txt" ]; then
  controlfolder="/opt/tools/PortMaster"
else
  controlfolder="/roms/ports/PortMaster"
fi

source "$controlfolder/control.txt"
[ -f "${controlfolder}/mod_${CFW_NAME}.txt" ] && source "${controlfolder}/mod_${CFW_NAME}.txt"
get_controls

# $directory resolves to mnt/SDCARD/Data on CrossMix
GAMEDIR="/$directory/ports/sorr"
cd "$GAMEDIR" || exit 1

# Keep CrossMix's environment for gptokeyb and pm_finish; isolate bgdi to /usr/lib:/lib
$GPTOKEYB "bgdi" -c "$GAMEDIR/sorr.gptk" > "$GAMEDIR/gptokeyb.log" 2>&1 &

chmod +x ./bgdi 2>/dev/null
LD_LIBRARY_PATH="/usr/lib:/lib" ./bgdi sorr.dat > "$GAMEDIR/log.txt" 2>&1

pm_finish
