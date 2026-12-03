
GARNAME      = assimp
GARVERSION   = 6.0.6
CATEGORIES   = lib
MASTER_SITES = https://github.com/assimp/assimp/archive/
DISTFILES    = v$(GARVERSION).tar.gz
LICENSE      = GPL2

DEPENDS = lang/c

WORKBLD = $(WORKSRC)_build

CONFIGURE_SCRIPTS = $(WORKBLD)/cmake
BUILD_SCRIPTS     = $(WORKBLD)/Makefile
INSTALL_SCRIPTS   = $(WORKBLD)/Makefile

CMAKE_CONFIGURE_ARGS = \
	-DCMAKE_VERBOSE_MAKEFILE="OFF" \
	-DASSIMP_BUILD_ZLIB="ON" \

include ../../gar.mk
