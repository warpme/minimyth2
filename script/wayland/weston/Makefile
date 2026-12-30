
GARNAME      = weston
GARVERSION   = 16.0.93
CATEGORIES   = wayland
MASTER_SITES = https://gitlab.freedesktop.org/wayland/weston/-/releases/$(GARVERSION)/downloads/
DISTFILES    = $(DISTNAME).tar.xz
LICENSE      = $(GARNAME)
$(GARNAME)_LICENSE_TEXT = $(WORKSRC)/COPYING

DESCRIPTION =
define BLURB
endef

DEPENDS = lang/c \
	wayland/wayland-core \
	wayland/libdecor \
	xorg/libxkbcommon \
	lib/libinput \
	xorg/pixman \
	xorg/libdrm \
	lib/pam \
	gtk/cairo \
	lib/libpng \
	lib/libjpeg-turbo \
	opengl/opengl \
	gtk/pango \
	xorg/libX11 \
	xorg/libxcb \
	lib/dbus \
	xorg/libXcursor \
	utils/seatd \
	wayland/lcms2 \

CONFIGURE_SCRIPTS  = meson
BUILD_SCRIPTS      = meson
INSTALL_SCRIPTS    = meson

MESON_CONFIGURE_ARGS = \
	--buildtype=release \
	-D backend-drm="true" \
	-D backend-headless="false" \
	-D backend-rdp="false" \
	-D backend-vnc="false" \
	-D backend-pipewire="false" \
	-D backend-default="drm" \
	-D xwayland="false" \
	-D systemd="false" \
	-D shell-desktop="true" \
	-D shell-ivi="false" \
	-D shell-kiosk="false" \
	-D image-webp="false" \
	-D tools="debug,info,terminal" \
	-D demo-clients="false" \
	-D simple-clients="egl,dmabuf-egl" \
	-D test-junit-xml="false" \
	-D doc="false" \
	-D shell-lua=false \
	-D renderer-vulkan=false \

include ../../gar.mk

clean-all:
	@rm -rf $(DESTDIR)$(libdir)/weston*
	@rm -rf $(DESTDIR)$(libexecdir)/weston*
	@rm -rf $(DESTDIR)$(libdir)/libweston*
	@rm -rf $(DESTDIR)$(bindir)/weston*
	@rm -rf $(DESTDIR)$(datadir)/libweston-*
	@rm -rf $(DESTDIR)$(datadir)/wayland-sessions
	@rm -rf $(DESTDIR)$(datadir)/weston
