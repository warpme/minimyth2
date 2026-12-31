
GARNAME      = ffmpeg9.1-mythtv
CATEGORIES   = lib
GARVERSION   = 9.1
MASTER_SITES = 
DISTFILES    = 

DESCRIPTION = 
define BLURB
endef

DEPENDS   = myth/mythtv

include ../../minimyth.conf.mk

ifneq (,$(filter master,$(mm_VERSION_MYTH)))
MYTHTV_VER_SUFFIX = -37
else
MYTHTV_VER_SUFFIX = -$(mm_VERSION_MYTH)
endif

ifneq (,$(filter 35 36,$(mm_VERSION_MYTH)))
MYTHTV_VER_SUFFIX = 
endif

HEADERS_DIRS   = libavcodec    libavdevice    libavfilter    libavformat    libavutil    libswresample    libswscale
PC_FILES       = libavcodec.pc libavdevice.pc libavfilter.pc libavformat.pc libavutil.pc libswresample.pc libswscale.pc
DEST_LIB_FILES = libavcodec*  libavdevice*  libavfilter*  libavformat*  libavutil*  libswresample*  libswscale*
SRC_LIB_FILES  = \
 libmythavcodec$(MYTHTV_VER_SUFFIX).so.63.24.100 \
 libmythavcodec$(MYTHTV_VER_SUFFIX).so.63 \
 libmythavdevice$(MYTHTV_VER_SUFFIX).so.63.5.100 \
 libmythavdevice$(MYTHTV_VER_SUFFIX).so.63 \
 libmythavfilter$(MYTHTV_VER_SUFFIX).so.12.8.100 \
 libmythavfilter$(MYTHTV_VER_SUFFIX).so.12 \
 libmythavformat$(MYTHTV_VER_SUFFIX).so.63.16.100 \
 libmythavformat$(MYTHTV_VER_SUFFIX).so.63 \
 libmythavutil$(MYTHTV_VER_SUFFIX).so.61.19.100 \
 libmythavutil$(MYTHTV_VER_SUFFIX).so.61 \
 libmythswresample$(MYTHTV_VER_SUFFIX).so.7.6.100 \
 libmythswresample$(MYTHTV_VER_SUFFIX).so.7 \
 libmythswscale$(MYTHTV_VER_SUFFIX).so.10.5.100 \
 libmythswscale$(MYTHTV_VER_SUFFIX).so.10
DEST_BIN_FILES = ffmpeg ffprobe ffplay
SRC_BIN_FILES  = mythffmpeg mythffprobe mythffplay

CONFIGURE_SCRIPTS = 
BUILD_SCRIPTS     = 
INSTALL_SCRIPTS   = custom

delete-headers:
	@echo "deleting installed headers" ; \
	 for file in $(HEADERS_DIRS) ; do \
		if [ -e $(DESTDIR)$(includedir)/mythtv/$${file} ] ; then \
			rm -rfv $(DESTDIR)$(includedir)/$${file} ; \
	 fi ; \
	 done

delete-pcfiles:
	@echo "deleting PC files" ; \
	 for file in $(PC_FILES) ; do \
		if [ -e $(DESTDIR)$(libdir)/pkgconfig/$${file} ] ; then \
			rm -rfv $(DESTDIR)$(libdir)/pkgconfig/$${file} ; \
	 fi ; \
	 done

delete-libs:
	@echo "deleting lib files" ; \
	 for file in $(DEST_LIB_FILES) ; do \
		rm -rfv $(DESTDIR)$(libdir)/$${file} ; \
	 done

delete-bins:
	@echo "deleting bin files" ; \
	 for file in $(DEST_BIN_FILES) ; do \
		if [ -e $(DESTDIR)$(bindir)/$${file} ] ; then \
			rm -rfv $(DESTDIR)$(bindir)/$${file} ; \
	 fi ; \
	 done

install-custom: delete-headers delete-pcfiles delete-libs delete-bins
	@echo "symlinking headers" ; \
	 for file in $(HEADERS_DIRS) ; do \
		if [ -e $(DESTDIR)$(includedir)/mythtv/$${file} ] ; then \
			ln -srfv $(DESTDIR)$(includedir)/mythtv/$${file} $(DESTDIR)$(includedir)/ ; \
		fi ; \
	 done
	@echo "installing PC files" ; \
	 for file in $(PC_FILES) ; do \
		if [ -e $(WORKDIR)/../../files/$${file} ] ; then \
			cp -fv $(WORKDIR)/../../files/$${file} $(DESTDIR)$(libdir)/pkgconfig/ ; \
		fi ; \
	 done
	@echo "installing lib files" ; \
	 for file in $(SRC_LIB_FILES) ; do \
		if [ -e $(DESTDIR)$(libdir)/$${file} ] ; then \
			destfile=$$(echo $${file} | sed -e 's/myth//g' -e 's/$(MYTHTV_VER_SUFFIX)//g') ; \
			destsofile=$$(echo $${destfile} | sed -e 's/so.*/so/g') ; \
			echo $${destfile} ; \
			echo $${destsofile} ; \
			ln -srfv $(DESTDIR)$(libdir)/$${file} $(DESTDIR)$(libdir)/$${destfile} ; \
			ln -srfv $(DESTDIR)$(libdir)/$${file} $(DESTDIR)$(libdir)/$${destsofile} ; \
		fi ; \
	 done
	@echo "installing bin files" ; \
	 for file in $(SRC_BIN_FILES) ; do \
		if [ -e $(DESTDIR)$(bindir)/$${file} ] ; then \
			destfile=$$(echo $${file} | sed -e 's/myth//g') ; \
			echo $${destfile} ; \
			ln -srfv $(DESTDIR)$(bindir)/$${file} $(DESTDIR)$(bindir)/$${destfile} ; \
		fi ; \
	 done

include ../../gar.mk

clean-all: delete-headers delete-pcfiles delete-libs delete-bins
	@$(MAKE) clean
