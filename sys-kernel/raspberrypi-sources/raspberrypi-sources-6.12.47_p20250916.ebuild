# Copyright 1999-2025 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

inherit kernel-2

ETYPE="sources"

DESCRIPTION="Raspberry Pi Linux kernel sources"
HOMEPAGE="https://github.com/raspberrypi/linux"

# Extract the tag date from PV (e.g. 6.12.47_p20250916 → 20250916)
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

# The workdir folder matches how GitHub names extracted directories
S="${WORKDIR}/linux-${MY_TAG}"

pkg_postinst() {
    kernel-2_pkg_postinst
    elog "You can now select this kernel with:"
    elog "  eselect kernel set linux-${PV}-${MY_TAG}"
    elog "Then configure and build manually with:"
    elog "  cd /usr/src/linux"
}
