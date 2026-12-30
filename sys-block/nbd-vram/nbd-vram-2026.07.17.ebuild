# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8
inherit "systemd"

commit="e2f1144f93c6f508b01a2ff435509e27853c0632"
DESCRIPTION="Use your NVIDIA GPU's VRAM as swap space on Linux"
HOMEPAGE="https://github.com/c0deJedi/nbd-vram"
SRC_URI="https://github.com/c0deJedi/nbd-vram/archive/${commit}.tar.gz -> ${PV}.tar.gz"

LICENSE="MIT"
SLOT="0"
KEYWORDS="~amd64"

DEPEND=""
RDEPEND="${DEPEND}
sys-block/nbd
x11-drivers/nvidia-drivers"
BDEPEND=""
S="${WORKDIR}/${PN}-${commit}"

src_install() {
	insinto /etc
	doins ${FILESDIR}/nbd-vram.conf

	exeinto /usr/bin
	doexe nbd-vram
	#doexe nbd-vram-connect.sh
	#doexe nbd-vram-disconnect.sh
	#doexe nbd-vram-sleep.sh
	#doexe nbd-vram-power-check.sh

	#systemd_dounit systemd/vram-swap-nbd.service
	#systemd_dounit systemd/vram-swap-nbd-suspend.service
	#systemd_dounit systemd/nbd-vram-power-check.service
	#systemd_dounit systemd/nbd-vram-battery-watch.service
	#systemd_dounit systemd/nbd-vram-battery-watch.timer
	systemd_dounit ${FILESDIR}/nbd-vram.service

	#insinto /lib/udev/rules.d
	#doins udev/99-nbd-vram-power.rules
}
