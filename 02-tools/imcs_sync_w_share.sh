
#!/bin/bash
#
# Auto-sync all ~/NN-* folders (e.g. 01-foo, 02-bar) to IMCS share.
# macOS-ready; no need to edit this file when you add/remove folders.
#
# Example (old cron):
# */120 * * * * /Users/<you>/bin/imcs_sync_w_share.sh
#
# Tip (macOS): prefer launchd over cron

set -euo pipefail

# ---------- CONFIG (kept compatible with your old vars) ----------
# IMCS user can be overridden via env, else use current user
IMCS_USER="${IMCS_USER:-$(whoami)}"
# Remote target — same structure as your old script. Override TARGET via env if needed.
TARGET="${TARGET:-${IMCS_USER}@iris.bauv.unibw-muenchen.de:/home/${IMCS_USER}/}"

# Log file (under macOS HOME)
LOGFILE="${LOGFILE:-${HOME}/.backuplog.log}"

# rsync options: keep your -av --progress --delete; add -E on macOS to preserve
# extended attributes/resource forks when present. (-E is ignored on Linux rsync >=3)
RSYNC_OPTIONS="${RSYNC_OPTIONS:--av --progress --delete -E}"

# Pattern for folders to sync: two digits + '-' at start of name
GLOB_PATTERN="$HOME"/[0-9][0-9]-*

# Optional: set DRY_RUN=1 in the environment to preview actions
DRY_RUN_FLAG=""
if [[ "${DRY_RUN:-0}" == "1" ]]; then
  DRY_RUN_FLAG="--dry-run"
fi

# ---------- LOG START ----------
echo "Backup started at: $(date '+%Y-%m-%d %H:%M:%S')" >> "$LOGFILE"

# ---------- SYNC LOOP ----------
# Iterate over all matching entries; only process directories
did_any=0
for SRC in $GLOB_PATTERN; do
  # If the glob didn't match anything, it will remain literal; guard that:
  if [[ "$SRC" == "$GLOB_PATTERN" ]]; then
    break
  fi
  if [[ -d "$SRC" ]]; then
    did_any=1
    echo "Syncing: $SRC -> $TARGET" >> "$LOGFILE"
    # -- to stop option parsing; quotes to handle spaces
    rsync $RSYNC_OPTIONS $DRY_RUN_FLAG -- "$SRC" "$TARGET" >> "$LOGFILE" 2>&1
  fi
done

if [[ "$did_any" -eq 0 ]]; then
  echo "No directories matched pattern ${GLOB_PATTERN} — nothing to do." >> "$LOGFILE"
fi

# ---------- LOG END ----------
echo "Backup completed at: $(date '+%Y-%m-%d %H:%M:%S')" >> "$LOGFILE"
echo "----------------------------------------" >> "$LOGFILE"
