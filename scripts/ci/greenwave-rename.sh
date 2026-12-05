#!/usr/bin/env bash
# GreenWave: finishes the Windows rename the branding patch started. Runs once
# per checkout (fetch.sh calls it) and only on Windows: the window icon is the
# GreenWave mark, and the installed program is "GreenWave Editor.exe".
set -euo pipefail
here=$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)
repo=$(cd "$here/../.." && pwd)
marker="$repo/.gw-renamed"
[ -f "$marker" ] && exit 0
cp "$repo/assets/greenwave/logo-256.png" "$repo/assets/icons/concat_logo_256.png"
iss="$repo/assets/windows/concat.iss"
python3 - "$iss" <<'PY' || python - "$iss" <<'PY2'
import sys
p=sys.argv[1]; s=open(p,encoding='utf-8').read()
s=s.replace('Source: "{#Stage}\\*"; DestDir: "{app}"; Flags: ignoreversion recursesubdirs createallsubdirs',
 'Source: "{#Stage}\\*"; Excludes: "concat.exe"; DestDir: "{app}"; Flags: ignoreversion recursesubdirs createallsubdirs\nSource: "{#Stage}\\concat.exe"; DestDir: "{app}"; DestName: "GreenWave Editor.exe"; Flags: ignoreversion')
s=s.replace('Filename: "{app}\\concat.exe"','Filename: "{app}\\GreenWave Editor.exe"')
open(p,'w',encoding='utf-8',newline='').write(s)
PY
import sys
p=sys.argv[1]; s=open(p,encoding='utf-8').read()
s=s.replace('Source: "{#Stage}\\*"; DestDir: "{app}"; Flags: ignoreversion recursesubdirs createallsubdirs',
 'Source: "{#Stage}\\*"; Excludes: "concat.exe"; DestDir: "{app}"; Flags: ignoreversion recursesubdirs createallsubdirs\nSource: "{#Stage}\\concat.exe"; DestDir: "{app}"; DestName: "GreenWave Editor.exe"; Flags: ignoreversion')
s=s.replace('Filename: "{app}\\concat.exe"','Filename: "{app}\\GreenWave Editor.exe"')
open(p,'w',encoding='utf-8',newline='').write(s)
PY2
grep -q 'GreenWave Editor.exe' "$iss" || { echo "greenwave-rename: the installer script was not changed" >&2; exit 1; }
touch "$marker"
