#!/bin/sh

for mountpoint in $@; do
  btrfs scrub start -Bd $mountpoint 2>&1 |
    mailx -s "btrfs-scrub: $mountpoint" root@localhost
done
