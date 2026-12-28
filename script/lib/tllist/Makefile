
GARNAME      = tllist
GARVERSION   = 1.1.0
CATEGORIES   = wayland
MASTER_SITES = https://codeberg.org/dnkl/tllist/releases/download/$(GARVERSION)/
DISTFILES    = $(DISTNAME).tar.gz
LICENSE      = GPL2

DEPENDS = lang/c

CONFIGURE_SCRIPTS  = meson
BUILD_SCRIPTS      = meson
INSTALL_SCRIPTS    = meson

MESON_CONFIGURE_ARGS = \
	--buildtype=release \

include ../../gar.mk
