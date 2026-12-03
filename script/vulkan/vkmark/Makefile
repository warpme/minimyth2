
GARNAME      = vkmark
GARVERSION   = 2025.01
CATEGORIES   = vulkan
MASTER_SITES = https://github.com/vkmark/vkmark/archive/refs/tags/
DISTFILES    = $(GARVERSION).tar.gz
LICENSE      = GPL2

DEPENDS = lang/c vulkan/vulkan-icd-loader opengl/glm lib/assimp

BUILDDEPS =  wayland/wayland-protocols vulkan/vulkan-headers

CONFIGURE_SCRIPTS  = meson
BUILD_SCRIPTS      = meson
INSTALL_SCRIPTS    = meson

MESON_CONFIGURE_ARGS = \
	--buildtype=release \

include ../../gar.mk
