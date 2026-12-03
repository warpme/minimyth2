
GARNAME    = vulkan
LICENSE    =

DESCRIPTION = 
define BLURB
endef

DEPENDS = \
	vulkan/vulkan-icd-loader \
	vulkan/vulkan-tools \
	vulkan/vkmark \

include ../../gar.mk

clean-all:
	@$(foreach dir, $(wildcard ../vulkan-* ../vkmark ), $(MAKE) clean clean-all -C $(dir) ; )
	@$(MAKE) clean
