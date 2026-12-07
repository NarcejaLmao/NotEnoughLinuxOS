# SPDX-License-Identifier: GPL-2.0-or-later
# Copyright (C) 2009-2016 Stephan Raue (stephan@openelec.tv)
# Copyright (C) 2019-present Team LibreELEC (https://libreelec.tv)

PKG_NAME="fakeroot"
PKG_VERSION="1.32.1"
PKG_LICENSE="GPL3"
PKG_SITE="https://salsa.debian.org/clint/fakeroot"
# deb.debian.org/debian/pool only keeps the newest upload, so 1.32.1 now returns 404.
# The Debian snapshot mirror keeps old upstream tarballs permanently.
PKG_URL="https://cdimage.debian.org/images/snapshot/Debian/pool/main/f/fakeroot/fakeroot_${PKG_VERSION}.orig.tar.gz"
PKG_DEPENDS_HOST="ccache:host libcap:host autoconf:host libtool:host"
PKG_LONGDESC="fakeroot provides a fake root environment by means of LD_PRELOAD and SYSV IPC (or TCP) trickery."
PKG_TOOLCHAIN="configure"

PKG_CONFIGURE_OPTS_HOST="--with-gnu-ld"

pre_configure_host() {
  cd ${PKG_BUILD}
  [ -x ./configure ] || ./bootstrap
}
