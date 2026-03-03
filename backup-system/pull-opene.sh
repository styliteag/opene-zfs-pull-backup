#!/bin/sh
# Pull ZFS snapshots from Open-E JovianDSS via zfs-autobackup
#
# Usage:
#   1. Copy this script and adjust the variables below
#   2. Create the target dataset: zfs create poolBACKUP/backups/openeservice-HDD
#   3. Run manually first: ./pull-opene.sh
#   4. Add to cron: */30 * * * * /root/pull-opene.sh >> /var/log/zfs-backup.log 2>&1
#
# flock ensures only one instance runs at a time.

# --- Configuration ---
SSH_SOURCE="openeservice-HDD"        # SSH host from ~/.ssh/config
BACKUP_NAME="backup-HDD"            # Must match: zfs set autobackup:backup-HDD=true ...
TARGET_DATASET="poolBACKUP/backups/openeservice-HDD"
LOCK_FILE="/tmp/openeservice-hdd.lock"
# ---------------------

flock -n "$LOCK_FILE" \
  /usr/local/bin/zfs-autobackup \
    --ssh-source "$SSH_SOURCE" \
    "$BACKUP_NAME" \
    "$TARGET_DATASET" \
    --other-snapshots \
    --no-snapshot \
    --clear-mountpoint \
    --no-holds \
    --snapshot-format='autosnap_%Y-%m-%d-%H%M%S' \
    --keep-target="10,1h4d,1d4w,1w3m" \
    --keep-source="2000" \
    --zfs-compressed \
    --allow-empty \
    --buffer 500M \
    --verbose
