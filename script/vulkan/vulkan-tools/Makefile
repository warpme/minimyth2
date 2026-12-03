
GARNAME      = Vulkan-Tools
GARVERSION   = 1.4.369
CATEGORIES   = vulkan
MASTER_SITES = https://github.com/KhronosGroup/Vulkan-Tools/archive/refs/tags/
DISTFILES    = v$(GARVERSION).tar.gz
LICENSE      = GPL2

DEPENDS = lang/c wayland/wayland-core vulkan/vulkan-headers

BUILDDEPS = opengl/glslang devel/ninja python3/python lib/SPIRV-tools wayland/wayland-protocols vulkan/vulkan-headers

WORKBLD = $(WORKSRC)_build

CONFIGURE_SCRIPTS = $(WORKBLD)/cmake
BUILD_SCRIPTS     = $(WORKBLD)/Makefile
INSTALL_SCRIPTS   = $(WORKBLD)/Makefile

CMAKE_CONFIGURE_ARGS = \
	-DCMAKE_VERBOSE_MAKEFILE="OFF" \
	-DBUILD_ICD=OFF \

include ../../gar.mk
