
GARNAME      = qtwebengine-everywhere-src
GARVERSION   = 6.140.1
CATEGORIES   = qt
MASTER_SITES = https://download.qt.io/official_releases/qtwebengine/6.140/$(GARVERSION)/src/
DISTFILES    = $(DISTNAME).tar.xz
PATCHFILES   = $(DISTNAME)-gn-fix-too-long-rsp-file-name.patch
LICENSE      = GPL2

DESCRIPTION =
define BLURB
endef

# Qt package this webengine is built against
QT6_PKG = qt6.12

ifneq ($(DESTIMG),build)
# target build deps
DEPENDS   =            \
	lang/c         \
	lang/cxx       \
	qt/$(QT6_PKG)  \
	lib/alsa-lib   \
	lib/dbus       \
	lib/fontconfig \
	lib/freetype   \
	lib/libjpeg-turbo \
	lib/libpng     \
	lib/libtiff    \
	lib/libxml2    \
	lib/libxslt    \
	lib/minizip    \
	lib/nspr       \
	lib/nss        \
	gtk/glib       \
	gtk/harfbuzz   \
	devel/zlib     \
	opengl/opengl  \
	xorg/xorg      \

else
# host build deps
DEPENDS   =            \
	lang/c         \
	lang/cxx       \

endif
# common deps
BUILDDEPS = \
	devel/bison \
	devel/flex  \
	devel/ninja \
	devel/pkg-config \
	lib/fontconfig \
	lib/freetype \
	lib/libjpeg-turbo \
	lib/libpng  \
	lib/nodejs  \
	lib/nspr    \
	lib/nss     \
	python3/python-html5lib \
	utils/gperf \
	qt/$(QT6_PKG) \

ifneq ($(DESTIMG),build)
BUILDDEPS += qt/$(QT6_PKG)-webengine
endif

WORKBLD = $(WORKSRC)_build

CONFIGURE_SCRIPTS = custom
BUILD_SCRIPTS     = custom
INSTALL_SCRIPTS   = custom

include ../../gar.mk

# Chromium isn't built with our CFLAGS, so LTO would cover only thin Qt layer
CFLAGS   := $(filter-out -flto%, $(CFLAGS))
CXXFLAGS := $(filter-out -flto%, $(CXXFLAGS))
LDFLAGS  := $(filter-out -flto%, $(LDFLAGS))

# Host Qt isn't installed to images/build: qt6.12 leaves it in its work dir
QT6_PKG_DIR     = $(abspath $(GARDIR)/qt/$(QT6_PKG))
QT6_VERSION    := $(shell sed -n 's/^GARVERSION[ \t]*=[ \t]*//p' $(GARDIR)/qt/$(QT6_PKG)/Makefile)
QT6_HOST_PATH   = $(QT6_PKG_DIR)/work/build.d/qt-everywhere-src-$(QT6_VERSION)_build/qtbase
QT6_HOST_CMAKE  = $(QT6_HOST_PATH)/lib/cmake
QT6_TARGET_PATH = $(DESTDIR)$(qt6prefix)

# gn has to be the one from qtwebengine sources. It has Qt specific changes and
# cmake accepts only exactly the same version as webengine (so no devel/gn)
HOST_GN = $(CURDIR)/$(WORKROOTDIR)/build.d/$(DISTNAME)_build/install/bin/gn

# webengine runs gn from host Qt libexec (it ignores -DGn_EXECUTABLE at build
# time). If gn was rebuilt: refresh it there & touch args.gn to re-run gn gen
INSTALL_HOST_GN = \
	if ! cmp -s $(HOST_GN) $(QT6_HOST_PATH)/libexec/gn ; then \
	   echo " ==> Installing gn to $(QT6_HOST_PATH)/libexec" ; \
	   install -m 755 $(HOST_GN) $(QT6_HOST_PATH)/libexec/gn || exit 1 ; \
	   for f in $(WORKBLD)/src/core/Release/*/args.gn ; do \
	      if [ -e $$f ] ; then touch $$f ; fi ; \
	   done ; \
	 fi

CMAKE_COMMON_ARGS = \
	-G Ninja \
	-DCMAKE_MAKE_PROGRAM="$(NINJA)" \
	-DCMAKE_BUILD_TYPE="Release" \
	-DCMAKE_MESSAGE_LOG_LEVEL="STATUS" \
	-DPython3_EXECUTABLE="$(build_DESTDIR)$(build_bindir)/python3" \
	-DQT_GENERATE_SBOM=OFF \

ifeq ($(DESTIMG),build)
# build
CONFIGURE_ARGS = \
	$(CMAKE_COMMON_ARGS) \
	-DCMAKE_TOOLCHAIN_FILE="$(QT6_HOST_CMAKE)/Qt6/qt.toolchain.cmake" \
	-DCMAKE_C_COMPILER="$(build_DESTDIR)$(build_bindir)/$(CC)" \
	-DCMAKE_CXX_COMPILER="$(build_DESTDIR)$(build_bindir)/$(CXX)" \
	-DBUILD_ONLY_GN=ON \

else
# target
# system libwebp is OFF as with ON chromium needs libwebp also in build image
CONFIGURE_ARGS = \
	$(CMAKE_COMMON_ARGS) \
	$(filter-out -DCMAKE_INSTALL_%, $(DIRPATHS_CMAKE)) \
	-DCMAKE_INSTALL_PREFIX="$(QT6_TARGET_PATH)" \
	-DCMAKE_TOOLCHAIN_FILE="$(QT6_TARGET_PATH)/lib/cmake/Qt6/qt.toolchain.cmake" \
	-DQT_HOST_PATH="$(QT6_HOST_PATH)" \
	-DQT_HOST_PATH_CMAKE_DIR="$(QT6_HOST_CMAKE)" \
	-DCMAKE_SYSTEM_NAME="Linux" \
	$(if $(filter x86_64,$(GARCH_FAMILY)),-DCMAKE_SYSTEM_PROCESSOR="x86_64") \
	$(if $(filter arm,   $(GARCH_FAMILY)),-DCMAKE_SYSTEM_PROCESSOR="arm") \
	$(if $(filter arm64, $(GARCH_FAMILY)),-DCMAKE_SYSTEM_PROCESSOR="aarch64") \
	-DCMAKE_C_FLAGS="$(CFLAGS)" \
	-DCMAKE_CXX_FLAGS="$(CXXFLAGS)" \
	-DCMAKE_EXE_LINKER_FLAGS="$(LDFLAGS)" \
	-DCMAKE_SHARED_LINKER_FLAGS="$(LDFLAGS)" \
	-DCMAKE_MODULE_LINKER_FLAGS="$(LDFLAGS)" \
	-DQT_BUILD_EXAMPLES=OFF \
	-DQT_BUILD_TESTS=OFF \
	-DFEATURE_qtwebengine_build=ON \
	-DFEATURE_qtpdf_build=OFF \
	-DFEATURE_webengine_system_ffmpeg=OFF \
	-DFEATURE_webengine_system_icu=OFF \
	-DFEATURE_webengine_system_re2=OFF \
	-DFEATURE_webengine_system_openh264=OFF \
	-DFEATURE_webengine_system_libwebp=OFF \
	-DFEATURE_webengine_proprietary_codecs=ON \
	-DFEATURE_webengine_kerberos=OFF \
	-DFEATURE_webengine_webrtc_pipewire=OFF \
	-DFEATURE_webengine_spellchecker=OFF \
	-DFEATURE_webengine_rust_build=OFF \

endif

pre-configure:
	@if [ ! -e $(QT6_HOST_CMAKE)/Qt6/qt.toolchain.cmake ] ; then \
	   echo "error: no host Qt in $(QT6_HOST_PATH)" ; \
	   echo "error: rebuild it by: make -C $(QT6_PKG_DIR) DESTIMG=build install" ; \
	   exit 1 ; \
	 fi
ifneq ($(DESTIMG),build)
	@if [ ! -x $(HOST_GN) ] ; then \
	   echo "error: no host gn in $(HOST_GN)" ; \
	   echo "error: rebuild it by: make DESTIMG=build install" ; \
	   exit 1 ; \
	 fi
	@$(INSTALL_HOST_GN)
endif
	@$(MAKECOOKIE)

# CONFIGURE_ENV isn't used by purpose: webengine configures also sub-project for
# host and target's CFLAGS/LDFLAGS from env. would leak there
configure-custom:
	@echo " ==> Running configure in $(WORKBLD)"
	@rm -rf $(WORKBLD)
	@mkdir -p $(WORKBLD)
	@cd $(WORKBLD) && PKG_CONFIG_HOST="$(build_DESTDIR)$(build_bindir)/pkg-config" \
	 $(CMAKE) $(CONFIGURE_ARGS) ../$(DISTNAME)
	@$(MAKECOOKIE)

# NINJAFLAGS is for ninja called by webengine to build chromium
build-custom:
	@echo " ==> Running build in $(WORKBLD)"
ifneq ($(DESTIMG),build)
	@$(INSTALL_HOST_GN)
endif
	@cd $(WORKBLD) && NINJAFLAGS="$(PARALLELMFLAGS)" $(CMAKE) --build . --parallel $(CPUS)
	@$(MAKECOOKIE)

install-custom:
ifeq ($(DESTIMG),build)
	@echo " ==> Skipping install as only gn from work dir is needed ..."
else
	@echo " ==> Running install in $(WORKBLD)"
	@cd $(WORKBLD) && $(CMAKE) --install .
endif
	@$(MAKECOOKIE)

post-install:
	@rm -f $(DESTDIR)$(qt6libdir)/libQt6WebEngine*.la
	@$(MAKECOOKIE)

clean-all:
	@$(MAKE) clean
	@rm -rf $(DESTDIR)$(qt6prefix)/doc/qtwebengine*
	@rm -rf $(DESTDIR)$(qt6prefix)/include/QtWebEngine*
	@rm -rf $(DESTDIR)$(qt6prefix)/lib/cmake/Qt6WebEngine*
	@rm -rf $(DESTDIR)$(qt6prefix)/lib/cmake/Qt6/ConfigVersionOverrides/WebEngine*
	@rm -rf $(DESTDIR)$(qt6prefix)/lib/cmake/Qt6Designer/*WebEngine*
	@rm -rf $(DESTDIR)$(qt6prefix)/lib/cmake/Qt6Qml/QmlPlugins/*webengine*
	@rm -rf $(DESTDIR)$(qt6prefix)/lib/libQt6WebEngine*
	@rm -rf $(DESTDIR)$(qt6prefix)/lib/pkgconfig/Qt6WebEngine*
	@rm -rf $(DESTDIR)$(qt6prefix)/libexec/QtWebEngineProcess
	@rm -rf $(DESTDIR)$(qt6prefix)/metatypes/qt6webengine*
	@rm -rf $(DESTDIR)$(qt6prefix)/mkspecs/modules/qt_lib_webengine*
	@rm -rf $(DESTDIR)$(qt6prefix)/modules/WebEngine*
	@rm -rf $(DESTDIR)$(qt6prefix)/plugins/designer/libqwebengine*
	@rm -rf $(DESTDIR)$(qt6prefix)/qml/QtWebEngine
	@rm -rf $(DESTDIR)$(qt6prefix)/resources/qtwebengine*
	@rm -rf $(DESTDIR)$(qt6prefix)/translations/qtwebengine_locales
