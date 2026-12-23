

GARNAME      = qt6.12-webengine
# v18.12.2026 branch: '152-based'
GARVERSION   = 754ecd3c2f40827877b32c56d1dab2432059397b
CATEGORIES   = qt
MASTER_SITES = https://github.com/qt/qtwebengine-chromium/archive/
DISTFILES    = $(GARVERSION).zip
WORKSRC      = $(WORKDIR)/qtwebengine-chromium-$(GARVERSION)
LICENSE      = GPL2

DEPENDS = lang/c qt/qt

# BUILDDEPS = <list of packages built for build machine target required to build package i.e. required execution of some package binaries for target package building>

WORKBLD = $(WORKSRC)_build

CONFIGURE_SCRIPTS = $(WORKBLD)/cmake
BUILD_SCRIPTS     = $(WORKBLD)/Makefile
INSTALL_SCRIPTS   = $(WORKBLD)/Makefile

CMAKE_CONFIGURE_ARGS_BUILD =

CMAKE_CONFIGURE_ARGS = \
    -DCMAKE_MESSAGE_LOG_LEVEL=STATUS \
    -DCMAKE_TOOLCHAIN_FILE=/home/piotro/minimyth2-aarch64-next/images/main/usr/lib/qt6/lib/cmake/Qt6/qt.toolchain.cmake \
    -DFEATURE_webengine_system_ffmpeg=OFF \
    -DFEATURE_webengine_system_icu=OFF \
    -DFEATURE_webengine_system_re2=OFF \
    -DFEATURE_webengine_system_openh264=OFF \
    -DFEATURE_webengine_proprietary_codecs=OFF \
    -DFEATURE_webengine_kerberos=OFF \
    -DFEATURE_webengine_webrtc_pipewire=OFF \

#    -DCMAKE_VERBOSE_MAKEFILE="OFF" \

include ../../gar.mk

