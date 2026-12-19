
GARNAME      = aml-bootscipts-vendor-uboot2023.01
GARVERSION   = 2026-12-18
CATEGORIES   = bootloaders
MASTER_SITES = 
DISTFILES    = \
  boot.scr \
  boot.scr.src \
  bootscript \
  bootscript.src \
  mk-recovery-img.sh \
  vendor-noscript-install.sh \
  vendor-noscript.env.src \

WORKSRC      = $(WORKDIR)

LICENSE = GPL2

DESCRIPTION =
define BLURB
endef

BUILD_SCRIPTS   = 
INSTALL_SCRIPTS = bootloader
CLEAN_SCRIPTS   = bootloader

include ../../gar.mk

install-bootloader:
	@mkdir -p $(DESTDIR)/boot
	@cp -f $(WORKSRC)/boot.scr                   $(DESTDIR)/boot/
	@cp -f $(WORKSRC)/bootscript                 $(DESTDIR)/boot/
	@cp -f $(WORKSRC)/bootscript.src             $(DESTDIR)/boot/
	@cp -f $(WORKSRC)/vendor-noscript-install.sh $(DESTDIR)/boot/
	@cp -f $(WORKSRC)/vendor-noscript.env.src    $(DESTDIR)/boot/
	@mkdir -p $(DESTDIR)/boot/board-config
	@cp -rf   $(WORKSRC)/../../files/board*.config $(DESTDIR)/boot/board-config/
	@# do not do $(MAKECOOKIE) as reinstall-board uses this install also to reinstall board files

clean-bootloader:
	@rm -f  $(DESTDIR)/boot/{boot.scr,bootscript,bootscript.src,vendor-noscript-install.sh,vendor-noscript.env.src}
	@rm -rf $(DESTDIR)/boot/board-config*

clean-all: clean-bootloader cookieclean downloadclean
