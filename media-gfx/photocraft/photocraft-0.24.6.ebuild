# Copyright 2026 Argent Linux Developers
# Distributed under the terms of the GNU General Public License v2

EAPI=8

CRATES=""

declare -A GIT_CRATES=(
	[craft-affinity]="https://github.com/storytold/craft-libs;5645472602bd6021c93542c3706c83d58ee1795d;craft-libs-%commit%/crates/affinity"
	[craft-ai-agents]="https://github.com/storytold/craft-ai-integrations;d94a3593adcff504eaaad9e5aee4c84fd2f07a72;craft-ai-integrations-%commit%/crates/app/ai-agents"
	[craft-appkit]="https://github.com/storytold/craft-libs;5645472602bd6021c93542c3706c83d58ee1795d;craft-libs-%commit%/crates/appkit"
	[craft-atomic]="https://github.com/storytold/craft-libs;5645472602bd6021c93542c3706c83d58ee1795d;craft-libs-%commit%/crates/atomic"
	[craft-audio]="https://github.com/storytold/craft-libs;5645472602bd6021c93542c3706c83d58ee1795d;craft-libs-%commit%/crates/audio"
	[craft-automation]="https://github.com/storytold/craft-libs;5645472602bd6021c93542c3706c83d58ee1795d;craft-libs-%commit%/crates/automation"
	[craft-behavior]="https://github.com/storytold/craft-libs;5645472602bd6021c93542c3706c83d58ee1795d;craft-libs-%commit%/crates/behavior"
	[craft-browse]="https://github.com/storytold/craft-libs;5645472602bd6021c93542c3706c83d58ee1795d;craft-libs-%commit%/crates/browse"
	[craft-cloud-ui]="https://github.com/storytold/craft-libs;5645472602bd6021c93542c3706c83d58ee1795d;craft-libs-%commit%/crates/cloud-ui"
	[craft-cms]="https://github.com/storytold/craft-libs;5645472602bd6021c93542c3706c83d58ee1795d;craft-libs-%commit%/crates/cms"
	[craft-codepage]="https://github.com/storytold/craft-libs;5645472602bd6021c93542c3706c83d58ee1795d;craft-libs-%commit%/crates/codepage"
	[craft-color-transform]="https://github.com/storytold/craft-libs;5645472602bd6021c93542c3706c83d58ee1795d;craft-libs-%commit%/crates/color-transform"
	[craft-color-ui]="https://github.com/storytold/craft-libs;5645472602bd6021c93542c3706c83d58ee1795d;craft-libs-%commit%/crates/color-ui"
	[craft-color]="https://github.com/storytold/craft-libs;5645472602bd6021c93542c3706c83d58ee1795d;craft-libs-%commit%/crates/color"
	[craft-control-protocol]="https://github.com/storytold/craft-libs;5645472602bd6021c93542c3706c83d58ee1795d;craft-libs-%commit%/crates/control-protocol"
	[craft-control]="https://github.com/storytold/craft-libs;5645472602bd6021c93542c3706c83d58ee1795d;craft-libs-%commit%/crates/control"
	[craft-crop-geom]="https://github.com/storytold/craft-libs;5645472602bd6021c93542c3706c83d58ee1795d;craft-libs-%commit%/crates/crop-geom"
	[craft-crs]="https://github.com/storytold/craft-libs;5645472602bd6021c93542c3706c83d58ee1795d;craft-libs-%commit%/crates/crs"
	[craft-crw]="https://github.com/storytold/craft-libs;5645472602bd6021c93542c3706c83d58ee1795d;craft-libs-%commit%/crates/crw"
	[craft-dds]="https://github.com/storytold/craft-libs;5645472602bd6021c93542c3706c83d58ee1795d;craft-libs-%commit%/crates/dds"
	[craft-develop-model]="https://github.com/storytold/craft-libs;5645472602bd6021c93542c3706c83d58ee1795d;craft-libs-%commit%/crates/develop-model"
	[craft-develop]="https://github.com/storytold/craft-libs;5645472602bd6021c93542c3706c83d58ee1795d;craft-libs-%commit%/crates/develop"
	[craft-dialogs]="https://github.com/storytold/craft-libs;5645472602bd6021c93542c3706c83d58ee1795d;craft-libs-%commit%/crates/dialogs"
	[craft-docpath]="https://github.com/storytold/craft-libs;5645472602bd6021c93542c3706c83d58ee1795d;craft-libs-%commit%/crates/docpath"
	[craft-draw]="https://github.com/storytold/craft-libs;5645472602bd6021c93542c3706c83d58ee1795d;craft-libs-%commit%/crates/draw"
	[craft-drawingml]="https://github.com/storytold/craft-libs;5645472602bd6021c93542c3706c83d58ee1795d;craft-libs-%commit%/crates/drawingml"
	[craft-eps]="https://github.com/storytold/craft-libs;5645472602bd6021c93542c3706c83d58ee1795d;craft-libs-%commit%/crates/eps"
	[craft-file-formats]="https://github.com/storytold/craft-libs;5645472602bd6021c93542c3706c83d58ee1795d;craft-libs-%commit%/crates/file-formats"
	[craft-flags]="https://github.com/storytold/craft-libs;5645472602bd6021c93542c3706c83d58ee1795d;craft-libs-%commit%/crates/flags"
	[craft-font-catalog]="https://github.com/storytold/craft-libs;5645472602bd6021c93542c3706c83d58ee1795d;craft-libs-%commit%/crates/font-catalog"
	[craft-font-manager]="https://github.com/storytold/craft-libs;5645472602bd6021c93542c3706c83d58ee1795d;craft-libs-%commit%/crates/font-manager"
	[craft-font-os-windows]="https://github.com/storytold/craft-libs;5645472602bd6021c93542c3706c83d58ee1795d;craft-libs-%commit%/crates/font-os-windows"
	[craft-font-store]="https://github.com/storytold/craft-libs;5645472602bd6021c93542c3706c83d58ee1795d;craft-libs-%commit%/crates/font-store"
	[craft-fonts-build]="https://github.com/storytold/craft-libs;5645472602bd6021c93542c3706c83d58ee1795d;craft-libs-%commit%/crates/fonts-build"
	[craft-geom]="https://github.com/storytold/craft-libs;5645472602bd6021c93542c3706c83d58ee1795d;craft-libs-%commit%/crates/geom"
	[craft-heif]="https://github.com/storytold/craft-libs;5645472602bd6021c93542c3706c83d58ee1795d;craft-libs-%commit%/crates/heif"
	[craft-host]="https://github.com/storytold/craft-libs;5645472602bd6021c93542c3706c83d58ee1795d;craft-libs-%commit%/crates/host"
	[craft-i18n]="https://github.com/storytold/craft-libs;5645472602bd6021c93542c3706c83d58ee1795d;craft-libs-%commit%/crates/i18n"
	[craft-idml]="https://github.com/storytold/craft-libs;5645472602bd6021c93542c3706c83d58ee1795d;craft-libs-%commit%/crates/idml"
	[craft-image-codecs]="https://github.com/storytold/craft-libs;5645472602bd6021c93542c3706c83d58ee1795d;craft-libs-%commit%/crates/image-codecs"
	[craft-imaging]="https://github.com/storytold/craft-libs;5645472602bd6021c93542c3706c83d58ee1795d;craft-libs-%commit%/crates/imaging"
	[craft-ipp]="https://github.com/storytold/craft-libs;5645472602bd6021c93542c3706c83d58ee1795d;craft-libs-%commit%/crates/ipp"
	[craft-jpeg]="https://github.com/storytold/craft-libs;5645472602bd6021c93542c3706c83d58ee1795d;craft-libs-%commit%/crates/jpeg"
	[craft-keymap]="https://github.com/storytold/craft-libs;5645472602bd6021c93542c3706c83d58ee1795d;craft-libs-%commit%/crates/keymap"
	[craft-kra]="https://github.com/storytold/craft-libs;5645472602bd6021c93542c3706c83d58ee1795d;craft-libs-%commit%/crates/kra"
	[craft-layers]="https://github.com/storytold/craft-libs;5645472602bd6021c93542c3706c83d58ee1795d;craft-libs-%commit%/crates/layers"
	[craft-media]="https://github.com/storytold/craft-libs;5645472602bd6021c93542c3706c83d58ee1795d;craft-libs-%commit%/crates/media"
	[craft-menu]="https://github.com/storytold/craft-libs;5645472602bd6021c93542c3706c83d58ee1795d;craft-libs-%commit%/crates/menu"
	[craft-metadata]="https://github.com/storytold/craft-libs;5645472602bd6021c93542c3706c83d58ee1795d;craft-libs-%commit%/crates/metadata"
	[craft-naming]="https://github.com/storytold/craft-libs;5645472602bd6021c93542c3706c83d58ee1795d;craft-libs-%commit%/crates/naming"
	[craft-nightly]="https://github.com/storytold/craft-libs;5645472602bd6021c93542c3706c83d58ee1795d;craft-libs-%commit%/crates/nightly"
	[craft-ora]="https://github.com/storytold/craft-libs;5645472602bd6021c93542c3706c83d58ee1795d;craft-libs-%commit%/crates/ora"
	[craft-pages]="https://github.com/storytold/craft-libs;5645472602bd6021c93542c3706c83d58ee1795d;craft-libs-%commit%/crates/pages"
	[craft-palette]="https://github.com/storytold/craft-libs;5645472602bd6021c93542c3706c83d58ee1795d;craft-libs-%commit%/crates/palette"
	[craft-pathops]="https://github.com/storytold/craft-libs;5645472602bd6021c93542c3706c83d58ee1795d;craft-libs-%commit%/crates/pathops"
	[craft-pcraft-bundle]="https://github.com/storytold/craft-libs;5645472602bd6021c93542c3706c83d58ee1795d;craft-libs-%commit%/crates/pcraft-bundle"
	[craft-pcraft-format]="https://github.com/storytold/craft-libs;5645472602bd6021c93542c3706c83d58ee1795d;craft-libs-%commit%/crates/pcraft-format"
	[craft-pdf]="https://github.com/storytold/craft-libs;5645472602bd6021c93542c3706c83d58ee1795d;craft-libs-%commit%/crates/pdf"
	[craft-pdn]="https://github.com/storytold/craft-libs;5645472602bd6021c93542c3706c83d58ee1795d;craft-libs-%commit%/crates/pdn"
	[craft-platform]="https://github.com/storytold/craft-libs;5645472602bd6021c93542c3706c83d58ee1795d;craft-libs-%commit%/crates/platform"
	[craft-plist]="https://github.com/storytold/craft-libs;5645472602bd6021c93542c3706c83d58ee1795d;craft-libs-%commit%/crates/plist"
	[craft-print]="https://github.com/storytold/craft-libs;5645472602bd6021c93542c3706c83d58ee1795d;craft-libs-%commit%/crates/print"
	[craft-psd]="https://github.com/storytold/craft-libs;5645472602bd6021c93542c3706c83d58ee1795d;craft-libs-%commit%/crates/psd"
	[craft-quit]="https://github.com/storytold/craft-libs;5645472602bd6021c93542c3706c83d58ee1795d;craft-libs-%commit%/crates/quit"
	[craft-raw]="https://github.com/storytold/craft-libs;5645472602bd6021c93542c3706c83d58ee1795d;craft-libs-%commit%/crates/raw"
	[craft-review]="https://github.com/storytold/craft-libs;5645472602bd6021c93542c3706c83d58ee1795d;craft-libs-%commit%/crates/review"
	[craft-settings]="https://github.com/storytold/craft-libs;5645472602bd6021c93542c3706c83d58ee1795d;craft-libs-%commit%/crates/settings"
	[craft-stream-codecs]="https://github.com/storytold/craft-libs;5645472602bd6021c93542c3706c83d58ee1795d;craft-libs-%commit%/crates/stream-codecs"
	[craft-svg]="https://github.com/storytold/craft-libs;5645472602bd6021c93542c3706c83d58ee1795d;craft-libs-%commit%/crates/svg"
	[craft-table]="https://github.com/storytold/craft-libs;5645472602bd6021c93542c3706c83d58ee1795d;craft-libs-%commit%/crates/table"
	[craft-tablet]="https://github.com/storytold/craft-libs;5645472602bd6021c93542c3706c83d58ee1795d;craft-libs-%commit%/crates/tablet"
	[craft-testkit]="https://github.com/storytold/craft-libs;5645472602bd6021c93542c3706c83d58ee1795d;craft-libs-%commit%/crates/testkit"
	[craft-text]="https://github.com/storytold/craft-libs;5645472602bd6021c93542c3706c83d58ee1795d;craft-libs-%commit%/crates/text"
	[craft-theme-editor]="https://github.com/storytold/craft-libs;5645472602bd6021c93542c3706c83d58ee1795d;craft-libs-%commit%/crates/theme-editor"
	[craft-theme-store]="https://github.com/storytold/craft-libs;5645472602bd6021c93542c3706c83d58ee1795d;craft-libs-%commit%/crates/theme-store"
	[craft-theme]="https://github.com/storytold/craft-libs;5645472602bd6021c93542c3706c83d58ee1795d;craft-libs-%commit%/crates/theme"
	[craft-tiff]="https://github.com/storytold/craft-libs;5645472602bd6021c93542c3706c83d58ee1795d;craft-libs-%commit%/crates/tiff"
	[craft-time]="https://github.com/storytold/craft-libs;5645472602bd6021c93542c3706c83d58ee1795d;craft-libs-%commit%/crates/time"
	[craft-timeline]="https://github.com/storytold/craft-libs;5645472602bd6021c93542c3706c83d58ee1795d;craft-libs-%commit%/crates/timeline"
	[craft-tracked]="https://github.com/storytold/craft-libs;5645472602bd6021c93542c3706c83d58ee1795d;craft-libs-%commit%/crates/tracked"
	[craft-ui-canvas]="https://github.com/storytold/craft-libs;5645472602bd6021c93542c3706c83d58ee1795d;craft-libs-%commit%/crates/ui-canvas"
	[craft-ui-contract]="https://github.com/storytold/craft-libs;5645472602bd6021c93542c3706c83d58ee1795d;craft-libs-%commit%/crates/ui-contract"
	[craft-ui-macros]="https://github.com/storytold/craft-libs;5645472602bd6021c93542c3706c83d58ee1795d;craft-libs-%commit%/crates/ui-macros"
	[craft-ui-panels]="https://github.com/storytold/craft-libs;5645472602bd6021c93542c3706c83d58ee1795d;craft-libs-%commit%/crates/ui-panels"
	[craft-ui-patterns]="https://github.com/storytold/craft-libs;5645472602bd6021c93542c3706c83d58ee1795d;craft-libs-%commit%/crates/ui-patterns"
	[craft-ui-shell]="https://github.com/storytold/craft-libs;5645472602bd6021c93542c3706c83d58ee1795d;craft-libs-%commit%/crates/ui-shell"
	[craft-ui-widgets]="https://github.com/storytold/craft-libs;5645472602bd6021c93542c3706c83d58ee1795d;craft-libs-%commit%/crates/ui-widgets"
	[craft-ui]="https://github.com/storytold/craft-libs;5645472602bd6021c93542c3706c83d58ee1795d;craft-libs-%commit%/crates/ui"
	[craft-update]="https://github.com/storytold/craft-libs;5645472602bd6021c93542c3706c83d58ee1795d;craft-libs-%commit%/crates/update"
	[craft-wayland]="https://github.com/storytold/craft-libs;5645472602bd6021c93542c3706c83d58ee1795d;craft-libs-%commit%/crates/wayland"
	[craft-webp]="https://github.com/storytold/craft-libs;5645472602bd6021c93542c3706c83d58ee1795d;craft-libs-%commit%/crates/webp"
	[craft-win32]="https://github.com/storytold/craft-libs;5645472602bd6021c93542c3706c83d58ee1795d;craft-libs-%commit%/crates/win32"
	[craft-window]="https://github.com/storytold/craft-libs;5645472602bd6021c93542c3706c83d58ee1795d;craft-libs-%commit%/crates/window"
	[craft-winprint-gdi]="https://github.com/storytold/winprint.rs;64e7afd4d1483512385012c340ecaaaf0f3beb7f;winprint.rs-%commit%/crates/gdi"
	[craft-xcf]="https://github.com/storytold/craft-libs;5645472602bd6021c93542c3706c83d58ee1795d;craft-libs-%commit%/crates/xcf"
	[craft-xml]="https://github.com/storytold/craft-libs;5645472602bd6021c93542c3706c83d58ee1795d;craft-libs-%commit%/crates/xml"
	[craft-zip]="https://github.com/storytold/craft-libs;5645472602bd6021c93542c3706c83d58ee1795d;craft-libs-%commit%/crates/zip"
	[craft]="https://github.com/storytold/craft-libs;5645472602bd6021c93542c3706c83d58ee1795d;craft-libs-%commit%/crates/craft"
	[ecolor]="https://github.com/storytold/egui;c4550042e06a4bb43b2c453464b21e247e295dff;egui-%commit%/crates/ecolor"
	[eframe]="https://github.com/storytold/egui;c4550042e06a4bb43b2c453464b21e247e295dff;egui-%commit%/crates/eframe"
	[egui-wgpu]="https://github.com/storytold/egui;c4550042e06a4bb43b2c453464b21e247e295dff;egui-%commit%/crates/egui-wgpu"
	[egui-winit]="https://github.com/storytold/egui;c4550042e06a4bb43b2c453464b21e247e295dff;egui-%commit%/crates/egui-winit"
	[egui]="https://github.com/storytold/egui;c4550042e06a4bb43b2c453464b21e247e295dff;egui-%commit%/crates/egui"
	[egui_extras]="https://github.com/storytold/egui;c4550042e06a4bb43b2c453464b21e247e295dff;egui-%commit%/crates/egui_extras"
	[egui_glow]="https://github.com/storytold/egui;c4550042e06a4bb43b2c453464b21e247e295dff;egui-%commit%/crates/egui_glow"
	[egui_kittest]="https://github.com/storytold/egui;c4550042e06a4bb43b2c453464b21e247e295dff;egui-%commit%/crates/egui_kittest"
	[emath]="https://github.com/storytold/egui;c4550042e06a4bb43b2c453464b21e247e295dff;egui-%commit%/crates/emath"
	[epaint]="https://github.com/storytold/egui;c4550042e06a4bb43b2c453464b21e247e295dff;egui-%commit%/crates/epaint"
	[epaint_default_fonts]="https://github.com/storytold/egui;c4550042e06a4bb43b2c453464b21e247e295dff;egui-%commit%/crates/epaint_default_fonts"
	[hayro-interpret]="https://github.com/storytold/craft-libs;5645472602bd6021c93542c3706c83d58ee1795d;craft-libs-%commit%/vendor/hayro-interpret"
	[hayro-jbig2]="https://github.com/storytold/craft-libs;5645472602bd6021c93542c3706c83d58ee1795d;craft-libs-%commit%/vendor/hayro-jbig2"
	[hayro-syntax]="https://github.com/storytold/craft-libs;5645472602bd6021c93542c3706c83d58ee1795d;craft-libs-%commit%/vendor/hayro-syntax"
	[hayro]="https://github.com/storytold/craft-libs;5645472602bd6021c93542c3706c83d58ee1795d;craft-libs-%commit%/vendor/hayro"
	[linesweeper]="https://github.com/storytold/craft-libs;5645472602bd6021c93542c3706c83d58ee1795d;craft-libs-%commit%/vendor/linesweeper"
	[vello_common]="https://github.com/storytold/craft-libs;5645472602bd6021c93542c3706c83d58ee1795d;craft-libs-%commit%/vendor/vello_common"
	[vello_cpu]="https://github.com/storytold/craft-libs;5645472602bd6021c93542c3706c83d58ee1795d;craft-libs-%commit%/vendor/vello_cpu"
	[winit]="https://github.com/storytold/winit;3fd7ae64762f82a73b78bd24f453f82c4291067d;winit-%commit%"
	[winprint]="https://github.com/storytold/winprint.rs;96e4a323c54622a05e907c27cb90feb36fb380c7;winprint.rs-%commit%"
)

RUST_MIN_VER="1.95.0"

inherit cargo desktop xdg

DESCRIPTION="Open-source native image editor with layers, masks and PSD/PSB support"
HOMEPAGE="https://github.com/storytold/photocraft"
SRC_URI="
	https://github.com/storytold/photocraft/archive/refs/tags/v${PV}.tar.gz -> ${P}.tar.gz
	http://pkgwork.argentlinux.io/distfiles/${CATEGORY}/${PN}/${P}-crates.tar.xz
	${CARGO_CRATE_URIS}
"

LICENSE="|| ( Apache-2.0 MIT ) BSD ISC MIT OFL-1.1"
LICENSE+="
	Apache-2.0 Apache-2.0-with-LLVM-exceptions BSD-2 BSD Boost-1.0
	CC0-1.0 CDLA-Permissive-2.0 IJG ISC MIT MPL-2.0 OFL-1.1
	UbuntuFontLicense-1.0 Unicode-3.0 ZLIB
"
SLOT="0"
KEYWORDS="amd64"
IUSE="+heif"
RESTRICT="test"

RDEPEND="
	dev-libs/wayland
	x11-libs/libX11
	x11-libs/libXcursor
	x11-libs/libXi
	x11-libs/libxcb
	x11-libs/libxkbcommon[X]
	|| (
		media-libs/vulkan-loader
		media-libs/libglvnd
	)
"

src_prepare() {
	local crate commit dir
	{
		echo "[patch.crates-io]"
		for crate in $(sed -n '/^\[patch\.crates-io\]/,/^\[/s/^\([[:alnum:]_-]\+\) = .*/\1/p' Cargo.toml); do
			[[ -v GIT_CRATES[${crate}] ]] || continue
			IFS=';' read -r _ commit dir _ <<< "${GIT_CRATES[${crate}]}"
			echo "${crate} = { path = \"${WORKDIR}/${dir//%commit%/${commit}}\" }"
		done
	} >> "${ECARGO_HOME}"/config.toml || die
	sed -i '/^\[patch\.crates-io\]/,/^\[/{/^[[:alnum:]_-]\+ = /d}' Cargo.toml || die
	default
}

src_compile() {
	cargo_src_compile -p photocraft -p photocraft-cli $(usev heif "--features heif")
}

src_install() {
	dobin "$(cargo_target_dir)"/photocraft "$(cargo_target_dir)"/photocraft-cli

	domenu packaging/linux/ai.storyteller.photocraft.desktop

	insinto /usr/share/mime/packages
	newins packaging/linux/ai.storyteller.photocraft.mime.xml ai.storyteller.photocraft.xml

	sed -e "s/@VERSION@/${PV}/g" -e "s/@DATE@/2026-12-10/g" \
		packaging/linux/ai.storyteller.photocraft.metainfo.xml.in \
		> "${T}"/ai.storyteller.photocraft.metainfo.xml || die
	insinto /usr/share/metainfo
	doins "${T}"/ai.storyteller.photocraft.metainfo.xml

	insinto /usr/share/icons
	doins -r assets/app-icon/hicolor

	dodoc README.md ATTRIBUTION.md NOTICE
}
