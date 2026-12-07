#!/bin/sh
# SPDX-License-Identifier: GPL-2.0
# Copyright (C) 2023 JELOS (https://github.com/JustEnoughLinuxOS)
#
# Unisoc: deliberately does NOT rewrite the raw "uboot" partition or the eMMC
# (same policy as Galla: a new U-Boot needs a reflash). It only refreshes the
# DTB and extlinux.conf that live on the FAT boot partition.
BOOT_ROOT="${BOOT_ROOT:-/flash}"
mount -o remount,rw "${BOOT_ROOT}"
for dtb in /usr/share/bootloader/*.dtb; do
  [ -f "${dtb}" ] && cp -f "${dtb}" "${BOOT_ROOT}/"
done
sync
mount -o remount,ro "${BOOT_ROOT}"
exit 0
