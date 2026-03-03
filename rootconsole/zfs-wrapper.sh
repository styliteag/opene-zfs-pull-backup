#!/bin/sh
# ZFS wrapper for Open-E JovianDSS Rootconsole
# Install to: /usr/local/sbin/zfs
#
# In the Rootconsole, ZFS commands are only available as shell aliases.
# This wrapper script makes them available in non-interactive sessions
# (e.g. when called via SSH by zfs-autobackup).
exec ssh xcadmin@host sudo zfs $*
