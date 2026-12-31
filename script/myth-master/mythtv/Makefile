
# DISABLE_LTO  = yes
# USE_CMAKE = yes

GARNAME      = mythtv
GARVERSION   = $(MYTHTV_GIT_HASH)
CATEGORIES   = $(CATEGORY)
MASTER_SITES = https://github.com/MythTV/mythtv/archive/
DISTFILES    = $(MYTHTV_GIT_HASH).zip
FFMPEG_VER   = $(mm_FFMPEG_VERSION)

include ../../minimyth.conf.mk

PATCHFILES  =
#PATCHFILES += 0000-cmake-stop-checking-python-perl-deps-in-plugins-on-crosscompile.patch
#PATCHFILES += 0000-cmake-stop-checking-libx264.patch
#PATCHFILES += 0000-cmake-hack-to-make-dvdread-compiling.patch

# backend related patches
PATCHFILES += 0001-mythprotoserver-add-option-to-ignore-proto-DB-version-checks.patch
PATCHFILES += 0002-hack-to-make-dvdnav-compiling.patch
PATCHFILES += 0003-SCR-keep-disecq-always-18V.patch
PATCHFILES += 0004-mythbackend-mainserver-move-some-verbosities-to-debug.patch
PATCHFILES += 0005-mythlib-eitscanner-increase-info-level-verbosities.patch
PATCHFILES += 0006-mythlib-eit-add-schedulled-scans.patch
PATCHFILES += 0007-mythlib-add-concurrent-rec-delay.patch
PATCHFILES += 0009-EIT-ticket9480-fix-PL-eit-encodings.patch
PATCHFILES += 0012-revert-Check-start-byte-of-next-table-in-packet.patch

# change to ifeq (0,1) if you want to disable all patches
ifeq (1,1)
# Fixes issue with only 3 menu entries in MythMediaStream theme.
PATCHFILES += 0013-MythMainWindow-not-use-qRound-in-MythUIScreenBounds.patch
# UPnP patches
PATCHFILES += 0030-UPnP-Change-reported-ver-to-1.patch
PATCHFILES += 0032-UPnP-Add-playlist-recently-added-played-entries-to-upnp-music.patch
# Some patches for better logging
PATCHFILES += 0051-Loging-Add-better-TID-verbosity.patch
PATCHFILES += 0053-Loging-Add-verbose-dvb-lock-loging.patch
PATCHFILES += 0057-Loging-Mythmusic-log-the-shoutcast-metadata-and-format.patch
PATCHFILES += 0058-Loging-add-some-DB-GetSetting-logging.patch

# Minimyth related patches
PATCHFILES += 0100-Minimyth-Add-maintain-menu.patch
PATCHFILES += 0101-Minimyth-Add-disable-optical-disc-in-menu.patch
PATCHFILES += 0102-Minimyth-Add-phone-entry-in-menu.patch
PATCHFILES += 0103-Minimyth-Add-optical-rip-to-menu.patch
PATCHFILES += 0104-Minimyth-Add-netflix-to-menus.patch
PATCHFILES += 0105-Minimyth-defaults.patch
PATCHFILES += 0106-hack-for-correct-perl-bindings-install.patch
PATCHFILES += 0107-settings-make-language-setting-per-host-setting.patch
PATCHFILES += 0108-audio-revert-91e5b1b4-fix-audio-noise-on-some-platofrms.patch
PATCHFILES += 0109-install-fix-nv-codec-headers-loc.patch
PATCHFILES += 0111-mythfrontend-settings-create-Theme-DB-setting-at-first-run.patch
PATCHFILES += 0112-libs-libmythui-switch-default-theme-to-Monochrome.patch
PATCHFILES += 0113-Minimyth-reverse-profiles-in-v4l2-videoprofile.patch
PATCHFILES += 0114-mythfrontend-settings-set-gui-playback-mode-to-1920x1080-at-first-run.patch
# hack to get refresh rate changing on drm
PATCHFILES += 0115-libmythui-mythdrmdevice-add-refresh-change-capability.patch
# fix sometimes non-working 2x di
# handled now by 0118 PATCHFILES += 0116-mythplayerui-fix-2x-di-sometimes-not-avaliable.patch
# Add v4l2_request support in configure
PATCHFILES += 0117-configure-add-v4l2request-support.patch
# enable LTO; patches from issue #224
PATCHFILES += 0118-configure-add-option-to-disable-ffmpeg-inline-asm.patch
# some fixes to build on minimyth2
PATCHFILES += 0119-configure-disable-checks-perl-python-in-cross-compile.patch
PATCHFILES += 0120-configure-set-to-GAR-perl-python.patch.gar

# v4l2_m2m and v4l2_request patches
ifneq (,$(filter armv7 armv8,$(mm_GARCH)))
# prepre mythtv's v4l2 infra for ffmpeg7
PATCHFILES += 0150-libmythtv-decoders-mythv4l2m2mcontext-update-to-ffmpeg7.patch

ifeq ($(FFMPEG_VER), 9.0)
# v4l2-request support in ffmpeg (requires also kernel patching)
PATCHFILES += 0155-ffmpeg9.0-add-v4l2_request-support-v4l2request-n8.1-15032026.patch
# add support of old rpi hevc decoder
PATCHFILES += 0156-ffmpeg-add-nv12-sand128-for-old-rpi-hevc-decoder.patch
# Fix for opposite fields usec in opengl di
PATCHFILES += 0156-mythdrmprimeinterop-swap-ttf-bff-and-set-di-level.patch
# make v4l2_request seeking on h264 content working
PATCHFILES += 0157-ffmpeg-libavcodec-h264dec.c-disable-ctx-reinit-at-flush.patch
# add some extra fourcc
PATCHFILES += 0158-ffmpeg-libavutil-add-extra-fourcc.patch
# add v4l2_m2m deinterlace filter
PATCHFILES += 0159-ffmpeg-libavfilter-add-v4l2m2m-deinterlace-filter.patch
# add initial v4l2_requet av1 support
PATCHFILES += 0160-libmythtv-decoders-mythv4l2m2mcontext-add-av1_request-support.patch
# hack for smooth seeking on rpi3/4 statefull v4l2_m2m h264 decoder
PATCHFILES += 0161-hack-hack-hack-ffmpeg9.0-libavcodec-v4l2-m2m-backport-rpi-seek-improvements.patch
# rkvdec2 hevc long sps/rps support
PATCHFILES += 0162-ffmpeg-libavcodec-hevc-wip-add-support-for-sps_st_rps-control.patch
# support for NV15 NV30
PATCHFILES += 0163-ffmpeg9.0-add-handling-AV_PIX_FMT_NV15_NV20BS_NV30.patch
# support for vc1 v4l2_request decoding - gus
PATCHFILES += 0170-ffmpeg9.0-avcodec-add-V4L2-Request-API-VC-1-WMV3-hwaccel.patch
PATCHFILES += 0171-ffmpeg9.0-avcodec-add-V4L2-Request-API-MPEG-4-Part-2-and-H.263.patch
PATCHFILES += 0171-libmythtv-decoders-mythv4l2m2mcontext-add-vc1_request-support.patch
# amlogic nv12m and am21c support
PATCHFILES += 0172-ffmpeg-hwcontext-v4l2request-add-NV12M.patch
PATCHFILES += 0173-ffmpeg-v4l2request-report-capture-errors.patch
# myth egl dmabuff not supports afbc so commented: PATCHFILES += 0174-ffmpeg-v4l2request-add-amlogic-afbc-am21c-support.patch
# fix for myth wrongly selects sw. libav1d instead of v4l2_reques hw av1 decoder
PATCHFILES += 0175-libmythtv-decoders-use-native-av1-decoder-for-v4l2-request.patch
# ffmpeg hw DI support
PATCHFILES += 0180-ffmpeg-configure-add-dependencies-of-the-deinterlace.patch
PATCHFILES += 0181-ffmpeg-deinterlace_v4l2m2m-robustness-fixes.patch
PATCHFILES += 0182-ffmpeg-deinterlace_v4l2m2m-add-device-buffer-count-a.patch
PATCHFILES += 0183-ffmpeg-deinterlace_v4l2m2m-support-temporal-deinterl.patch
PATCHFILES += 0184-ffmpeg-deinterlace_v4l2m2m-add-timing-statistics.patch
endif

ifeq ($(FFMPEG_VER), 9.1)
PATCHFILES += 0140-mythffmpeg-update-ffmpeg-to-version-9.1.patch
# v4l2-request support in ffmpeg (requires also kernel patching)
PATCHFILES += 0155-ffmpeg9.1-add-v4l2_request-support-v4l2request-n8.1-15032026.patch
# add support of old rpi hevc decoder
PATCHFILES += 0156-ffmpeg-add-nv12-sand128-for-old-rpi-hevc-decoder.patch
# Fix for opposite fields usec in opengl di
PATCHFILES += 0156-mythdrmprimeinterop-swap-ttf-bff-and-set-di-level.patch
# make v4l2_request seeking on h264 content working
PATCHFILES += 0157-ffmpeg-libavcodec-h264dec.c-disable-ctx-reinit-at-flush.patch
# add some extra fourcc
PATCHFILES += 0158-ffmpeg-libavutil-add-extra-fourcc.patch
# add v4l2_m2m deinterlace filter
PATCHFILES += 0159-ffmpeg-libavfilter-add-v4l2m2m-deinterlace-filter.patch
# add initial v4l2_requet av1 support
PATCHFILES += 0160-libmythtv-decoders-mythv4l2m2mcontext-add-av1_request-support.patch
# hack for smooth seeking on rpi3/4 statefull v4l2_m2m h264 decoder
PATCHFILES += 0161-hack-hack-hack-ffmpeg9.1-libavcodec-v4l2-m2m-backport-rpi-seek-improvements.patch
# rkvdec2 hevc long sps/rps support
PATCHFILES += 0162-ffmpeg-libavcodec-hevc-wip-add-support-for-sps_st_rps-control.patch
# support for NV15 NV30
PATCHFILES += 0163-ffmpeg9.1-add-handling-AV_PIX_FMT_NV15_NV20BS_NV30.patch
# support for vc1 v4l2_request decoding - gus
PATCHFILES += 0170-ffmpeg9.1-avcodec-add-V4L2-Request-API-VC-1-WMV3-hwaccel.patch
PATCHFILES += 0171-ffmpeg9.1-avcodec-add-V4L2-Request-API-MPEG-4-Part-2-and-H.263.patch
PATCHFILES += 0171-libmythtv-decoders-mythv4l2m2mcontext-add-vc1_request-support.patch
# amlogic nv12m and am21c support
PATCHFILES += 0172-ffmpeg-hwcontext-v4l2request-add-NV12M.patch
PATCHFILES += 0173-ffmpeg-v4l2request-report-capture-errors.patch
# myth egl dmabuff not supports afbc so commented: PATCHFILES += 0174-ffmpeg-v4l2request-add-amlogic-afbc-am21c-support.patch
# fix for myth wrongly selects sw. libav1d instead of v4l2_reques hw av1 decoder
PATCHFILES += 0175-libmythtv-decoders-use-native-av1-decoder-for-v4l2-request.patch
# ffmpeg hw DI support
PATCHFILES += 0180-ffmpeg-configure-add-dependencies-of-the-deinterlace.patch
PATCHFILES += 0181-ffmpeg-deinterlace_v4l2m2m-robustness-fixes.patch
PATCHFILES += 0182-ffmpeg-deinterlace_v4l2m2m-add-device-buffer-count-a.patch
PATCHFILES += 0183-ffmpeg-deinterlace_v4l2m2m-support-temporal-deinterl.patch
PATCHFILES += 0184-ffmpeg-deinterlace_v4l2m2m-add-timing-statistics.patch
endif
else
# here for non-armv7/armv8
ifeq ($(FFMPEG_VER), 9.1)
PATCHFILES += 0140-mythffmpeg-update-ffmpeg-to-version-9.1.patch
endif
endif

# mythtv hardware DI support
PATCHFILES += 0185-MythTV-add-hooks-for-hardware-deinterlacing-in-the-d.patch
PATCHFILES += 0186-MythTV-use-the-V4L2-M2M-deinterlacer-for-DRM-PRIME-v.patch
PATCHFILES += 0187-MythTV-V4L2-deinterlacing-with-direct-to-plane-rende.patch
# new playback presentation sync to drm vblank (works only if DRM vblank is aval)
PATCHFILES += 0188-MythTV-use-the-refresh-rate-of-the-current-video-mod.patch
PATCHFILES += 0189-MythTV-MythDRMDevice-add-GetLastVblank.patch
PATCHFILES += 0190-MythTV-lock-frame-presentation-to-vsync.patch
PATCHFILES += 0191-MythTV-MythDRMPRIMEContext-add-decode-timing-statist.patch

# Mediamonitor patches
PATCHFILES += 0200-Mediamonitor-Exclude-minimyth-from-mediamonitor-paths.patch
PATCHFILES += 0201-Mediamonitor-reduce-udisks-timeout-to-1500msec.patch
PATCHFILES += 0202-Mediamonitor-make-mediamonitor-bluray-mounts-persistent.patch
# Fixes issue with LiveTV 'All tuners busy' just after FE resume (if media monitor is not enabled)
PATCHFILES += 0203-Mediamonitor-revert-16086d2-Honor-the-MonitorDrives-setting.patch
# Added UI to select multimedia handler in multimode CD's
PATCHFILES += 0204-Mediamonitor-add-UI-to-select-preferred-media-handler.patch
# Exclude some standard block dev.in TVboxes from mediamonitor
PATCHFILES += 0205-mediamonitor-exclude-standard-tvbox-disks.patch

# Misc frontend patches
PATCHFILES += 0212-external-udfread-fix-arm5te-compilation.patch
PATCHFILES += 0213-make-dvd-images-autoplay-at-media-insert.patch
PATCHFILES += 0214-themes-recordings-ui-all-episode-listing.patch
PATCHFILES += 0215-libmythtv-mythvideooutgpu-fix-tearing.patch

# bring back fronend real-time threads support
PATCHFILES += 0216-mythfrontend-make-Enable-realtime-priority-threads-w.patch
# move 5sec periodic DB list item updates to background from playback loop.
PATCHFILES += 0217-playbackbox-defer-recordings-list-item-updates-during-playback.patch
# fix compiling with GLES
PATCHFILES += 0218-mythopenglplacebovideo-fix-gles-build-GL_R16-GL_RG16.patch

# hdr related fixes and additions
PATCHFILES += 0219-mythdrmprimeinterop-keep-composed-path-for-nv15.patch
PATCHFILES += 0220-mythdrmprimeinterop-fix-p010-depth-scaling.patch
PATCHFILES += 0221-opengl-add-hdr-to-sdr-tonemapping.patch
PATCHFILES += 0222-mythrenderopengl-fix-EGL_BAD_MATCH-context-window-format-on-wayland.patch

# fix for ffmpeg decoding lacking di
PATCHFILES += 0225-libmythtv-mythvideooutgpu-use-profile-of-active-decoder.patch

# Patches related to OSD
PATCHFILES += 0240-OSD-ticket9633-progressbar-on-osd.patch
PATCHFILES += 0241-OSD-Add-mythnotification-custom-styles-support-via-UDP.patch
PATCHFILES += 0242-OSD-Add-status-notify-to-mythmediacenter-wide.patch
PATCHFILES += 0243-OSD-Add-status-notify-to-mythmediacenter.patch
PATCHFILES += 0244-OSD-Add-interlaced-status-to-OSD-debug-screen.patch

# Patches enhancing Network Control
PATCHFILES += 0283-NetworkControl-Add-set-query-loglevel-commands.patch
PATCHFILES += 0284-NetworkControl-reduce-connects-logging.patch
# Patches for scripts
PATCHFILES += 0300-scripts-hardwareprofile-fix-add-aarch64-smolt.patch

# --------Patches 350+ are plugins patches---------------------
# fix for mythwebbrowser flicking on eglfs and wayland
PATCHFILES += 0400-MythTV-mythui-webbrowser-compose-web-content-off-scr.patch
PATCHFILES += 0401-MythTV-mythui-webbrowser-route-keyboard-input-in-off.patch
PATCHFILES += 0402-MythTV-mythui-webbrowser-route-mouse-input-in-off-sc.patch
# add mous emulation in mythwebbrowser
PATCHFILES += 0403-MythTV-mythui-webbrowser-add-mouse-emulation-with-th.patch
PATCHFILES += 0404-MythTV-mythbrowser-add-No-RC-remote-mouse-emulation-.patch
# replacement of not supported Norway Meteo yr_no to using new api metno
PATCHFILES += 0420-mythweather-replace-yrnoxml.pl-with-MET-Norway-Locat.patch
# Various mythzoneminder patches
PATCHFILES += 0500-mythzmserver-update-to-support-zm1.36.13.patch

endif

LICENSE = GPL2

DESCRIPTION = 
define BLURB
endef

BUILDDEPS = \
	python3/python \
	python3/python-setuptools \

DEPENDS = \
	lang/cxx \
	db/mariadb \
	db/sqlite \
	lib/alsa-lib \
	lib/avahi \
	lib/dav1d \
	lib/exiv2 \
	lib/flac \
	lib/freetype \
	lib/lame \
	lib/libass \
	lib/libavc1394 \
	lib/libbluray \
	lib/libcdaudio \
	lib/libcdio \
	lib/libcdio-paranoia \
	lib/libcoverart \
	lib/libcec \
	lib/libdiscid \
	lib/libexif \
	lib/libiconv \
	lib/libiec61883 \
	lib/libmusicbrainz5 \
	lib/libogg \
	lib/libplacebo \
	lib/libtiff \
	lib/libsamplerate \
	lib/libsoundtouch \
	lib/libvorbis \
	lib/libxml2 \
	lib/libzip \
	lib/lzo \
	lib/openssl \
	lib/SDL2 \
	lib/taglib \
	gtk/harfbuzz \
	devel/zlib \
	devel/yasm \
	python3/python \
	python3/python-aniso8601 \
	python3/python-beautifulsoup4 \
	python3/python-discid \
	python3/python-future \
	python3/python-lxml \
	python3/python-musicbrainzngs \
	python3/python-mysqlclient \
	python3/python-requests-cache \
	python3/python-oauth \
	python3/python-pycurl \
	python3/python-simplejson \
	python3/python-urlgrabber \
	perl/perl-Date-Calc \
	perl/perl-Date-Manip \
	perl/perl-DateTime-Format-ISO8601 \
	perl/perl-DBD-mysql \
	perl/perl-DBI \
	perl/perl-HTTP-Message \
	perl/perl-Image-Size \
	perl/perl-IO-Socket-INET6 \
	perl/perl-JSON \
	perl/perl-libwww-perl \
	perl/perl-Net-UPnP \
	perl/perl-XML-Simple \
	perl/perl-PerlMagick \
	perl/perl-SOAP-Lite \
	perl/perl-TimeDate \
	perl/perl-XML-Simple \
	perl/perl-XML-TreeBuilder \
	perl/perl-XML-XPath \
	system/lirc \
	system/eudev \
	qt/qt \
	utils/v4l-utils \
	vulkan/vulkan-headers \
	X11/libvdpau \
	X11/libva \
	xorg/xorg \

DISTNAME_SHORT = $(GARNAME)-$(MYTHTV_GARVERSION_SHORT)

CATEGORY := $(shell basename $(shell dirname $(shell pwd)))

PWD := $(shell pwd)

WORKBLD = $(WORKSRC)_build

ifeq ($(USE_CMAKE),yes)
# cmake variant
CONFIGURE_SCRIPTS = $(WORKBLD)/cmake
BUILD_SCRIPTS     = custom
INSTALL_SCRIPTS   = 
else
# automake variant
CONFIGURE_SCRIPTS = $(WORKSRC)/mythtv/configure
BUILD_SCRIPTS     = $(WORKSRC)/mythtv/Makefile
INSTALL_SCRIPTS   = $(WORKSRC)/mythtv/Makefile source
endif

comma:= ,

# automake config para
CONFIGURE_ARGS = \
	--compile-type=$(if $(filter yes,$(mm_DEBUG)),"debug","release") \
	--prefix="$(DESTDIR)$(prefix)" \
	--runprefix="$(prefix)" \
	--libdir-name="$(patsubst $(prefix)/%,%,$(libdir))" \
	--disable-ccache \
	--disable-distcc \
	--bindir="$(DESTDIR)$(bindir)" \
	--datadir="$(DESTDIR)$(datadir)/mythtv" \
	--libdir="$(DESTDIR)$(libdir)" \
	--incdir="$(DESTDIR)$(includedir)/mythtv" \
	--shlibdir="$(DESTDIR)$(libdir)" \
	--mandir="$(DESTDIR)$(mandir)" \
	$(if $(filter -Os,$(CFLAGS)),--enable-small) \
	--cross-prefix="$(compiler_prefix)" \
	--enable-cross-compile \
	--sysroot="$(DESTDIR)$(rootdir)" \
	--sysinclude="$(DESTDIR)$(includedir)" \
	--target-os="linux" \
	--ar="$(AR)" \
	--nm="$(NM)" \
	--ranlib="$(RANLIB)" \
	--as="$(CC)" \
	--cc="$(CC)" \
	--cxx="$(CXX)" \
	--ld="$(CC)" \
	--qmake="$(qtqmake)" \
	--host-cc="$(build_CC)" \
	--host-cflags="$(build_CFLAGS)" \
	--host-ldflags="$(build_LDFLAGS)" \
	--extra-cflags="$(CFLAGS)" \
	--extra-cxxflags="$(CXXFLAGS)" \
	--extra-ldflags="$(LDFLAGS)" \
	--enable-symbol-visibility \
	--arch=$(GARCH_FAMILY) \
	--disable-altivec \
	--enable-amd3dnow \
	--enable-amd3dnowext \
	--enable-mmx \
	--enable-sse \
	--enable-ssse3 \
	--enable-yasm \
	--enable-asm \
	--enable-optimizations \
	$(if $(filter yes,$(DISABLE_LTO)),"--disable-lto","--enable-lto") \
	--disable-proc-opt \
	--enable-audio-oss \
	--enable-audio-alsa \
	--disable-audio-jack \
	--disable-audio-pulseoutput \
	--disable-valgrind \
	--enable-lirc \
	--disable-joystick-menu \
	--enable-firewire \
	--disable-hdhomerun \
	--disable-ceton \
	--enable-vaapi \
	--enable-dvb \
	--dvb-path="$(DESTDIR)$(includedir)" \
	--libcec-path="$(DESTDIR)$(includedir)/libcec" \
	--disable-asi \
	--enable-x11 \
	--x11-path="$(DESTDIR)$(includedir)" \
	--disable-dxva2 \
	$(if $(filter arm arm64,$(GARCH_FAMILY)), \
		--enable-v4l2 \
		--enable-v4l2request \
		--disable-vdpau, \
		--enable-vdpau) \
	--disable-mac-bundle \
	--enable-libxml2 \
	--enable-libdns_sd \
	--enable-libcrypto \
	--without-bindings="php" \
	--with-bindings="perl" \
	--with-bindings="python" \
	--enable-pic \
	--enable-libcec \
	--pkg-config="$(build_DESTDIR)$(build_bindir)/pkg-config" \
	--python="python3" \
	$(if $(filter arm,$(GARCH_FAMILY)), --disable-inlineasm) \
	--enable-libdav1d \
	--enable-silent-cc \

# cmake config para
CMAKE_CONFIGURE_ARGS = \
	-DCMAKE_VERBOSE_MAKEFILE="OFF" \
	$(if $(findstring qt6,$(mm_QT_VERSION)), \
		--preset qt6 \
		-DQt6_DIR=$(DESTDIR)$(qt6prefix)/lib/cmake/Qt6 \
	, \
		--preset qt5 \
		-DQt5_DIR=$(DESTDIR)$(qt5prefix)/lib/cmake/Qt5 \
	) \
	-DCMAKE_INSTALL_PREFIX=$(DESTDIR)$(prefix) \
	-DCMAKE_INSTALL_LIBDIR='lib' \
	-DCMAKE_BUILD_TYPE=$(if $(filter yes,$(mm_DEBUG)),Debug,Release) \
	-DPLATFORM_CONFIGURE_ENV="$(CPPFLAGS)" \
	-DCMAKE_SYSTEM_PROCESSOR=$(GARCH_FAMILY) \
	-DFF_USER_OPTS=' \
		--arch=$(GARCH_FAMILY) \
		--cross_prefix=$(compiler_prefix) \
		--sysroot=$(DESTDIR)$(rootdir) \
		--sysinclude=$(DESTDIR)$(includedir) \
		--cc=$(compiler_prefix)gcc \
		--cxx=$(compiler_prefix)g++ \
		--ld=$(compiler_prefix)gcc \
		--as=$(compiler_prefix)gcc \
		--objcc=$(compiler_prefix)gcc \
		--dep_cc=$(compiler_prefix)gcc \
		--ar=$(compiler_prefix)ar \
		--nm=$(compiler_prefix)nm \
		--ranlib=$(compiler_prefix)ranlib \
		--host_cc=$(build_compiler_prefix)gcc  \
		--host_ld=$(build_compiler_prefix)gcc \
		--cpu=generic \
		--target_os=linux \
		--pkg_config=$(build_DESTDIR)$(build_bindir)/pkg-config \
		--prefix=$(DESTDIR)$(prefix) \
		--libdir=$(DESTDIR)$(libdir) \
		--enable-cross-compile \
		--disable-libmp3lame \
		--disable-libx264 \
		--disable-libx265 \
		--disable-libvpx \
		--disable-libxvid \
		--enable-libdav1d \
		--enable-libxml2 \
		--enable-libass \
		--disable-dxva2 \
		--disable-nvenc \
		--enable-libbluray \
		--disable-libfontconfig \
		--disable-libfreetype \
		--disable-libiec61883 \
		--enable-sdl2 \
		--enable-ffplay \
		--enable-vaapi \
		--enable-libdav1d \
		$(if $(filter yes,$(DISABLE_LTO)), \
			--disable-lto, \
			--enable-lto \
			--extra-cflags=-flto=auto \
			--extra-ldflags=-flto=auto) \
		$(if $(filter arm arm64,$(GARCH_FAMILY)), \
			--enable-libudev \
			--enable-v4l2_request) \
		--enable-vdpau \
		--enable-libdrm \
		--disable-stripping \
		--disable-manpages \
		--disable-podpages \
		--disable-doc \
		--enable-shared \
		--disable-static \
		--enable-gpl \
		--enable-pic \
		--disable-demuxer=mpegtsraw \
		--disable-indev=dshow' \
	-DPERL_EXECUTABLE=$(build_DESTDIR)$(build_bindir)/perl \
	-DPython3_EXECUTABLE=$(build_DESTDIR)$(build_bindir)/python3 \
	-DCMAKE_C_FLAGS='$(CFLAGS) -Wno-incompatible-pointer-types -Wno-implicit-function-declaration -Wno-null-dereference -Wno-switch-outside-range' \
	-DCMAKE_CXX_FLAGS='$(CXXFLAGS) -Wno-null-dereference -Wno-switch-outside-range' \
	-DOPENGL_opengl_LIBRARY=$(DESTDIR)$(libdir)/libGL.so \
	-DENABLE_AUDIO_JACK="OFF" \
	-DENABLE_AUDIO_PULSE="OFF" \
	-DENABLE_ASI="OFF" \
	-DENABLE_MMAL="OFF" \
	-DENABLE_FIREWIRE="OFF" \
	-DENABLE_SYSTEMD_NOTIFY="OFF" \
	-DENABLE_SYSTEMD_JOURNAL="OFF" \
	-DENABLE_BINDINGS_PHP="OFF" \
	-DENABLE_NVDEC="OFF" \
	-DMYTH_RUN_PREFIX=$(prefix) \
	-DMYTH_BINDINGS_INSTALL_ROOT=/ \
	-DFF_PLATFORM_ARGS='--disable-ffplay' \
	-DMYTHTV_SOURCE_BRANCH="master" \
	-DMAKE_EXECUTABLE=$(build_DESTDIR)$(build_bindir)/make \
	-DPATCH_EXECUTABLE=$(build_DESTDIR)$(build_bindir)/patch \
	-DMESON_EXECUTABLE=$(build_DESTDIR)$(build_bindir)/meson \
	-DNINJA_EXECUTABLE=$(build_DESTDIR)$(build_bindir)/ninja \
	-DENABLE_QTWEBENGINE="ON" \
	-DPLATFORM_ARGS='--debug-find' \

build-custom:
	@cd $(WORKSRC); CMAKE_BUILD_PARALLEL_LEVEL=$(CPUS) $(CMAKE) --build $(if $(findstring qt6,$(mm_QT_VERSION)),build-qt6,build-qt5)

GAR_EXTRA_CONF += python3/python/package-api.mk
include ../../gar.mk

CXXFLAGS += -I$(DESTDIR)$(includedir)/avahi-compat-libdns_sd -I$(DESTDIR)$(includedir)/taglib
CPPFLAGS += -fPIC -fuse-linker-plugin -I$(DESTDIR)$(includedir)/taglib -I$(DESTDIR)$(includedir)/avahi-compat-libdns_sd

ifeq ($(mm_DEBUG),yes)
CFLAGS   := $(filter-out -O%, $(CFLAGS)) -O0
CXXFLAGS := $(filter-out -O%, $(CXXFLAGS)) -O0
endif

ifeq ($(DISABLE_LTO),yes)
CFLAGS   := $(filter-out -flto=auto, $(CFLAGS))
CXXFLAGS := $(filter-out -flto=auto, $(CXXFLAGS))
LDFLAGS  := $(filter-out -flto=auto, $(LDFLAGS))
endif

checksum-$(DISTNAME).tar.bz2:
	@$(MAKECOOKIE)

install-source:
	@rm -rf $(DESTDIR)$(MYTHTV_SOURCEDIR)
	@mkdir -p $(DESTDIR)$(MYTHTV_SOURCEDIR)
	@rm -rf $(DESTDIR)$(MYTHTV_SOURCEDIR)
	@ln -sf $(PWD)/$(WORKSRC)/mythtv $(DESTDIR)$(MYTHTV_SOURCEDIR)
	@$(MAKECOOKIE)

pre-configure:
	@rm -rf $(DESTDIR)$(includedir)/myth*
	@rm -rf $(DESTDIR)$(libdir)/libmyth*
	@rm -rf $(DESTDIR)$(libdir)/pkgconfig/libmyth*
	@rm -rf $(DESTDIR)$(libdir)/pkgconfig/ffnvcodec.pc
	@rm -rf $(DESTDIR)$(libdir)/myth*
	@rm -rf $(DESTDIR)$(libdir)/python*/site-packages/MythTV
	@rm -rf $(DESTDIR)$(libdir)/python*/site-packages/MythTV-*
	@echo 'BRANCH="$(MYTHTV_GARVERSION_SHORT)"' > $(WORKSRC)/mythtv/DESCRIBE
	@echo 'SOURCE_VERSION="$(MYTHTV_GIT_VERSION)"' >> $(WORKSRC)/mythtv/DESCRIBE
	@echo '$(MYTHTV_GIT_VERSION)' >> $(WORKSRC)/mythtv/external/FFmpeg/VERSION
	@cd $(WORKSRC)/mythtv; ./version.sh ./
	@# solution of chicken-and-egg problem of distro ffmpeg which is mythffmpeg.
	@# libQt6WebEngineCore.so.6 also uses mythffmpeg. mythtv build needs libavcodec at linking
	@# stage, but mythffmpeg liba are not there yet. As workarround: install mainline ffmpeg
	@# libs before building mythv and replace them to mythffmpeg after myth install (in
	@# post-install rule)
	@ echo "installing ffmpeg as libQt6WebEngineCore.so.6 needs it at myth linking stage ..."
	@$(MAKE) -C ../../lib/ffmpeg$(FFMPEG_VER) reinstall
	@$(MAKECOOKIE)

post-configure:
	@rm -rf $(DESTDIR)$(includedir)/myth*
	@rm -rf $(DESTDIR)$(libdir)/libmyth*
	@rm -rf $(DESTDIR)$(libdir)/python*/site-packages/MythTV
	@rm -rf $(DESTDIR)$(libdir)/python*/site-packages/MythTV-*
	@$(MAKECOOKIE)

pre-install: post-configure

post-install:
	@$(MAKE) -C ../mythplugins install
	@$(MAKE) -C ../myththeme-Monochrome-mm2 install
	@$(MAKE) -C ../../lib/ffmpeg$(FFMPEG_VER)-mythtv reinstall
	@$(MAKECOOKIE)

clean-all:
	@rm -rf $(DESTDIR)$(bindir)/mtd
	@rm -rf $(DESTDIR)$(bindir)/myth*
	@rm -rf $(DESTDIR)$(datadir)/myth*
	@rm -rf $(DESTDIR)$(includedir)/myth*
	@rm -rf $(DESTDIR)$(libdir)/libmyth*
	@rm -rf $(DESTDIR)$(libdir)/pkgconfig/libmyth*
	@rm -rf $(DESTDIR)$(libdir)/pkgconfig/ffnvcodec.pc
	@rm -rf $(DESTDIR)$(libdir)/myth*
	@rm -rf $(DESTDIR)$(libdir)/python*/site-packages/MythTV
	@rm -rf $(DESTDIR)$(libdir)/python*/site-packages/MythTV-*
	@$(foreach dir,$(filter-out %/Makefile,$(wildcard ../../myth/* ../../myth-*/* ../myththeme-*)),$(MAKE) -C $(dir) clean ; )

source-update:
	@$(MAKE) source-update-source
	@$(MAKE) source-update-patches

source-update-source:
	@$(MAKE) clean
	@$(MAKE) fetch
	@$(MAKE) $(GARCHIVEDIR)/$(DISTNAME).tar.bz2
	@$(MAKE) clean

source-update-patches:
	@$(MAKE) clean
	@$(MAKE) extract
	@$(foreach PATCHFILE, $(PATCHFILES), \
		cd $(WORKDIR) || exit 1 ; \
		mv $(DISTNAME) $(DISTNAME)-old || exit 1 ; \
		cp -a $(DISTNAME)-old $(DISTNAME)-new || exit 1 ; \
		cd $(DISTNAME)-new || exit 1 ; \
		SIMPLE_BACKUP_SUFFIX=.gar-source-update-patches patch -p1 < ../../../files/$(PATCHFILE) || exit 1 ; \
		cd ../ || exit 1 ; \
		find $(DISTNAME)-new -name *.gar-source-update-patches -exec rm {} \; || exit 1 ; \
		( diff -Naur $(DISTNAME)-old $(DISTNAME)-new > ../../files/$(PATCHFILE) ; test $$? -lt 2 ) || exit 1 ; \
		rm -fr $(DISTNAME)-old || exit 1 ; \
		mv $(DISTNAME)-new $(DISTNAME) || exit 1 ; \
		cd ../../ || exit 1 ; \
		rm -f checksums~ || exit 1 ; \
		cat checksums | grep -v $(DOWNLOADDIR)/$(PATCHFILE) > checksums~ || true ; \
		md5sum $(DOWNLOADDIR)/$(PATCHFILE) >> checksums~ || exit 1 ; \
		rm -f checksums || exit 1 ; \
		mv -f checksums~ checksums || exit 1 ; )
	@$(MAKE) clean
