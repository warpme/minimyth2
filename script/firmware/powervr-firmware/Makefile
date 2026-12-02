
# firmware required file
FW_BIN = rogue_36.56.104.183_v1.fw

GARNAME      = powervr-firmware
GARVERSION   = $(FW_BIN)
CATEGORIES   = firmware
MASTER_SITES = https://gitlab.freedesktop.org/imagination/linux-firmware/-/raw/powervr/powervr/
DISTFILES    = $(FW_BIN)
LICENSE      =
DESCRIPTION  =
define BLURB
endef

WORKSRC = $(WORKDIR)

DEPENDS = lang/c

INSTALL_SCRIPTS = custom

include ../../gar.mk

install-custom:
	@mkdir -p $(DESTDIR)$(elibdir)/firmware/powervr
	@cp -Rdf $(WORKDIR)/$(FW_BIN) $(DESTDIR)$(elibdir)/firmware/powervr
	@$(MAKECOOKIE)

clean-all: clean
	@rm -rf $(DESTDIR)$(elibdir)/firmware/powervr/$(FW_BIN)
