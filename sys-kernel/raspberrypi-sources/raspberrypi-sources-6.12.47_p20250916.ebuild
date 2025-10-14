# Copyright 1999-2025 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

inherit kernel-2

ETYPE="sources"

DESCRIPTION="Raspberry Pi Linux kernel sources (vanilla, no patches)"
HOMEPAGE="https://github.com/raspberrypi/linux"

MY_TAG="${PV##*_p}"
MY_TAG="stable_${MY_TAG}"

SRC_URI="https://github.com/raspberrypi/linux/archive/refs/tags/${MY_TAG}.tar.gz -> ${P}.tar.gz"

LICENSE="GPL-2"
SLOT="${PV/_p/-}"
KEYWORDS="~arm ~arm64"
IUSE=""

K_NOUSENAME=1
K_NOSETEXTRAVERSION=1
K_PREPATCHED=1

S="${WORKDIR}/linux-${MY_TAG}"

src_unpack() {
    default
}

pkg_postinst() {
    kernel-2_pkg_postinst
    elog "You can now select this kernel with:"
    elog "  eselect kernel set linux-${PV}-${MY_TAG}"
    elog "Then configure and build manually with:"
    elog "  cd /usr/src/linux"
}
