# Copyright 2019 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

inherit systemd udev

DESCRIPTION="Argent config files"
HOMEPAGE="https://argentlinux.io"
#SRC_URI=""

LICENSE="GPL-2"
SLOT="0"
KEYWORDS="amd64 x86"
IUSE="+dracut debug microcode plymouth +sddm vbox"

DEPEND=""
RDEPEND="
	dracut? (
		sys-kernel/dracut )
	microcode? (
		sys-firmware/intel-microcode )
	debug? (
		dev-debug/strace )
	plymouth? (
		sys-boot/plymouth )
	"

S="${FILESDIR}"

src_prepare() {
	default
}

src_install() {
	if use dracut ; then
		insinto /etc/dracut.conf.d/
		doins "${FILESDIR}"/argent-dracut.conf
		use plymouth || sed -i 's/ plymouth / /' "${ED}"/etc/dracut.conf.d/argent-dracut.conf || die
	fi

	keepdir /etc/sudoers.d
	fperms 0750 /etc/sudoers.d

	if use sddm ; then
		insinto /etc/sddm.conf.d/
		doins "${FILESDIR}"/00argent.conf
	fi

	# Adding argent-vbox-state.conf that can take two values only:
	# 0 or 1
	# 1 represents enabled state of argent-config-vbox.service
	# 0 represents disabled state of argent-config-vbox.service
	# Default is: 1
	addread /etc/argent-vbox/
	if [ -e "/etc/argent-vbox/argent-vbox-state.conf" ] ; then
		mapfile -t ARGENT_VBOX_STATE < /etc/argent-vbox/argent-vbox-state.conf
	else
		insinto /etc/argent-vbox/
		doins "${FILESDIR}"/argent-vbox-state.conf
	fi

	if [ "${ARGENT_VBOX_STATE}" != "0" ] ; then
		insinto /etc/argent-vbox/
		ewarn "The state cannot be read"
		ewarn "State is: ${ARGENT_VBOX_STATE}"
	else
		ewarn "Argent VBOX service is on disabled state: 0"
		ewarn "argent-vbox-state.conf will not be overwritten"
	fi

	unset ARGENT_VBOX_STATE

	systemd_dounit "${FILESDIR}"/argent-config-vbox.service

	insinto /etc/systemd/resolved.conf.d/
	newins "${FILESDIR}"/00-argent-resolved.conf 00-argent.conf

	udev_dorules "${FILESDIR}"/71-argent-nvidia.rules

	insinto /usr/lib/modprobe.d
	doins "${FILESDIR}"/argent-watchdog.conf

	insinto /usr/lib/sysctl.d
	doins "${FILESDIR}"/10-argent.conf
}

pkg_preinst() {
	sed -i 's/splash//g' /etc/default/grub
}

pkg_postinst() {
	if use vbox ; then 
		mapfile -t ARGENT_VBOX_STATE < /etc/argent-vbox/argent-vbox-state.conf
	fi

	if use vbox && [ "${ARGENT_VBOX_STATE}" = "1" ] ; then
		systemctl enable argent-config-vbox
	fi

	unset ARGENT_VBOX_STATE

	udev_reload
}

pkg_postrm() {
	systemctl disable argent-config-vbox
	udev_reload
}
