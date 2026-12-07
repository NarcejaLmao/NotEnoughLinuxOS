# SPDX-License-Identifier: GPL-2.0
# Copyright (C) 2023 JELOS (https://github.com/JustEnoughLinuxOS)

PKG_NAME="unisoc-firmware"
PKG_VERSION="1.0"
PKG_ARCH="aarch64 arm"
PKG_LICENSE="Proprietary"
PKG_SITE="https://github.com/beebono/rg-rotate-linux"
PKG_DEPENDS_TARGET="toolchain"
PKG_LONGDESC="AG-DSP audio, WCN (WiFi/BT) and GNSS firmware for the RG Rotate, taken from GallaCFW."
PKG_TOOLCHAIN="manual"

makeinstall_target() {
  mkdir -p ${INSTALL}/$(get_full_firmware_dir)
  cp -a ${PKG_DIR}/firmware/* ${INSTALL}/$(get_full_firmware_dir)/
}
