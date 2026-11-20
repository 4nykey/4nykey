# Copyright 1999-2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

FONT_SRCDIR=src
FONTMAKE_EXTRA_ARGS=( "--fea-include-dir ./${FONT_SRCDIR}" )
# https://github.com/notofonts/notofonts.github.io/raw/main/fontrepos.json
SRC_URI="
mirror://githubcl/notofonts/adlam/tar.gz/525273b -> noto-adlam-525273b.tar.gz
mirror://githubcl/notofonts/ahom/tar.gz/f08a1b5 -> noto-ahom-f08a1b5.tar.gz
mirror://githubcl/notofonts/anatolian-hieroglyphs/tar.gz/4e85b05 -> noto-anatolian-hieroglyphs-4e85b05.tar.gz
mirror://githubcl/notofonts/arabic/tar.gz/f1ba474b -> noto-arabic-f1ba474b.tar.gz
mirror://githubcl/notofonts/armenian/tar.gz/3d3807b -> noto-armenian-3d3807b.tar.gz
mirror://githubcl/notofonts/avestan/tar.gz/14d4926 -> noto-avestan-14d4926.tar.gz
mirror://githubcl/notofonts/balinese/tar.gz/1bc3069 -> noto-balinese-1bc3069.tar.gz
mirror://githubcl/notofonts/bamum/tar.gz/bc0b15f -> noto-bamum-bc0b15f.tar.gz
mirror://githubcl/notofonts/bassa-vah/tar.gz/20f52ea -> noto-bassa-vah-20f52ea.tar.gz
mirror://githubcl/notofonts/batak/tar.gz/69c9408 -> noto-batak-69c9408.tar.gz
mirror://githubcl/notofonts/bengali/tar.gz/77700fdc -> noto-bengali-77700fdc.tar.gz
mirror://githubcl/notofonts/bhaiksuki/tar.gz/e419aa5 -> noto-bhaiksuki-e419aa5.tar.gz
mirror://githubcl/notofonts/brahmi/tar.gz/7bf6fbe -> noto-brahmi-7bf6fbe.tar.gz
mirror://githubcl/notofonts/buginese/tar.gz/c4a3d38 -> noto-buginese-c4a3d38.tar.gz
mirror://githubcl/notofonts/buhid/tar.gz/e0c7aa8 -> noto-buhid-e0c7aa8.tar.gz
mirror://githubcl/notofonts/canadian-aboriginal/tar.gz/1d47c5bf -> noto-canadian-aboriginal-1d47c5bf.tar.gz
mirror://githubcl/notofonts/carian/tar.gz/5fe1cbe -> noto-carian-5fe1cbe.tar.gz
mirror://githubcl/notofonts/caucasian-albanian/tar.gz/5f766c8 -> noto-caucasian-albanian-5f766c8.tar.gz
mirror://githubcl/notofonts/chakma/tar.gz/b220332 -> noto-chakma-b220332.tar.gz
mirror://githubcl/notofonts/cham/tar.gz/6010a6a -> noto-cham-6010a6a.tar.gz
mirror://githubcl/notofonts/cherokee/tar.gz/61fab1b -> noto-cherokee-61fab1b.tar.gz
mirror://githubcl/notofonts/chorasmian/tar.gz/dc59828 -> noto-chorasmian-dc59828.tar.gz
mirror://githubcl/notofonts/coptic/tar.gz/b7c5917 -> noto-coptic-b7c5917.tar.gz
mirror://githubcl/notofonts/cuneiform/tar.gz/1ce983e -> noto-cuneiform-1ce983e.tar.gz
mirror://githubcl/notofonts/cypriot/tar.gz/67dc8eb -> noto-cypriot-67dc8eb.tar.gz
mirror://githubcl/notofonts/cypro-minoan/tar.gz/d4ab691 -> noto-cypro-minoan-d4ab691.tar.gz
mirror://githubcl/notofonts/deseret/tar.gz/a01348c -> noto-deseret-a01348c.tar.gz
mirror://githubcl/notofonts/devanagari/tar.gz/7810f785 -> noto-devanagari-7810f785.tar.gz
mirror://githubcl/notofonts/dives-akuru/tar.gz/ee8a347a -> noto-dives-akuru-ee8a347a.tar.gz
mirror://githubcl/notofonts/dogra/tar.gz/c3d8397 -> noto-dogra-c3d8397.tar.gz
mirror://githubcl/notofonts/duployan/tar.gz/1a1c8d7 -> noto-duployan-1a1c8d7.tar.gz
mirror://githubcl/notofonts/egyptian-hieroglyphs/tar.gz/209775d -> noto-egyptian-hieroglyphs-209775d.tar.gz
mirror://githubcl/notofonts/elbasan/tar.gz/5fb7e7b -> noto-elbasan-5fb7e7b.tar.gz
mirror://githubcl/notofonts/elymaic/tar.gz/ad53e99 -> noto-elymaic-ad53e99.tar.gz
mirror://githubcl/notofonts/ethiopic/tar.gz/47adb33 -> noto-ethiopic-47adb33.tar.gz
mirror://githubcl/notofonts/georgian/tar.gz/ac0c343 -> noto-georgian-ac0c343.tar.gz
mirror://githubcl/notofonts/glagolitic/tar.gz/5bbffba -> noto-glagolitic-5bbffba.tar.gz
mirror://githubcl/notofonts/gothic/tar.gz/5898d20 -> noto-gothic-5898d20.tar.gz
mirror://githubcl/notofonts/grantha/tar.gz/0557583 -> noto-grantha-0557583.tar.gz
mirror://githubcl/notofonts/gujarati/tar.gz/dc1aa99 -> noto-gujarati-dc1aa99.tar.gz
mirror://githubcl/notofonts/gunjala-gondi/tar.gz/889452f -> noto-gunjala-gondi-889452f.tar.gz
mirror://githubcl/notofonts/gurmukhi/tar.gz/67dffb3 -> noto-gurmukhi-67dffb3.tar.gz
mirror://githubcl/notofonts/hanifi-rohingya/tar.gz/c3ff5ee -> noto-hanifi-rohingya-c3ff5ee.tar.gz
mirror://githubcl/notofonts/hanunoo/tar.gz/c62ad8c -> noto-hanunoo-c62ad8c.tar.gz
mirror://githubcl/notofonts/hatran/tar.gz/6f67c67 -> noto-hatran-6f67c67.tar.gz
mirror://githubcl/notofonts/hebrew/tar.gz/3d63973 -> noto-hebrew-3d63973.tar.gz
mirror://githubcl/notofonts/hentaigana/tar.gz/3aa4d30 -> noto-hentaigana-3aa4d30.tar.gz
mirror://githubcl/notofonts/imperial-aramaic/tar.gz/84e4b80 -> noto-imperial-aramaic-84e4b80.tar.gz
mirror://githubcl/notofonts/indic-siyaq-numbers/tar.gz/5947823 -> noto-indic-siyaq-numbers-5947823.tar.gz
mirror://githubcl/notofonts/inscriptional-pahlavi/tar.gz/8df8691 -> noto-inscriptional-pahlavi-8df8691.tar.gz
mirror://githubcl/notofonts/inscriptional-parthian/tar.gz/a0e5235 -> noto-inscriptional-parthian-a0e5235.tar.gz
mirror://githubcl/notofonts/javanese/tar.gz/a3587de -> noto-javanese-a3587de.tar.gz
mirror://githubcl/notofonts/kaithi/tar.gz/7a82a0a -> noto-kaithi-7a82a0a.tar.gz
mirror://githubcl/notofonts/kawi/tar.gz/d608375 -> noto-kawi-d608375.tar.gz
mirror://githubcl/notofonts/kannada/tar.gz/21adadc -> noto-kannada-21adadc.tar.gz
mirror://githubcl/notofonts/kayah-li/tar.gz/b8d935d -> noto-kayah-li-b8d935d.tar.gz
mirror://githubcl/notofonts/kharoshthi/tar.gz/2cf4f7b -> noto-kharoshthi-2cf4f7b.tar.gz
mirror://githubcl/notofonts/khitan-small-script/tar.gz/0afd119d -> noto-khitan-small-script-0afd119d.tar.gz
mirror://githubcl/notofonts/khmer/tar.gz/a44f559 -> noto-khmer-a44f559.tar.gz
mirror://githubcl/notofonts/khojki/tar.gz/14a035a -> noto-khojki-14a035a.tar.gz
mirror://githubcl/notofonts/khudawadi/tar.gz/f65d9cd -> noto-khudawadi-f65d9cd.tar.gz
mirror://githubcl/notofonts/lao/tar.gz/452bd56 -> noto-lao-452bd56.tar.gz
mirror://githubcl/notofonts/latin-greek-cyrillic/tar.gz/ffaec0a75 -> noto-latin-greek-cyrillic-ffaec0a75.tar.gz
mirror://githubcl/notofonts/lepcha/tar.gz/4b67447 -> noto-lepcha-4b67447.tar.gz
mirror://githubcl/notofonts/limbu/tar.gz/2beb394 -> noto-limbu-2beb394.tar.gz
mirror://githubcl/notofonts/linear-a/tar.gz/a548281 -> noto-linear-a-a548281.tar.gz
mirror://githubcl/notofonts/linear-b/tar.gz/5eed8a3 -> noto-linear-b-5eed8a3.tar.gz
mirror://githubcl/notofonts/lisu/tar.gz/db1313c -> noto-lisu-db1313c.tar.gz
mirror://githubcl/notofonts/lycian/tar.gz/cc57d96 -> noto-lycian-cc57d96.tar.gz
mirror://githubcl/notofonts/lydian/tar.gz/ef1ac2a -> noto-lydian-ef1ac2a.tar.gz
mirror://githubcl/notofonts/mahajani/tar.gz/a985902 -> noto-mahajani-a985902.tar.gz
mirror://githubcl/notofonts/makasar/tar.gz/77b6d1c -> noto-makasar-77b6d1c.tar.gz
mirror://githubcl/notofonts/malayalam/tar.gz/cd430d8 -> noto-malayalam-cd430d8.tar.gz
mirror://githubcl/notofonts/mandaic/tar.gz/ca91a8e -> noto-mandaic-ca91a8e.tar.gz
mirror://githubcl/notofonts/manichaean/tar.gz/851970b -> noto-manichaean-851970b.tar.gz
mirror://githubcl/notofonts/marchen/tar.gz/05e62d5 -> noto-marchen-05e62d5.tar.gz
mirror://githubcl/notofonts/masaram-gondi/tar.gz/ec3632c -> noto-masaram-gondi-ec3632c.tar.gz
mirror://githubcl/notofonts/math/tar.gz/50579ac1 -> noto-math-50579ac1.tar.gz
mirror://githubcl/notofonts/mayan-numerals/tar.gz/6787b06 -> noto-mayan-numerals-6787b06.tar.gz
mirror://githubcl/notofonts/medefaidrin/tar.gz/262a251 -> noto-medefaidrin-262a251.tar.gz
mirror://githubcl/notofonts/meetei-mayek/tar.gz/2640bff -> noto-meetei-mayek-2640bff.tar.gz
mirror://githubcl/notofonts/mende-kikakui/tar.gz/df70f7a -> noto-mende-kikakui-df70f7a.tar.gz
mirror://githubcl/notofonts/meroitic/tar.gz/f5b271b -> noto-meroitic-f5b271b.tar.gz
mirror://githubcl/notofonts/miao/tar.gz/a2da389 -> noto-miao-a2da389.tar.gz
mirror://githubcl/notofonts/modi/tar.gz/d608eb5 -> noto-modi-d608eb5.tar.gz
mirror://githubcl/notofonts/mongolian/tar.gz/8b720aa -> noto-mongolian-8b720aa.tar.gz
mirror://githubcl/notofonts/mro/tar.gz/2a2be88 -> noto-mro-2a2be88.tar.gz
mirror://githubcl/notofonts/multani/tar.gz/8133f6c -> noto-multani-8133f6c.tar.gz
mirror://githubcl/notofonts/music/tar.gz/4a20607 -> noto-music-4a20607.tar.gz
mirror://githubcl/notofonts/myanmar/tar.gz/db312d1 -> noto-myanmar-db312d1.tar.gz
mirror://githubcl/notofonts/nabataean/tar.gz/d0e1fa7 -> noto-nabataean-d0e1fa7.tar.gz
mirror://githubcl/notofonts/nag-mundari/tar.gz/234fceb -> noto-nag-mundari-234fceb.tar.gz
mirror://githubcl/notofonts/nandinagari/tar.gz/297eb4f -> noto-nandinagari-297eb4f.tar.gz
mirror://githubcl/notofonts/nastaliq/tar.gz/3396f46 -> noto-nastaliq-3396f46.tar.gz
mirror://githubcl/notofonts/new-tai-lue/tar.gz/fcf219c -> noto-new-tai-lue-fcf219c.tar.gz
mirror://githubcl/notofonts/newa/tar.gz/176f0e4 -> noto-newa-176f0e4.tar.gz
mirror://githubcl/notofonts/nko/tar.gz/f36bc83 -> noto-nko-f36bc83.tar.gz
mirror://githubcl/notofonts/nushu/tar.gz/35e5722 -> noto-nushu-35e5722.tar.gz
mirror://githubcl/notofonts/nyiakeng-puachue-hmong/tar.gz/6d64132 -> noto-nyiakeng-puachue-hmong-6d64132.tar.gz
mirror://githubcl/notofonts/ogham/tar.gz/bcb34af -> noto-ogham-bcb34af.tar.gz
mirror://githubcl/notofonts/ol-chiki/tar.gz/8f540f5 -> noto-ol-chiki-8f540f5.tar.gz
mirror://githubcl/notofonts/old-hungarian/tar.gz/662fd4a -> noto-old-hungarian-662fd4a.tar.gz
mirror://githubcl/notofonts/old-hungarian-ui/tar.gz/e348d44 -> noto-old-hungarian-ui-e348d44.tar.gz
mirror://githubcl/notofonts/old-italic/tar.gz/97a3304 -> noto-old-italic-97a3304.tar.gz
mirror://githubcl/notofonts/old-north-arabian/tar.gz/ed9c650 -> noto-old-north-arabian-ed9c650.tar.gz
mirror://githubcl/notofonts/old-permic/tar.gz/3c9df9d -> noto-old-permic-3c9df9d.tar.gz
mirror://githubcl/notofonts/old-persian/tar.gz/cea0080 -> noto-old-persian-cea0080.tar.gz
mirror://githubcl/notofonts/old-sogdian/tar.gz/f032f3b -> noto-old-sogdian-f032f3b.tar.gz
mirror://githubcl/notofonts/old-south-arabian/tar.gz/ebb3b78 -> noto-old-south-arabian-ebb3b78.tar.gz
mirror://githubcl/notofonts/old-turkic/tar.gz/072f5f3 -> noto-old-turkic-072f5f3.tar.gz
mirror://githubcl/notofonts/old-uyghur/tar.gz/1ad8f0b -> noto-old-uyghur-1ad8f0b.tar.gz
mirror://githubcl/notofonts/oriya/tar.gz/8383f20 -> noto-oriya-8383f20.tar.gz
mirror://githubcl/notofonts/osage/tar.gz/8b953cf -> noto-osage-8b953cf.tar.gz
mirror://githubcl/notofonts/osmanya/tar.gz/6627329 -> noto-osmanya-6627329.tar.gz
mirror://githubcl/notofonts/ottoman-siyaq-numbers/tar.gz/6373a4e -> noto-ottoman-siyaq-numbers-6373a4e.tar.gz
mirror://githubcl/notofonts/pahawh-hmong/tar.gz/3a2d053 -> noto-pahawh-hmong-3a2d053.tar.gz
mirror://githubcl/notofonts/palmyrene/tar.gz/0984392 -> noto-palmyrene-0984392.tar.gz
mirror://githubcl/notofonts/pau-cin-hau/tar.gz/4d8c5b8 -> noto-pau-cin-hau-4d8c5b8.tar.gz
mirror://githubcl/notofonts/phags-pa/tar.gz/9e791eb -> noto-phags-pa-9e791eb.tar.gz
mirror://githubcl/notofonts/phoenician/tar.gz/9a00968 -> noto-phoenician-9a00968.tar.gz
mirror://githubcl/notofonts/psalter-pahlavi/tar.gz/f4b4641 -> noto-psalter-pahlavi-f4b4641.tar.gz
mirror://githubcl/notofonts/rejang/tar.gz/0003f57 -> noto-rejang-0003f57.tar.gz
mirror://githubcl/notofonts/runic/tar.gz/d5da626 -> noto-runic-d5da626.tar.gz
mirror://githubcl/notofonts/samaritan/tar.gz/b57b178 -> noto-samaritan-b57b178.tar.gz
mirror://githubcl/notofonts/saurashtra/tar.gz/91b8e90 -> noto-saurashtra-91b8e90.tar.gz
mirror://githubcl/notofonts/sharada/tar.gz/91cef2b -> noto-sharada-91cef2b.tar.gz
mirror://githubcl/notofonts/shavian/tar.gz/2a4edd6 -> noto-shavian-2a4edd6.tar.gz
mirror://githubcl/notofonts/siddham/tar.gz/9ccd4e5 -> noto-siddham-9ccd4e5.tar.gz
mirror://githubcl/notofonts/sign-writing/tar.gz/d108e6f4 -> noto-sign-writing-d108e6f4.tar.gz
mirror://githubcl/notofonts/sinhala/tar.gz/4b714b3 -> noto-sinhala-4b714b3.tar.gz
mirror://githubcl/notofonts/sogdian/tar.gz/ebdbbb8 -> noto-sogdian-ebdbbb8.tar.gz
mirror://githubcl/notofonts/sora-sompeng/tar.gz/565966c -> noto-sora-sompeng-565966c.tar.gz
mirror://githubcl/notofonts/soyombo/tar.gz/b0603b4 -> noto-soyombo-b0603b4.tar.gz
mirror://githubcl/notofonts/sundanese/tar.gz/0c70a43 -> noto-sundanese-0c70a43.tar.gz
mirror://githubcl/notofonts/sunuwar/tar.gz/2d685e7 -> noto-sunuwar-2d685e7.tar.gz
mirror://githubcl/notofonts/syloti-nagri/tar.gz/6c855cf -> noto-syloti-nagri-6c855cf.tar.gz
mirror://githubcl/notofonts/symbols/tar.gz/c42cbaee -> noto-symbols-c42cbaee.tar.gz
mirror://githubcl/notofonts/syriac/tar.gz/f60a947 -> noto-syriac-f60a947.tar.gz
mirror://githubcl/notofonts/tagalog/tar.gz/2a82d2b -> noto-tagalog-2a82d2b.tar.gz
mirror://githubcl/notofonts/tagbanwa/tar.gz/0f5d0bd -> noto-tagbanwa-0f5d0bd.tar.gz
mirror://githubcl/notofonts/tai-le/tar.gz/77b1141 -> noto-tai-le-77b1141.tar.gz
mirror://githubcl/notofonts/tai-tham/tar.gz/e7f3462 -> noto-tai-tham-e7f3462.tar.gz
mirror://githubcl/notofonts/tai-viet/tar.gz/35b4d77 -> noto-tai-viet-35b4d77.tar.gz
mirror://githubcl/notofonts/takri/tar.gz/da41dbc -> noto-takri-da41dbc.tar.gz
mirror://githubcl/notofonts/tamil/tar.gz/d2a9200 -> noto-tamil-d2a9200.tar.gz
mirror://githubcl/notofonts/tangsa/tar.gz/f81af64 -> noto-tangsa-f81af64.tar.gz
mirror://githubcl/notofonts/tangut/tar.gz/8a255e6 -> noto-tangut-8a255e6.tar.gz
mirror://githubcl/notofonts/telugu/tar.gz/39b9a68 -> noto-telugu-39b9a68.tar.gz
mirror://githubcl/notofonts/thaana/tar.gz/b4e4f7c -> noto-thaana-b4e4f7c.tar.gz
mirror://githubcl/notofonts/thai/tar.gz/9ef4bbf -> noto-thai-9ef4bbf.tar.gz
mirror://githubcl/notofonts/tibetan/tar.gz/35b3d81 -> noto-tibetan-35b3d81.tar.gz
mirror://githubcl/notofonts/tifinagh/tar.gz/aeb343e -> noto-tifinagh-aeb343e.tar.gz
mirror://githubcl/notofonts/tirhuta/tar.gz/51d268f -> noto-tirhuta-51d268f.tar.gz
mirror://githubcl/notofonts/todhri/tar.gz/4314929 -> noto-todhri-4314929.tar.gz
mirror://githubcl/notofonts/toto/tar.gz/07b7778 -> noto-toto-07b7778.tar.gz
mirror://githubcl/notofonts/ugaritic/tar.gz/7c0da78 -> noto-ugaritic-7c0da78.tar.gz
mirror://githubcl/notofonts/vai/tar.gz/22fc59f -> noto-vai-22fc59f.tar.gz
mirror://githubcl/notofonts/vithkuqi/tar.gz/27aeb70 -> noto-vithkuqi-27aeb70.tar.gz
mirror://githubcl/notofonts/wancho/tar.gz/956b5a4 -> noto-wancho-956b5a4.tar.gz
mirror://githubcl/notofonts/warang-citi/tar.gz/78d1597 -> noto-warang-citi-78d1597.tar.gz
mirror://githubcl/notofonts/yezidi/tar.gz/9d8aad9 -> noto-yezidi-9d8aad9.tar.gz
mirror://githubcl/notofonts/yi/tar.gz/bf10763 -> noto-yi-bf10763.tar.gz
mirror://githubcl/notofonts/zanabazar-square/tar.gz/316101b -> noto-zanabazar-square-316101b.tar.gz
mirror://githubcl/notofonts/znamenny/tar.gz/f7b6c39 -> noto-znamenny-f7b6c39.tar.gz
"
RESTRICT="primaryuri"
KEYWORDS="~amd64"
S="${WORKDIR}"
inherit fontmake

DESCRIPTION="A WIP versions of the noto fonts"
HOMEPAGE="https://notofonts.github.io"

LICENSE="OFL-1.1"
SLOT="0"
IUSE="clean-as-you-go +variable"
BDEPEND="
	variable? ( app-misc/yq )
"

src_prepare() {
	echo 'buildVariable: false' >> todhri-4314929/sources/config-serif-todhri.yaml || die
	rm todhri-4314929/sources/NotoSerifTodhri-Regular.designspace || die
	use variable && export SKIP_VF="$(grep -rl 'buildVariable.*false' \
		--include=config-*.yaml | xargs yq -r '.sources[]' | grep -v NotoSansThaiLoopedUI)"
	use clean-as-you-go && HELPER_ARGS=( clean )
	mkdir -p ${FONT_SRCDIR}
	cp -f -t ${FONT_SRCDIR} -rl */sources/*
	rm -f "${FONT_SRCDIR}/NotoSansMultani-Regular (Autosaved).glyphs"
	fontmake_src_prepare
}
