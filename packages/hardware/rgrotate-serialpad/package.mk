# SPDX-License-Identifier: GPL-2.0
# Copyright (C) 2023 JELOS (https://github.com/JustEnoughLinuxOS)
# Serial-attached gamepad bridge for the Anbernic RG Rotate (ported from GallaCFW).

PKG_NAME="rgrotate-serialpad"
PKG_VERSION="1.0"
PKG_ARCH="aarch64 arm"
PKG_LICENSE="GPL-2.0"
PKG_SITE="https://github.com/JustEnoughLinuxOS/distribution"
PKG_DEPENDS_TARGET="toolchain"
PKG_LONGDESC="Reads the RG Rotate's built-in UART pad and exposes it through uinput."
PKG_TOOLCHAIN="manual"

make_target() {
  ${CC} ${CFLAGS} ${LDFLAGS} -o rgrotate-serialpad ${PKG_DIR}/sources/rgrotate-serialpad.c
}

makeinstall_target() {
  mkdir -p ${INSTALL}/usr/bin ${INSTALL}/etc/rgrotate
  cp rgrotate-serialpad ${INSTALL}/usr/bin/
  cp ${PKG_DIR}/config/serialpad.conf ${INSTALL}/etc/rgrotate/serialpad.conf
}

post_install() {
  enable_service rgrotate-serialpad.service
}
