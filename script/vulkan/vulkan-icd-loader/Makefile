
GARNAME      = Vulkan-Loader
GARVERSION   = 1.4.369
CATEGORIES   = vulkan
MASTER_SITES = https://github.com/KhronosGroup/Vulkan-Loader/archive/refs/tags/
DISTFILES    = v$(GARVERSION).tar.gz
LICENSE      = GPL2

DEPENDS = lang/c

BUILDDEPS = python3/python-lxml wayland/wayland-core vulkan/vulkan-headers

WORKBLD = $(WORKSRC)_build

CONFIGURE_SCRIPTS = $(WORKBLD)/cmake
BUILD_SCRIPTS     = $(WORKBLD)/Makefile
INSTALL_SCRIPTS   = $(WORKBLD)/Makefile

CMAKE_CONFIGURE_ARGS = \
	-DCMAKE_VERBOSE_MAKEFILE="OFF" \

include ../../gar.mk
