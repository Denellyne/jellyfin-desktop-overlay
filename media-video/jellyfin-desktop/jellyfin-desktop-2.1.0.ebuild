# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

inherit cmake git-r3 xdg

DESCRIPTION="Jellyfin Desktop Client"
HOMEPAGE="https://github.com/jellyfin/jellyfin-desktop"
# SRC_URI="https://github.com/jellyfin/jellyfin-desktop/archive/refs/tags/v2.1.0-pre1.tar.gz"
EGIT_REPO_URI="https://github.com/jellyfin/jellyfin-desktop.git"
EGIT_COMMIT="v2.1.0-pre1"

LICENSE="GPL-2"
SLOT="0"
KEYWORDS=""
IUSE="test"
RESTRICT="!test? ( test )"

# PR="pre1"
# PF="${P}-${PR}"
#
# S="${WORKDIR}/${PF}"

DEPEND="
	dev-libs/fribidi
	dev-libs/libgcrypt
	media-libs/freetype:2
	media-libs/fontconfig
	media-libs/libsdl2
	media-libs/libva
	media-libs/mesa
	net-libs/gnutls
	dev-qt/qtbase:6[gui,widgets,xml]
	dev-qt/qtdeclarative:6
	dev-qt/qtwebengine:6
	dev-qt/qtwayland:6
	x11-libs/libX11
	x11-libs/libXrandr
"
RDEPEND="
	${DEPEND}
	dev-qt/qtwebchannel:6
"
BDEPEND="
	>=dev-build/cmake-3.10
	dev-vcs/git
"

src_configure(){
	local mycmakeargs=(
		-DUSE_STATIC_MPVQT=ON
		-DCOVERAGE=$(usex test ON OFF)
		-DTEST=$(usex test ON OFF)
	)

	cmake_src_configure
}

src_install(){
	default
	cmake_src_install
	DESKTOP_SRC="resources/meta/org.jellyfin.JellyfinDesktop.desktop"
	APPDATA_SRC="resources/meta/org.jellyfin.JellyfinDesktop.appdata.xml"
	ICON_SRC="resources/images/icon.svg"
	insinto usr/share/applications
	doins "${DESKTOP_SRC}"

	insinto usr/share/metainfo
	doins "${APPDATA_SRC}"

	insinto usr/share/icons/hicolor/scalable/apps
	doins "${ICON_SRC}"

	echo "Installed desktop entry, icon, and appdata metadata."

}
pkg_postinst(){
	xdg_icon_cache_update
}
