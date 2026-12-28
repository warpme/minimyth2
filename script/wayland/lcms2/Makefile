
GARNAME      = lcms2
GARVERSION   = 2.20
CATEGORIES   = wayland
MASTER_SITES = https://github.com/mm2/Little-CMS/releases/download/lcms$(GARVERSION)/
DISTFILES    = $(DISTNAME).tar.gz
LICENSE      = GPL2

DEPENDS = lang/c lib/libjpeg-turbo lib/libtiff

CONFIGURE_SCRIPTS = $(WORKSRC)/configure
BUILD_SCRIPTS     = $(WORKSRC)/Makefile
INSTALL_SCRIPTS   = $(WORKSRC)/Makefile

CONFIGURE_ARGS = $(DIRPATHS) --build=$(GARBUILD) --host=$(GARHOST) --prefix="$(prefix)" \

include ../../gar.mk

post-install:
	@rm -f $(DESTDIR)$(libdir)/liblcms2.la
	@$(MAKECOOKIE)
