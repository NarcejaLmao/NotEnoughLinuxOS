# SPDX-License-Identifier: GPL-2.0-or-later
# Copyright (C) 2023 JELOS (https://github.com/JustEnoughLinuxOS)

PKG_NAME="u-boot"
PKG_VERSION="v0.1"
# PKG_SHA256 intentionally unset: fill it in after the first download
# (sha256sum sources/u-boot/*) to pin the binary.
PKG_URL="https://github.com/thwonp/base618/releases/download/${PKG_VERSION}/uboot_dhtb.img"
PKG_SOURCE_NAME="uboot_dhtb.img"
PKG_ARCH="arm aarch64"
PKG_SITE="https://github.com/thwonp/base618"
PKG_LICENSE="GPL"
PKG_DEPENDS_TARGET="toolchain"
PKG_LONGDESC="Prebuilt DHTB-wrapped U-Boot for the Anbernic RG Rotate (UMS512)."
PKG_TOOLCHAIN="manual"
PKG_IS_KERNEL_PKG="yes"
PKG_STAMP="${PKG_VERSION}"

unpack() {
  mkdir -p ${PKG_BUILD}
  cp ${SOURCES}/${PKG_NAME}/${PKG_SOURCE_NAME} ${PKG_BUILD}/uboot_dhtb.img
}

make_target() {
  :
}

makeinstall_target() {
  mkdir -p ${INSTALL}/usr/share/bootloader
  cp -av ${PKG_BUILD}/uboot_dhtb.img ${INSTALL}/usr/share/bootloader/
}
