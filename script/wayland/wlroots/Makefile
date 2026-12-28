
GARNAME      = wlroots
GARVERSION   = 0.20.3
CATEGORIES   = $(CATEGORY)
MASTER_SITES = https://gitlab.freedesktop.org/wlroots/wlroots/-/archive/$(GARVERSION)/
DISTFILES    = $(GARVERSION).tar.gz
LICENSE      = $(GARNAME)
$(GARNAME)_LICENSE_TEXT = $(WORKSRC)/LICENSE

DESCRIPTION = 
define BLURB
endef

DEPENDS = lang/c \
	lib/libinput \
	xorg/libxkbcommon \
	opengl/opengl \
	xorg/pixman \
	utils/seatd \
	wayland/lcms2 \

CONFIGURE_SCRIPTS  = meson
BUILD_SCRIPTS      = meson
INSTALL_SCRIPTS    = meson

MESON_CONFIGURE_ARGS = \
	--buildtype=release \
	-D examples="false" \
	-D xwayland="disabled" \
	-D color-management="enabled" \
	-D werror=false \

include ../../gar.mk
