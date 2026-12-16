
GARNAME      = xserver-xorg-server
GARVERSION   = 26.1.0
CATEGORIES   = $(CATEGORY)
MASTER_SITES = https://gitlab.freedesktop.org/xorg/xserver/-/archive/xorg-server-$(GARVERSION)/
DISTFILES    = $(DISTNAME).tar.bz2
LICENSE      = $(GARNAME)
$(GARNAME)_LICENSE_TEXT = $(WORKSRC)/COPYING

DESCRIPTION = 
define BLURB
endef

DEPENDS  = lang/c lib/openssl \
	$(CATEGORY)/xorgproto \
	$(CATEGORY)/font-util \
	$(CATEGORY)/libdrm \
	$(CATEGORY)/libxcvt \
	$(CATEGORY)/libpciaccess \
	$(CATEGORY)/libX11 \
	$(CATEGORY)/libXau \
	$(CATEGORY)/libXfont \
	$(CATEGORY)/libXfont2 \
	$(CATEGORY)/libxkbfile \
	$(CATEGORY)/libepoxy \
	$(CATEGORY)/pixman \
	$(CATEGORY)/util-macros \
	$(CATEGORY)/xtrans \
	opengl/opengl \

ifneq ($(DESTIMG),build)
DEPENDS += system/eudev
endif

BUILDDEPS = \
	$(CATEGORY)/xorg-sgml-doctools

CATEGORY := $(shell basename $(shell dirname $(shell pwd)))

CONFIGURE_SCRIPTS  = meson
BUILD_SCRIPTS      = meson
INSTALL_SCRIPTS    = meson

MESON_CONFIGURE_ARGS = \
	--buildtype=release \
	-Dc_args="['-Wno-error=array-bounds', '-Wno-stringop-truncation']" \

GAR_EXTRA_CONF += $(CATEGORY)/xorg/package-api.mk
include ../../gar.mk

