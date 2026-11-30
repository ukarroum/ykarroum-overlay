# Copyright 2026 Yassir Karroum
# Distributed under the terms of the GNU General Public License v2

EAPI=8

inherit desktop xdg

MY_P="arduino-ide_${PV}_Linux_64bit"

DESCRIPTION="Arduino IDE 2, the open-source Arduino development environment"
HOMEPAGE="https://github.com/arduino/arduino-ide"
SRC_URI="https://github.com/arduino/arduino-ide/releases/download/${PV}/${MY_P}.zip"
S="${WORKDIR}/${MY_P}"

# The IDE itself is AGPL-3; bundled arduino-cli, language server, clangd and
# Electron/Chromium carry their own licenses.
LICENSE="AGPL-3"
SLOT="0"
KEYWORDS="amd64"
RESTRICT="bindist mirror strip"

RDEPEND="
	app-accessibility/at-spi2-core:2
	dev-libs/expat
	dev-libs/glib:2
	dev-libs/nspr
	dev-libs/nss
	media-libs/alsa-lib
	media-libs/mesa
	net-print/cups
	sys-apps/dbus
	x11-libs/cairo
	x11-libs/gdk-pixbuf:2
	x11-libs/gtk+:3
	x11-libs/libdrm
	x11-libs/libX11
	x11-libs/libXcomposite
	x11-libs/libXdamage
	x11-libs/libXext
	x11-libs/libXfixes
	x11-libs/libXrandr
	x11-libs/libxcb
	x11-libs/libxkbcommon
	x11-libs/pango
"
BDEPEND="app-arch/unzip"

QA_PREBUILT="opt/arduino-ide-2/*"

src_install() {
	local dest="/opt/arduino-ide-2"

	dodir "${dest}"
	cp -a . "${ED}${dest}/" || die

	fperms 4711 "${dest}/chrome-sandbox"
	dosym -r "${dest}/arduino-ide" /usr/bin/arduino-ide2

	nonfatal newicon -s 512 resources/app/resources/icons/512x512.png arduino-ide2.png \
		|| ewarn "icon not found, fix the path"

	make_desktop_entry "arduino-ide2 %U" "Arduino IDE 2" arduino-ide2 \
		"Development;IDE;Electronics;"
}

pkg_postinst() {
	xdg_pkg_postinst

	elog "To upload sketches over serial you must be in the 'uucp' group:"
	elog "    gpasswd -a <user> uucp"
	elog "Boards with udev-dependent USB access (e.g. some clones, DFU) may"
	elog "also need extra udev rules, see dev-embedded/platformio-udev-rules."
}
