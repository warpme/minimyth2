
GARNAME      = u-boot-tools
# 2026.10 GA
GARVERSION   = 5508406582f6f7120dce0c4b3059819a41788db2
CATEGORIES   = bootloaders
MASTER_SITES = https://github.com/u-boot/u-boot/archive/
DISTFILES    = $(GARVERSION).zip
WORKSRC      = $(WORKDIR)/u-boot-$(GARVERSION)

DESCRIPTION =
define BLURB
endef

DEPENDS   = lang/c lib/openssl

CONFIGURE_SCRIPTS   = custom
BUILD_SCRIPTS       = custom
INSTALL_SCRIPTS     = custom

include ../../gar.mk
include ../../python3/python/package-api.mk

BUILD_ARGS = \
	CROSS_COMPILE=$(compiler_prefix) \
	ARCH=$(GARCH_FAMILY) \

configure-custom:
	@$(MAKE) -C $(WORKSRC) tools-only_defconfig
	@$(MAKECOOKIE)

build-custom:
	@$(call PYTHON3_SET_BUILD_SYSCONF)
	@$(BUILD_ARGS) $(MAKE) $(PARALLELMFLAGS) -C $(WORKSRC) $(PARALLELMFLAGS) tools-all
	@$(call PYTHON3_SET_MAIN_SYSCONF)
	@$(MAKECOOKIE)

install-custom:
	@cp -f $(WORKSRC)/tools/{mk{,env}image,env/fw_printenv,img2srec,dumpimage,netconsole,jtagconsole,ncb,kwboot} \
	  $(DESTDIR)$(bindir)/
	@ln -srf $(DESTDIR)$(bindir)/fw_printenv $(DESTDIR)$(bindir)/fw_setenv
	@$(MAKECOOKIE)

clean-all:
	@rm -f $(DESTDIR)$(bindir)/{mk{,env}image,fw_printenv,fw_setenv,img2srec,dumpimage,netconsole,jtagconsole,ncb,kwboot}
