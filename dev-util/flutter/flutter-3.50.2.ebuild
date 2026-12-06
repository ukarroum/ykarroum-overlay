# Copyright 2026 Yassir Karroum
# Distributed under the terms of the GNU General Public License v2

EAPI=8

DESCRIPTION="Google's UI toolkit for building apps for mobile, web and desktop"
HOMEPAGE="https://flutter.dev/"
SRC_URI="https://storage.googleapis.com/flutter_infra_release/releases/stable/linux/flutter_linux_${PV}-stable.tar.xz"
S="${WORKDIR}/flutter"

LICENSE="BSD"
SLOT="0"
KEYWORDS="amd64"
IUSE="linux-desktop"

RESTRICT="mirror strip"
QA_PREBUILT="opt/flutter/*"

RDEPEND="
	app-arch/unzip
	app-arch/xz-utils
	dev-vcs/git
	net-misc/curl
	sys-apps/which
	linux-desktop? (
		dev-build/cmake
		dev-build/ninja
		dev-util/pkgconf
		llvm-core/clang
		x11-libs/gtk+:3
	)
"

src_install() {
	dodir /opt/flutter
	cp -a . "${ED}/opt/flutter/" || die

	newenvd - 90flutter <<-EOF
		PATH="/opt/flutter/bin"
	EOF
}

pkg_postinst() {
	elog "Add yourself to the flutter group to be able to run flutter:"
	elog "  gpasswd -a <user> flutter"
	elog
	elog "Then re-login (or 'env-update && source /etc/profile') and run:"
	elog "  flutter doctor"
	elog
	elog "The first run downloads the Dart SDK and engine artifacts into"
	elog "/opt/flutter/bin/cache, so network access is required."
}
