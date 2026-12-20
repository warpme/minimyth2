
export SOC_TYPE
export mm_U-BOOT_BOARD_TYPE
export mm_U-BOOT_BOARD_DEFCONFIG
export FIP_BOARD

WORKSRC      = $(WORKDIR)
LICENSE      = GPL2
DESCRIPTION  =
define BLURB
endef

BUILDDEPS = bootloaders/mkbootimg

INSTALL_SCRIPTS += bootloader
CLEAN_SCRIPTS   += bootloader

include ../../gar.mk

MK_RECOVERY_IMG=../aml-bootscipts-vendor-uboot2023.01/files/mk-recovery-img.sh

U-BOOT-AML = $(DESTDIR)$(libdir)/u-boot/$(SOC_TYPE)/$(mm_U-BOOT_BOARD_TYPE)/u-boot.uimg

$(U-BOOT-AML):
	@$(MAKE) clean install  -C ../u-boot-aml
	@$(MAKECOOKIE)

# dealing with cases when we are not chainloading mainline u-boot.
# in such cases car mm_U-BOOT_BOARD_DEFCONFIG is empty.
ifneq ($(mm_U-BOOT_BOARD_DEFCONFIG),)
install-bootloader:  $(U-BOOT-AML)
	@cp -f $(U-BOOT-AML) $(DESTDIR)/boot/u-boot.uimg
else
install-bootloader:
endif
	@$(MAKE) clean-all install -C ../aml-bootscipts-vendor-uboot2023.01
	@mkdir -p $(DESTDIR)/boot
	@cp -f $(WORKSRC)/boot.config $(DESTDIR)/boot/
	@cp -f $(WORKSRC)/install-howto.txt $(DESTDIR)/boot/
	@mkdir -p $(DESTDIR)/boot/board-config
	@cp -rf   $(WORKSRC)/$(mm_U-BOOT_BOARD_TYPE).config $(DESTDIR)/boot/board-config/
	@cp -f $(WORKSRC)/minimyth.conf $(DESTDIR)/boot/minimyth.conf
	@echo "--------------------------------------"
	@echo "creating recovery.img and dtb.img for bootstrap install ..."
	@echo " "
	@echo "command: $(MK_RECOVERY_IMG) $(DESTDIR)/boot/Image $(DESTDIR)/boot/dtbs/amlogic/$(BOARD_DTB) $(WORKSRC)/$(mm_U-BOOT_BOARD_TYPE).config /dev/mmcblk0p2 $(DESTDIR)/boot"
	@echo " "
	@$(MK_RECOVERY_IMG) $(DESTDIR)/boot/Image $(DESTDIR)/boot/dtbs/amlogic/$(BOARD_DTB) $(WORKSRC)/$(mm_U-BOOT_BOARD_TYPE).config /dev/mmcblk0p2 $(DESTDIR)/boot
	@echo " "
	@echo "--------------------------------------"
	@# do not do $(MAKECOOKIE) as reinstall-board uses this install also to reinstall board files

clean-bootloader:
	@$(MAKE) clean-all -C ../aml-bootscipts-vendor-uboot2023.01
	@rm -rf $(DESTDIR)/boot/board-config/$(mm_U-BOOT_BOARD_TYPE).config
	@rm -f  $(DESTDIR)/boot/boot.config
	@rm -f  $(DESTDIR)/boot/minimyth.conf
	@rm -f  $(DESTDIR)/boot/u-boot.uimg
	@rm -f  $(DESTDIR)/boot/dtb.img
	@rm -f  $(DESTDIR)/boot/recovery.img
	@rm -f  $(DESTDIR)/boot/install-howto.txt

clean-all: clean-bootloader cookieclean downloadclean
	@$(MAKE) clean-all -C ../aml-bootscipts-vendor-uboot2023.01
