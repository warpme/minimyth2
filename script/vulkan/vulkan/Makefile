
GARNAME    = vulkan
LICENSE    =

DESCRIPTION = 
define BLURB
endef

DEPENDS = \
	vulkan/vulkan-icd-loader \
	vulkan/vulkan-tools \

include ../../gar.mk

clean-all:
	@$(foreach dir, $(wildcard ../vulkan-*), $(MAKE) clean clean-all -C $(dir) ; )
	@$(MAKE) clean
