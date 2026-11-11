# Copyright 1999-2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

PYTHON_COMPAT=( python3_{12..14} )
PYTHON_REQ_USE='threads(+)'
PLOCALES="
ca cs de el en_GB es eu fr it ja ko nn pl pt pt_BR pt_PT ru sv zh
"
EGIT_REPO_URI="https://github.com/${PN^}/${PN}.git"
inherit toolchain-funcs plocale python-any-r1 waf-utils desktop xdg
inherit git-r3
if [[ -n ${PV%%*9999} ]]; then
	MY_PV="f744b5f"
	[[ -n ${PV%%*_p20*} ]] && MY_PV="$(ver_rs 2 '-')"
	EGIT_COMMIT="${MY_PV/_/-}"
	KEYWORDS="~amd64"
fi

DESCRIPTION="Digital Audio Workstation"
HOMEPAGE="https://ardour.org/"

LICENSE="GPL-2"
SLOT="${PV%%.*}"
IUSE="
alsa bindist bundled-libs dbus debug doc jack hid nls pulseaudio phone-home
sanitize vst websockets
cpu_flags_x86_avx
cpu_flags_x86_avx512f
cpu_flags_x86_sse
"
REQUIRED_USE="
	|| ( alsa jack pulseaudio )
	cpu_flags_x86_avx? ( cpu_flags_x86_sse )
	cpu_flags_x86_avx512f? ( cpu_flags_x86_sse )
	dbus? ( alsa )
"

RDEPEND="
	dev-cpp/gtkmm:2.4
	sci-libs/fftw:3.0=[threads]
	media-libs/flac:=
	media-libs/libogg
	media-libs/fontconfig
	alsa? ( media-libs/alsa-lib )
	media-libs/aubio:=
	dev-libs/libsigc++:2
	dev-libs/libxml2:2
	media-libs/libsamplerate
	media-libs/lv2
	media-libs/suil[gtk2]
	media-libs/lilv
	media-libs/liblrdf
	net-misc/curl
	media-libs/libsndfile
	sys-libs/readline:0=
	virtual/libusb:1
	jack? ( virtual/jack )
	pulseaudio? ( media-libs/libpulse )
	!bundled-libs? (
		media-libs/libltc
		hid? ( dev-libs/hidapi )
		>=media-sound/fluidsynth-2.0.1
	)
	media-libs/liblo
	media-libs/taglib:=
	media-libs/vamp-plugin-sdk
	media-libs/rubberband:=
	sys-apps/util-linux
	websockets? ( net-libs/libwebsockets:= )
	dbus? ( sys-apps/dbus )
"
DEPEND="
	${RDEPEND}
"
BDEPEND="
	${PYTHON_DEPS}
	dev-libs/boost
	nls? ( sys-devel/gettext )
	doc? ( app-text/doxygen )
"

pkg_setup() {
	python-any-r1_pkg_setup
}

src_prepare() {
	default
	python_fix_shebang "${S}"/wscript
	python_fix_shebang "${S}"/waf

	my_lcmsg() {
		rm -f {gtk2_ardour,gtk2_ardour/appdata,libs/ardour,libs/gtkmm2ext,libs/tk/ytk}/po/${1}.po
	}
	plocale_for_each_disabled_locale my_lcmsg

	sed -e 's:AudioEditing:X-&:' -i gtk2_ardour/ardour.desktop.in
	sed -e 's:share/appdata:share/metainfo:' -i gtk2_ardour/wscript
	grep -rl '/\<lib\>' | xargs sed -e "s:/\<lib\>:/$(get_libdir):g" -i
	sed -e "/obj\.target/s:${PN}\.xml:${PN}${SLOT}.xml:" -i gtk2_ardour/wscript
	# no qm-dsp, libaaf
	sed -e 's:USE_EXTERNAL_LIBS:DONT_&:' -i libs/qm-dsp/wscript
	sed -e 's:USE_EXTERNAL_LIBS:DONT_&:' -i {libs/aaf,session_utils}/wscript

	local _c=()
	sed \
		-e "/define_name =/ s:\<FPU_AVX_FMA_SUPPORT\>:$(usex cpu_flags_x86_avx '' 'NO_')&:" \
		-e "/define_name =/ s:\<FPU_AVX512F_SUPPORT\>:$(usex cpu_flags_x86_avx512f '' 'NO_')&:" \
		-i wscript

	sed -e "s:Name=Ardour:& ${SLOT}:" -i gtk2_ardour/ardour.desktop.in
}

src_configure() {
	my_use() {
		usex $1 '' --no-${2:-${1}}
	}
	tc-export AR CC CPP CXX RANLIB
	local myconf=(
		--configdir=/etc
		--freedesktop
		--noconfirm
		--versioned
		--keepflags
		--with-backends="dummy,$(usev alsa),$(usev jack),$(usev pulseaudio)"
		$(my_use vst lxvst)
		$(my_use vst vst3)
		$(my_use nls)
		$(my_use phone-home)
		$(my_use cpu_flags_x86_sse fpu-optimization)
		$(usex bindist '--freebie' '')
		$(usex debug '--debug-symbols --rt-alloc-debug' '')
		$(usex sanitize '--address-sanitizer' '')
		$(usex bundled-libs '' '--use-external-libs')
		$(usex doc '--docs' '')
		--ptformat
	)

	waf-utils_src_configure "${myconf[@]}"
}

src_compile() {
	waf-utils_src_compile
	use nls && waf-utils_src_compile i18n
}

src_install() {
	waf-utils_src_install

	mv ${PN}.1 ${PN}${SLOT}.1 || die
	doman ${PN}${SLOT}.1

	for s in 16 22 32 48 256 512; do
		newicon -s ${s} gtk2_ardour/resources/Ardour-icon_${s}px.png ardour${SLOT}.png
	done
	domenu build/gtk2_ardour/ardour${SLOT}.desktop
	insinto /usr/share/mime/packages
	doins build/gtk2_ardour/ardour${SLOT}.xml
}

pkg_postinst() {
	xdg_pkg_postinst

	elog "Please do _not_ report problems with the package to ${PN} upstream."
	elog "If you think you've found a bug, check the upstream binary package"
	elog "before you report anything to upstream."
}
