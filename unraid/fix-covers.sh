#!/bin/bash
# Swap greyscale Kindle covers for Amazon colour art.
#
SCRIPT_DIR=$(cd "$(dirname "$0")" && pwd)
CT=${CT:-calibre-web-automated}
SRC=${SCRIPT:-$SCRIPT_DIR/fix-covers.py}
# Shares baseline-jpegs.sh's lock: both rewrite cover.jpg, and a baseline pass
# that read a cover just before this replaced it would put the old art back.
exec 9>/var/run/kfx-baseline.lock || exit 0
flock -n 9 || exit 0
docker ps --format '{{.Names}}' | grep -qx "$CT" || exit 1
docker cp "$SRC" "$CT:/tmp/fix-covers.py" >/dev/null || exit 1
docker exec "$CT" python3 /tmp/fix-covers.py "$@"
