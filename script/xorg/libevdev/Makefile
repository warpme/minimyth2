
GARNAME      = libevdev
GARVERSION   = 1.14.0
CATEGORIES   = xorg
MASTER_SITES = http://www.freedesktop.org/software/$(GARNAME)/
DISTFILES    = $(DISTNAME).tar.xz
LICENSE      = $(GARNAME)
$(GARNAME)_LICENSE_TEXT = $(WORKSRC)/COPYING
DESCRIPTION = 
define BLURB
endef

DEPENDS = lang/c xorg/xorgproto

CONFIGURE_SCRIPTS  = meson
BUILD_SCRIPTS      = meson
INSTALL_SCRIPTS    = meson

MESON_CONFIGURE_ARGS = \
	--buildtype=release \
	-Ddocumentation=disabled \
	-Dtests=disabled \

include ../../gar.mk
