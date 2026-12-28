
GARNAME      = foot
GARVERSION   = 1.29.0
CATEGORIES   = wayland
MASTER_SITES = https://codeberg.org/dnkl/foot/releases/download/$(GARVERSION)/
DISTFILES    = $(DISTNAME).tar.gz
LICENSE      = GPL2

DEPENDS = lang/c lib/fontconfig lib/freetype xorg/pixman xorg/libxkbcommon lib/fcft lib/tllist

CONFIGURE_SCRIPTS  = meson
BUILD_SCRIPTS      = meson
INSTALL_SCRIPTS    = meson

MESON_CONFIGURE_ARGS = \
	--buildtype=release \

include ../../gar.mk
