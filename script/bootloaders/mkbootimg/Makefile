
GARNAME      = mkbootimg
# master git@10.03.2025
GARVERSION   = 17cea80bd5af64e45cdf9e263cad7555030e0e86
CATEGORIES   = net
MASTER_SITES = https://github.com/osm0sis/mkbootimg/archive/
DISTFILES    = $(GARVERSION).zip
PATCHFILES   = 01-hack-to-get-building.patch
LICENSE      = GPL2
WORKSRC      = $(WORKDIR)/$(GARNAME)-$(GARVERSION)

DESCRIPTION =
define BLURB
endef

DEPENDS   = lang/c

BUILD_SCRIPTS   = custom
INSTALL_SCRIPTS = custom


include ../../gar.mk

build-custom:
	@echo "Building..."
	$(MAKE) -C $(WORKSRC) $(BUILD_ARGS)
	@$(MAKECOOKIE)

install-custom:
	@cp -f $(WORKSRC)/{mkbootimg,unpackbootimg} $(DESTDIR)$(bindir)/
	@$(MAKECOOKIE)
