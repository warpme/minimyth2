
GARNAME      = libdecor
GARVERSION   = 0.2.5
CATEGORIES   = wayland
MASTER_SITES = https://gitlab.freedesktop.org/libdecor/libdecor/-/archive/$(GARVERSION)/
DISTFILES    = $(DISTNAME).tar.gz
LICENSE      = GPL2

DEPENDS = lang/c

BUILDDEPS = wayland/wayland-protocols

CONFIGURE_SCRIPTS  = meson
BUILD_SCRIPTS      = meson
INSTALL_SCRIPTS    = meson

MESON_CONFIGURE_ARGS = \
	--buildtype=release \
	-Dgtk=disabled \
	-Ddemo=false \

include ../../gar.mk
