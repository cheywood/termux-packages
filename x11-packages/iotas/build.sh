TERMUX_PKG_HOMEPAGE="https://TODO"
TERMUX_PKG_DESCRIPTION="TODO"
TERMUX_PKG_LICENSE="GPL-3.0-or-later"
TERMUX_PKG_MAINTAINER="@TODO"
TERMUX_PKG_VERSION="2026.11"
TERMUX_PKG_REVISION=1
TERMUX_PKG_SRCURL=git+https://gitlab.gnome.org/World/iotas
TERMUX_PKG_SHA256=SKIP_CHECKSUM
TERMUX_PKG_GIT_BRANCH=termux-native
TERMUX_PKG_DISABLE_GIR=false
TERMUX_PKG_AUTO_UPDATE=false
TERMUX_PKG_DEPENDS="glib, gtk4, libadwaita, gtksourceview5, pybind11, python-pip, python-lxml, python"
TERMUX_PKG_BUILD_DEPENDS="blueprint-compiler, g-ir-scanner, glib-cross"
TERMUX_PKG_PYTHON_COMMON_BUILD_DEPS="pybind11"
TERMUX_PKG_PYTHON_RUNTIME_DEPS="pygtkspellcheck, requests, markdown-it-py, linkify-it-py, mdit-py-plugins, pypandoc, packaging"

termux_step_pre_configure() {
	termux_setup_gir
	termux_setup_glib_cross_pkg_config_wrapper
	termux_setup_bpc
}
