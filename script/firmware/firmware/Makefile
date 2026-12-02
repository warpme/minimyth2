
GARNAME    = firmware
CATEGORIES = firmware
LICENSE    =

DESCRIPTION = 
define BLURB
endef

DEPENDS = \
	firmware/linux-firmware         \
	firmware/alsa-sof-firmware      \
	firmware/wireless-regdb         \
	firmware/xr819-firmware         \
	firmware/qca9377-firmware       \
	firmware/brcmfmac43456-firmware \
	firmware/brcmfmac43430-firmware-txt \
	firmware/brcmfmac43455-firmware-txt \
	firmware/brcmfmac4354-firmware-txt  \
	firmware/brcmfmac4335-firmware  \
	firmware/brcmfmac4359-firmware  \
	firmware/brcmfmac6330-firmware  \
	firmware/brcmfmac6334-firmware  \
	firmware/khadas-edge2-firmware  \
	firmware/bt-firmware            \
	firmware/aw859a-firmware        \
	firmware/aic8800_sdio-firmware  \
	firmware/aic8800_usb-firmware   \
	$(if $(filter amlogic-openucode, $(mm_SOFTWARE)), \
		firmware/amlogic-openucode-firmware \
	, \
		firmware/amlogic-meson-vdec-firmware    \
		firmware/amlogic-optee_armtz-firmware   \
		firmware/amlogic-meson-amrisc-firmware) \
	$(if $(filter nouveau, $(mm_GRAPHICS)),firmware/nouveau-firmware) \
	firmware/edid-firmware \
	firmware/s9083s-firmware \
	firmware/rtl8852-firmware \
	firmware/qcs6490-firmware \
	firmware/ap6359sa-firmware \
	firmware/ap6275p-firmware \
	firmware/ap6275s-firmware \
	firmware/sc8280-firmware \
	firmware/qcom-audioreach-firmware \
	firmware/powervr-firmware \

include ../../gar.mk

clean-all:
	@$(foreach dir, $(wildcard ../*-firmware*), $(MAKE) clean clean-all -C $(dir) ; )
	@$(MAKE) clean
	@$(MAKE) clean-all -C ../wireless-regdb
