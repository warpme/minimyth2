
GARNAME    = opengl
LICENSE    =

DESCRIPTION = 
define BLURB
endef

DEPENDS = \
	$(if $(filter mesa,$(mm_OPENGL_PROVIDER)),opengl/mesa) \
	$(if $(filter mesa-git,$(mm_OPENGL_PROVIDER)),opengl/mesa-git) \
	$(if $(filter mesa-powervr,$(mm_OPENGL_PROVIDER)),opengl/mesa-powervr) \
	$(if $(filter glmark2,$(mm_SOFTWARE)),opengl/glmark2) \
	$(if $(filter kmscube,$(mm_SOFTWARE)),opengl/kmscube) \
	$(if $(filter mesa-demos,$(mm_SOFTWARE)),opengl/mesa-demos) \
	opengl/glslang \
	opengl/glu \

include ../../gar.mk

clean-all:
	@$(foreach dir, $(wildcard ../mesa ../mesa-* ../mesa-demos ../glu ../freeglut ../glew ../virtualgl ../glmark2 ../kmscube ../glslang), $(MAKE) clean clean-all -C $(dir) ; )
	@$(MAKE) clean
