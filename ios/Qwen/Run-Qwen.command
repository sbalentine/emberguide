#!/bin/zsh
set -eu
cd "${0:A:h}"
export PATH="$HOME/.lmstudio/bin:$PATH"
/usr/bin/python3 worker.py --status
/usr/bin/open .run/EmberGuide-Status.html
exec /usr/bin/python3 worker.py --start --hours 4
