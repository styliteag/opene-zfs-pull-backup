#!/bin/sh
# SSH authorized_keys command wrapper for Open-E JovianDSS Rootconsole
#
# Restricts SSH key to read-only ZFS/ZPool commands only.
# Allows: zfs list|get|send|hold, zpool list|get|status, mbuffer (in pipes)
# Denies: zfs destroy|create|receive|rollback etc.
#
# Usage in authorized_keys:
#   command="/root/.ssh/zfs-zpool-wrapper.sh" ssh-ed25519 AAAA...
#
# Denied commands are logged to /root/ssh-zfs-wrapper-denied.log

cmd="$SSH_ORIGINAL_COMMAND"
allow=1

check_segment() {
  seg="$1"
  first=$(echo "$seg" | sed 's/^[ 	]*//;s/[ 	].*//')
  rest=$(echo "$seg" | sed 's/^[ 	]*[^ 	]*[ 	]*//')
  second=$(echo "$rest" | sed 's/^[ 	]*//;s/[ 	].*//')
  case "$first" in
    zfs)   case "$second" in list|get|send|hold) ;; *) return 1 ;; esac ;;
    zpool) case "$second" in list|get|status) ;; *) return 1 ;; esac ;;
    mbuffer) ;;
    *) return 1 ;;
  esac
  return 0
}

IFS='|'
set -f
for seg in $cmd; do
  check_segment "$seg" || { allow=0; break; }
done
set +f

if [ "$allow" = 1 ]; then
  exec sh -c "$cmd"
else
  echo "$(date -Iseconds) from=${SSH_CLIENT:-unknown} cmd=$cmd" >> /root/ssh-zfs-wrapper-denied.log
  echo "Permission denied"; exit 1
fi
