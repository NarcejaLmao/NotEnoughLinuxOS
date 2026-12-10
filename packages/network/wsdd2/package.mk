# SPDX-License-Identifier: GPL-2.0
# Copyright (C) 2021-present Team LibreELEC (https://libreelec.tv)
# Copyright (C) 2023 JELOS (https://github.com/JustEnoughLinuxOS)

PKG_NAME="wsdd2"
# Netgear/wsdd2 was removed from GitHub (404); oldium/wsdd2 is a maintained fork of it.
PKG_VERSION="d7c9e1c5626010d406f36a05c7d51314deb7868c"
PKG_LICENSE="GPL 3.0"
PKG_SITE="https://github.com/oldium/wsdd2/"
PKG_URL="https://github.com/oldium/wsdd2/archive/${PKG_VERSION}.tar.gz"
PKG_DEPENDS_TARGET="toolchain"
PKG_LONGDESC="WSD/LLMNR Discovery/Name Service Daemon"
PKG_BUILD_FLAGS="+size"

post_install() {
  enable_service wsdd2.service
}
