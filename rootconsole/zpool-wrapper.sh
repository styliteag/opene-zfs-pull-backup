#!/bin/sh
# ZPool wrapper for Open-E JovianDSS Rootconsole
# Install to: /usr/local/sbin/zpool
exec ssh xcadmin@host sudo zpool $*
