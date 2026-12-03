
GARNAME      = glm
GARVERSION   = 1.0.3
CATEGORIES   = opengl
MASTER_SITES = https://github.com/g-truc/glm/archive/refs/tags/
DISTFILES    = $(GARVERSION).tar.gz
LICENSE      = GPL2

DEPENDS = lang/c

WORKBLD = $(WORKSRC)_build

CONFIGURE_SCRIPTS = $(WORKBLD)/cmake
BUILD_SCRIPTS     = $(WORKBLD)/Makefile
INSTALL_SCRIPTS   = $(WORKBLD)/Makefile

CMAKE_CONFIGURE_ARGS = \
	-DCMAKE_VERBOSE_MAKEFILE="OFF" \

include ../../gar.mk
