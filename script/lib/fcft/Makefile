
GARNAME      = fcft
GARVERSION   = 3.4.1
CATEGORIES   = wayland
MASTER_SITES = https://codeberg.org/dnkl/fcft/releases/download/$(GARVERSION)/
DISTFILES    = $(DISTNAME).tar.gz
LICENSE      = GPL2

DEPENDS = lang/c lib/fontconfig lib/freetype xorg/pixman gtk/harfbuzz

CONFIGURE_SCRIPTS  = meson
BUILD_SCRIPTS      = meson
INSTALL_SCRIPTS    = meson

MESON_CONFIGURE_ARGS = \
	--buildtype=release \
	-Dsvg-backend=nanosvg \

include ../../gar.mk
