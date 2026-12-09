# Copyright 2026 Argent Linux Developers
# Distributed under the terms of the GNU General Public License v2

EAPI=8

inherit autotools

DESCRIPTION="Lightweight TLS/DTLS and cryptography library written in C"
HOMEPAGE="https://www.wolfssl.com https://github.com/wolfSSL/wolfssl"
SRC_URI="https://github.com/wolfSSL/wolfssl/archive/refs/tags/v${PV}-stable.tar.gz -> ${P}.tar.gz"
S="${WORKDIR}/${P}-stable"

LICENSE="GPL-3+"
SLOT="0/46"
KEYWORDS="~amd64"
IUSE="test"
RESTRICT="!test? ( test )"

BDEPEND="test? ( dev-libs/openssl )"

DOCS=( ChangeLog.md README.md )

src_prepare() {
	default

	sed -i -e '\|^if test "\$ENABLED_DISTRO" = "yes"$|,\|^else$|{\|enable_static=yes|d}' configure.ac || die
	sed -i -e '\|^autoreconf|d' autogen.sh || die
	./autogen.sh || die
	eautoreconf
}

src_configure() {
	local myeconfargs=(
		--enable-distro
		$(use_enable test crypttests)
		$(use_enable test examples)
	)
	econf "${myeconfargs[@]}"
}

src_test() {
	local -x AM_BWRAPPED=yes
	local -x WOLFSSL_EXTERNAL_TEST=0
	default
}

src_install() {
	default
	find "${ED}" -name '*.la' -delete || die
}
