
GARNAME      = mesa-git

# head @17.12.2026
GARVERSION   = 973b7361daee166a1d60abd6c565cf449c9bd7de
# head @14.12.2026
# GARVERSION   = 5a809b0061ec55db8a02846770d17491a1fbfedb

MASTER_SITES = https://gitlab.freedesktop.org/mesa/mesa/-/archive/$(GARVERSION)/
DISTFILES    = mesa-$(DISTNAME).tar.bz2

ifeq (0,1)
PATCHFILES  += 0001-pvr-honour-explicit-DRM-modifier-plane-offset-on-image-import.patch
# https://gitlab.freedesktop.org/mesa/mesa/-/merge_requests/47288
PATCHFILES  += 0010-pco-add-different-flags-for-UBO-SSBO-robustness.patch
PATCHFILES  += 0011-pvr-pass-robustness-when-creating-PDS-vertex-attrib-programs.patch
PATCHFILES  += 0012-pvr-use-per-pipeline-stage-robustness-information.patch
PATCHFILES  += 0013-pvr-pdsc-add-draw_indexed_robust_indirect-program-interface-and-wiring.patch
PATCHFILES  += 0014-pvr-remember-the-bound-index-buffer-size.patch
PATCHFILES  += 0015-pvr-implement-non-indirect-index-buffer-robust-access.patch
PATCHFILES  += 0016-pvr-implement-indirect-index-buffer-robust-access.patch
PATCHFILES  += 0017-pvr-advertise-EXT_pipeline_robustness.patch
# misc improvements
PATCHFILES  += 0018-pco-gate-2D-sampling-of-3D-images-on-sampler2DViewOf3D.patch
endif

# jernejsk https://github.com/jernejsk/mesa/commits/a733-pvr/ @10.12.2026
ifeq (1,1)
PATCHFILES  += 0040-pvr-implement-VK_EXT_pipeline_robustness.patch
PATCHFILES  += 0041-pvr-keep-render-target-datasets-around-for-reuse.patch
PATCHFILES  += 0042-pvr-cache-the-generated-end-of-tile-and-load-op-prog.patch
PATCHFILES  += 0043-pvr-winsys-keep-freed-GEM-buffers-for-reuse.patch
PATCHFILES  += 0044-pvr-reuse-the-per-stage-scratch-buffers-and-dynamic-.patch
PATCHFILES  += 0045-pvr-point-null-descriptors-at-real-resources.patch
PATCHFILES  += 0046-pvr-read-only-the-fragment-state-that-is-dynamic-fro.patch
PATCHFILES  += 0047-pco-skip-the-coverage-check-and-ISP-feedback-for-sin.patch
PATCHFILES  += 0048-pco-only-build-the-sample-data-words-a-texture-fetch.patch
PATCHFILES  += 0049-pvr-carve-small-command-buffer-allocations-out-of-ar.patch
PATCHFILES  += 0050-nir-add-load_ubo_promoted_pco.patch
PATCHFILES  += 0051-pvr-keep-draw-constant-uniform-buffer-ranges-in-shar.patch
PATCHFILES  += 0052-pvr-honour-explicit-DRM-format-modifier-plane-layout.patch
PATCHFILES  += 0053-pco-wait-for-a-fetch-where-its-result-is-first-neede.patch
PATCHFILES  += 0054-pco-pvr-keep-immediates-without-a-constant-register-.patch
PATCHFILES  += 0055-pco-swap-commutative-float-operands-instead-of-copyi.patch
PATCHFILES  += 0056-pco-fold-a-saturate-into-the-op-that-produces-its-op.patch
PATCHFILES  += 0057-pvr-stop-draining-the-queue-before-every-submit.patch
PATCHFILES  += 0058-pco-add-debug-switches-for-the-shared-register-pools.patch
PATCHFILES  += 0059-pco-schedule-vertex-shaders-for-register-pressure.patch
PATCHFILES  += 0060-pco-read-shared-registers-in-place.patch
PATCHFILES  += 0061-WIP-sized-descriptor-programs.patch
PATCHFILES  += 0062-pco-ra-keep-fetch-sources-live-until-the-result-is-u.patch
PATCHFILES  += 0063-pco-gate-2D-sampling-of-3D-images-on-sampler2DViewOf.patch
PATCHFILES  += 0064-pco-skip-sample-position-handling-without-sample-sha.patch
PATCHFILES  += 0065-pco-dual-issue-float-ops-in-main-ALU-groups.patch
PATCHFILES  += 0066-pco-only-fetch-the-texture-channels-that-are-read.patch
PATCHFILES  += 0067-pco-issue-fragment-shader-texture-reads-early.patch
PATCHFILES  += 0068-pco-NaN-preserving-fmin-fmax-in-two-groups.patch
PATCHFILES  += 0069-pco-turn-fadd-with-a-floored-source-into-fmad-when-n.patch
PATCHFILES  += 0070-pco-dual-issue-mbyp.patch
PATCHFILES  += 0071-pco-fold-pixel-output-writes-into-the-producing-inst.patch
PATCHFILES  += 0072-pvr-compress-color-render-targets.patch
endif

WORKSRC      = $(WORKDIR)/mesa-$(GARVERSION)
CATEGORIES   = $(CATEGORY)

DESCRIPTION = 
define BLURB
endef

ifneq ($(DESTIMG),build)
# deps for target
DEPENDS =                      \
	lang/c                 \
	lang/cxx               \
	lib/expat              \
	X11/libva-minimal      \
	devel/llvm             \
	devel/libelf           \
	python2/python-mako    \
	xorg/xorgproto         \
	xorg/libdrm            \
	xorg/libX11            \
	xorg/libxcb            \
	xorg/libXdamage        \
	xorg/libXext           \
	xorg/libXfixes         \
	xorg/libXxf86vm        \
	xorg/libxshmfence      \
	wayland/wayland-protocols \
	wayland/wayland-core   \
	system/eudev           \
	devel/llvm             \

BUILDDEPS  = \
	lib/libxml2          \
	python3/python       \
	python3/python-ply   \
	python3/python-mako  \
	python3/python-pyyaml \
	devel/meson          \
	xorg/xorgproto       \
	xorg/libxshmfence    \
	wayland/wayland-core \
	opengl/glslang       \
	devel/llvm           \
	opengl/mesa-git      \

else
# deps for build
DEPENDS =                    \
	lib/libxml2          \
	python3/python       \
	python3/python-ply   \
	python3/python-mako  \
	python3/python-pyyaml \
	devel/meson          \
	opengl/glslang       \
	devel/llvm           \
	lib/SPIRV-LLVM-Translator \
	xorg/libdrm            \

endif

PWD := $(shell pwd)
CATEGORY := $(shell basename $(shell dirname $(shell pwd)))

CONFIGURE_SCRIPTS  = meson
BUILD_SCRIPTS      = meson
INSTALL_SCRIPTS    = meson

MESON_CONFIGURE_ARGS_BUILD = \
	-Dglvnd=disabled \
	-Dgallium-drivers=iris \
	-Dplatforms= \
	-Dglx=disabled \
	-Dvulkan-drivers=imagination \
	-Dinstall-mesa-clc=true \
	-Dtools=panfrost \
	-Dprecomp-compiler=enabled \
	-Dinstall-precomp-compiler=true \
	-Dshared-llvm=disabled \
	-Dgallium-rusticl=false \
	-Dpanfrost-rust=false \

MESON_CONFIGURE_ARGS = \
	--buildtype=release \
	-D dri-drivers-path="/usr/lib/dri" \
	-D va-libs-path="$(libdir)" \
	-D shared-llvm=enabled \
	-D gbm=enabled \
	-D glx=dri \
	-D egl=enabled \
	-D gles1=enabled \
	-D gles2=enabled \
	-D glvnd=disabled \
	-D b_lto=false \
	-D b_ndebug=true \
	-D cpp_link_args="-L$(build_DESTDIR)$(build_libdir)/glibc-nptl/" \
	-D platforms=x11,wayland \
	-D vulkan-drivers=amd,intel \
	-D gallium-rusticl=false \
	-D microsoft-clc=disabled \
	-D llvm=enabled \
	-D mesa-clc=system \
	-D gallium-rusticl=disabled \
	-D panfrost-rust=false \

include ../../gar.mk

ifeq ($(GARCH),armv7)
MESON_CONFIGURE_ARGS += \
	-D gallium-drivers=swrast,lima,panfrost,vc4,v3d \
	-D gallium-va=disabled \
	-D vulkan-drivers= \
	-D precomp-compiler=system \
	-D c_args="-mfpu=neon -mfloat-abi=softfp" \

else
ifeq ($(GARCH),armv8)
MESON_CONFIGURE_ARGS += \
	-D gallium-drivers=lima,panfrost,vc4,v3d,freedreno,zink \
	-D gallium-va=disabled \
	-D vulkan-drivers=imagination \
	-D precomp-compiler=system \
	-D gallium-rusticl=false \

else
MESON_CONFIGURE_ARGS += \
	-D gallium-drivers=radeonsi,iris,crocus,nouveau \
	-D gallium-va=enabled \
	-D video-codecs=all_free \

endif
endif

post-install:
	@sed 's|prefix=.*|prefix=/usr\nlibdir=\$${prefix}/lib|g' -i $(DESTDIR)$(libdir)/pkgconfig/dri.pc
	@files="dri.pc egl.pc gbm.pc gl.pc glesv1_cm.pc glesv2.pc" ; \
	 for file in $${files} ; do \
		sed \
		-e 's%^prefix=.*%prefix=/usr%g' \
		-e 's%^libdir=.*%libdir=\$$\{prefix\}/lib%g' \
		-e 's%^includedir.*%includedir=\$$\{prefix\}/include%g' \
		-e 's%^dridriverdir.*%dridriverdir=\$$\{libdir\}/dri%g' \
		-i $(DESTDIR)$(libdir)/pkgconfig/$${file} ; \
	 done
	@rm -f $(DESTDIR)$(libdir)/libGL.la
	@rm -f $(DESTDIR)$(libdir)/libEGL.la
	@rm -f $(DESTDIR)$(libdir)/libglapi.la
	@rm -f $(DESTDIR)$(libdir)/libgbm.la
	@rm -f $(DESTDIR)$(libdir)/libGLESv2.la
	@rm -f $(DESTDIR)$(libdir)/libGLESv1_CM.la
	@rm -f $(DESTDIR)$(libdir)/libxatracker.la
	@rm -f $(DESTDIR)$(libdir)/dri/gallium_drv_video.la
	@rm -f $(DESTDIR)$(libdir)/dri/i915_dri.la
	@rm -f $(DESTDIR)$(libdir)/dri/i965_dri.la
	@rm -f $(DESTDIR)$(libdir)/dri/r200_dri.la
	@rm -f $(DESTDIR)$(libdir)/dri/r300_dri.la
	@rm -f $(DESTDIR)$(libdir)/dri/r600_dri.la
	@rm -f $(DESTDIR)$(libdir)/dri/radeon_dri.la
	@rm -f $(DESTDIR)$(libdir)/dri/radeonsi_dri.la
	@rm -f $(DESTDIR)$(libdir)/dri/swrast_dri.la
	@rm -f $(DESTDIR)$(libdir)/dri/vmwgfx_dri.la
	@rm -f $(DESTDIR)$(libdir)/gallium-pipe/pipe_r600.la
	@rm -f $(DESTDIR)$(libdir)/gallium-pipe/pipe_r300.la
	@rm -f $(DESTDIR)$(libdir)/gallium-pipe/pipe_i915.la
	@rm -f $(DESTDIR)$(libdir)/gallium-pipe/pipe_swrast.la
	@rm -f $(DESTDIR)$(libdir)/gallium-pipe/pipe_radeonsi.la
	@rm -f $(DESTDIR)$(libdir)/gallium-pipe/pipe_vmwgfx.la
ifneq ($(DESTIMG),build)
ifneq (,$(findstring vc4,$(mm_GRAPHICS)))
	@cat $(WORKSRC)/docs/drivers/vc4.rst | sed -n '1,29 p' >  $(DESTDIR)/usr/share/supported-vc4-gfx-hardware.txt
	@cat $(WORKSRC)/docs/drivers/v3d.rst | sed -n '1,17 p' >> $(DESTDIR)/usr/share/supported-vc4-gfx-hardware.txt
endif
ifneq (,$(findstring meson rockchip sun4i,$(mm_GRAPHICS)))
	@cat $(WORKSRC)/docs/drivers/lima.rst     | sed -n '1,19 p' >  $(DESTDIR)/usr/share/supported-meson-gfx-hardware.txt
	@cat $(WORKSRC)/docs/drivers/panfrost.rst | sed -n '1,38 p' >> $(DESTDIR)/usr/share/supported-meson-gfx-hardware.txt
endif
ifneq (,$(findstring rockchip,$(mm_GRAPHICS)))
	@cat $(WORKSRC)/docs/drivers/lima.rst     | sed -n '1,19 p' >  $(DESTDIR)/usr/share/supported-rockchip-gfx-hardware.txt
	@cat $(WORKSRC)/docs/drivers/panfrost.rst | sed -n '1,38 p' >> $(DESTDIR)/usr/share/supported-rockchip-gfx-hardware.txt
endif
ifneq (,$(findstring sun4i,$(mm_GRAPHICS)))
	@cat $(WORKSRC)/docs/drivers/lima.rst     | sed -n '1,19 p' >  $(DESTDIR)/usr/share/supported-sun4i-gfx-hardware.txt
	@cat $(WORKSRC)/docs/drivers/panfrost.rst | sed -n '1,38 p' >> $(DESTDIR)/usr/share/supported-sun4i-gfx-hardware.txt
endif
	@rm -f "$(DESTDIR)/usr/share/supported-intel-gfx-hardware.txt"
	@# Generate udev rules for Intel i915
	@cd files/udev-generator; ./generate-x-udev-rules.sh \
		"../../$(WORKSRC)/include/pci_ids/i915_pci_ids.h" \
		"../../../../../script/meta/minimyth/files/source/rootfs/usr/lib/udev/rules.d/05-minimyth-detect-x-i915.rules.disabled" \
		"$(DESTDIR)/usr/share/supported-intel-gfx-hardware.txt" \
		"8086" \
		"intel_i915" \
		"intel_vaapi" \
		"./i915_names_with_HW_accell.lst" \
		"i915"
	@# Generate udev rules for Intel i965
	@cd files/udev-generator; ./generate-x-udev-rules.sh \
		"../../$(WORKSRC)/include/pci_ids/i965_pci_ids.h" \
		"../../../../../script/meta/minimyth/files/source/rootfs/usr/lib/udev/rules.d/05-minimyth-detect-x-i965.rules.disabled" \
		"$(DESTDIR)/usr/share/supported-intel-gfx-hardware.txt" \
		"8086" \
		"intel_i915" \
		"intel_vaapi" \
		"./i965_names_with_HW_accell.lst" \
		"i965"
	@# Generate udev rules for Intel iris
	@cd files/udev-generator; ./generate-x-udev-rules.sh \
		"../../$(WORKSRC)/include/pci_ids/iris_pci_ids.h" \
		"../../../../../script/meta/minimyth/files/source/rootfs/usr/lib/udev/rules.d/05-minimyth-detect-x-iris.rules.disabled" \
		"$(DESTDIR)/usr/share/supported-intel-gfx-hardware.txt" \
		"8086" \
		"intel_i915" \
		"intel_vaapi" \
		"./iris_names_with_HW_accell.lst" \
		"iris"
	@# Generate udev rules for Intel crocus
	@cd files/udev-generator; ./generate-x-udev-rules.sh \
		"../../$(WORKSRC)/include/pci_ids/crocus_pci_ids.h" \
		"../../../../../script/meta/minimyth/files/source/rootfs/usr/lib/udev/rules.d/05-minimyth-detect-x-crocus.rules.disabled" \
		"$(DESTDIR)/usr/share/supported-intel-gfx-hardware.txt" \
		"8086" \
		"intel_i915" \
		"intel_vaapi" \
		"./crocus_names_with_HW_accell.lst" \
		"crocus"
	@rm -f "$(DESTDIR)/usr/share/supported-ati-gfx-hardware.txt"
	@# Generate udev rules for AMD r200
	@cd files/udev-generator; ./generate-x-udev-rules.sh \
		"../../$(WORKSRC)/include/pci_ids/r200_pci_ids.h" \
		"../../../../../script/meta/minimyth/files/source/rootfs/usr/lib/udev/rules.d/05-minimyth-detect-x-r200.rules.disabled" \
		"$(DESTDIR)/usr/share/supported-ati-gfx-hardware.txt" \
		"1002" \
		"radeon" \
		"radeon_vaapi" \
		"./r200_names_with_HW_accell.lst" \
		"r200"
	@cd files/udev-generator; ./generate-x-udev-rules.sh \
		"../../$(WORKSRC)/include/pci_ids/r300_pci_ids.h" \
		"../../../../../script/meta/minimyth/files/source/rootfs/usr/lib/udev/rules.d/05-minimyth-detect-x-r300.rules.disabled" \
		"$(DESTDIR)/usr/share/supported-ati-gfx-hardware.txt" \
		"1002" \
		"radeon" \
		"radeon_vaapi" \
		"./r300_names_with_HW_accell.lst" \
		"r300"
	@cd files/udev-generator; ./generate-x-udev-rules.sh \
		"../../$(WORKSRC)/include/pci_ids/r600_pci_ids.h" \
		"../../../../../script/meta/minimyth/files/source/rootfs/usr/lib/udev/rules.d/05-minimyth-detect-x-r600.rules.disabled" \
		"$(DESTDIR)/usr/share/supported-ati-gfx-hardware.txt" \
		"1002" \
		"radeon" \
		"radeon_vaapi" \
		"./r600_names_with_HW_accell.lst" \
		"r600"
	@cd files/udev-generator; ./generate-x-udev-rules.sh \
		"../../$(WORKSRC)/include/pci_ids/radeon_pci_ids.h" \
		"../../../../../script/meta/minimyth/files/source/rootfs/usr/lib/udev/rules.d/05-minimyth-detect-x-radeon.rules.disabled" \
		"$(DESTDIR)/usr/share/supported-ati-gfx-hardware.txt" \
		"1002" \
		"radeon" \
		"radeon_vaapi" \
		"./radeon_names_with_HW_accell.lst" \
		"radeon"
	@cd files/udev-generator; ./generate-x-udev-rules.sh \
		"../../$(WORKSRC)/include/pci_ids/radeonsi_pci_ids.h" \
		"../../../../../script/meta/minimyth/files/source/rootfs/usr/lib/udev/rules.d/05-minimyth-detect-x-radeonsi.rules.disabled" \
		"$(DESTDIR)/usr/share/supported-ati-gfx-hardware.txt" \
		"1002" \
		"radeon" \
		"radeon_vaapi" \
		"./radeonsi_names_with_HW_accell.lst" \
		"radeonsi"
	@rm -f "$(DESTDIR)/usr/share/supported-vmwgfx-gfx-hardware.txt"
	@cd files/udev-generator; ./generate-x-udev-rules.sh \
		"../../$(WORKSRC)/include/pci_ids/vmwgfx_pci_ids.h" \
		"../../../../../script/meta/minimyth/files/source/rootfs/usr/lib/udev/rules.d/05-minimyth-detect-x-vmwgfx.rules.disabled" \
		"$(DESTDIR)/usr/share/supported-vmwgfx-gfx-hardware.txt" \
		"15ad" \
		"vmware" \
		"vmware" \
		"./vmwgfx_names_with_HW_accell.lst" \
		"vmwgfx"
	@$(MAKECOOKIE)
endif

clean-all:
	@rm -f $(DESTDIR)$(bindir)/panfrost*
	@rm -f $(DESTDIR)$(bindir)/mesa*
	@rm -f $(DESTDIR)$(bindir)/vtn_bindgen*
	@rm -f $(DESTDIR)$(libdir)/libGL.*
	@rm -f $(DESTDIR)$(libdir)/libEGL.*
	@rm -f $(DESTDIR)$(libdir)/libgallium-*
	@rm -f $(DESTDIR)$(libdir)/libglapi.*
	@rm -f $(DESTDIR)$(libdir)/libgbm.*
	@rm -f $(DESTDIR)$(libdir)/libGLESv2.*
	@rm -f $(DESTDIR)$(libdir)/libGLESv1_CM.*
	@rm -f $(DESTDIR)$(libdir)/libxatracker.*
	@rm -f $(DESTDIR)$(libdir)/libvulkan_*
	@rm -f $(DESTDIR)$(libdir)/dri/gallium_drv_video.*
	@rm -f $(DESTDIR)$(libdir)/dri/i915_dri.*
	@rm -f $(DESTDIR)$(libdir)/dri/i965_dri.*
	@rm -f $(DESTDIR)$(libdir)/dri/r200_dri.*
	@rm -f $(DESTDIR)$(libdir)/dri/r300_dri.*
	@rm -f $(DESTDIR)$(libdir)/dri/r600_dri.*
	@rm -f $(DESTDIR)$(libdir)/dri/radeon_dri.*
	@rm -f $(DESTDIR)$(libdir)/dri/radeonsi_dri.*
	@rm -f $(DESTDIR)$(libdir)/dri/swrast_dri.*
	@rm -f $(DESTDIR)$(libdir)/dri/vmwgfx_dri.*
	@rm -f $(DESTDIR)$(libdir)/dri/v3d_dri.so.*
	@rm -f $(DESTDIR)$(libdir)/dri/vc4_dri.so.*
	@rm -f $(DESTDIR)$(libdir)/dri/radeonsi_drv_video.so*
	@rm -f $(DESTDIR)$(libdir)/dri/r600_drv_video.so*
	@rm -f $(DESTDIR)$(libdir)/dri/nouveau_dri.so*
	@rm -f $(DESTDIR)$(libdir)/dri/kms_swrast_dri.so*
	@rm -f $(DESTDIR)$(libdir)/gallium-pipe/pipe_r600*
	@rm -f $(DESTDIR)$(libdir)/gallium-pipe/pipe_r300*
	@rm -f $(DESTDIR)$(libdir)/gallium-pipe/pipe_i915*
	@rm -f $(DESTDIR)$(libdir)/gallium-pipe/pipe_swrast*
	@rm -f $(DESTDIR)$(libdir)/gallium-pipe/pipe_radeonsi*
	@rm -f $(DESTDIR)$(libdir)/gallium-pipe/pipe_vmwgfx*
	@rm -f $(DESTDIR)$(libdir)/radeonsi_drv_video.so*
	@rm -f $(DESTDIR)$(libdir)/r600_drv_video.so*
	@rm -f $(DESTDIR)$(libdir)/pkgconfig/d3d.pc
	@rm -f $(DESTDIR)$(libdir)/pkgconfig/dri.pc
	@rm -f $(DESTDIR)$(libdir)/pkgconfig/egl.pc
	@rm -f $(DESTDIR)$(libdir)/pkgconfig/gbm.pc
	@rm -f $(DESTDIR)$(libdir)/pkgconfig/gl.pc
	@rm -f $(DESTDIR)$(libdir)/pkgconfig/glesv1_cm.pc
	@rm -f $(DESTDIR)$(libdir)/pkgconfig/glesv2.pc
	@rm -f $(DESTDIR)$(libdir)/pkgconfig/wayland-egl.pc
	@rm -f $(DESTDIR)$(libdir)/pkgconfig/xatracker.pc
	@rm -f $(DESTDIR)$(includedir)/GL/glcorearb.h
	@rm -f $(DESTDIR)$(includedir)/GL/glext.h
	@rm -f $(DESTDIR)$(includedir)/GL/gl.h
	@rm -f $(DESTDIR)$(includedir)/GL/gl_mangle.h
	@rm -f $(DESTDIR)$(includedir)/GL/glxext.h
	@rm -f $(DESTDIR)$(includedir)/GL/glx.h
	@rm -f $(DESTDIR)$(includedir)/GL/glx_mangle.h
	@rm -f $(DESTDIR)$(includedir)/GL/mesa_glinterop.h
	@rm -f $(DESTDIR)$(includedir)/GL/osmesa.h
	@rm -f $(DESTDIR)$(includedir)/GL/wglext.h
	@rm -f $(DESTDIR)$(includedir)/GL/internal/dri_interface.h
	@rm -rf $(DESTDIR)$(includedir)/EGL*
	@rm -rf $(DESTDIR)$(includedir)/GLES*
	@rm -rf $(DESTDIR)$(includedir)/GLES2*
	@rm -rf $(DESTDIR)$(includedir)/GLES3*
	@rm -rf $(DESTDIR)$(includedir)/KHR*
	@rm -rf $(DESTDIR)$(includedir)/d3dadapter*
	@rm -f $(DESTDIR)$(includedir)/gbm.h
	@rm -f $(DESTDIR)$(includedir)/xa_composite.h
	@rm -f $(DESTDIR)$(includedir)/xa_context.h
	@rm -f $(DESTDIR)$(includedir)/xa_tracker.h
	@rm -rf $(DESTDIR)$(includedir)/vulkan*
	@rm -f $(DESTDIR)/usr/versions/mesa
