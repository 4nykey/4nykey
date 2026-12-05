# Copyright 1999-2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

DISTUTILS_USE_PEP517=setuptools
DOCS_BUILDER="sphinx"
PYTHON_COMPAT=( python3_{12..14} )
DOCS_DIR="docs"
inherit distutils-r1 docs
if [[ -z ${PV%%*9999} ]]; then
	inherit git-r3
	EGIT_REPO_URI="https://github.com/tkem/${PN}.git"
else
	MY_PV="913617b"
	[[ -n ${PV%%*_p*} ]] && MY_PV="v${PV}"
	SRC_URI="
		mirror://githubcl/tkem/${PN}/tar.gz/${MY_PV} -> ${P}.tar.gz
	"
	RESTRICT="primaryuri"
	KEYWORDS="~amd64 ~x86"
	S="${WORKDIR}/${PN}-${MY_PV#v}"
fi

DESCRIPTION="RFC 3986-compliant URI parsing, classification and composition"
HOMEPAGE="
	https://github.com/tkem/uritools/
	https://pypi.org/project/uritools/
"

LICENSE="MIT"
SLOT="0"

EPYTEST_PLUGINS=()
distutils_enable_tests pytest
