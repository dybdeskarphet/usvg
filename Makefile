# usvgrender (render SVG to PNG and save SVG; tests are in scribbletest/svgtest.cpp); uses shared Makefile fragments from ulib/make

# if source contains ../ paths, this should be the <current> directory; if ../../, <parent>/<current>; etc.
# - this ensures object files remain under build directory
TOPDIR = usvg
MARCH = -march=native
EXCEPTIONS = 0
WARN_FLAGS = -Wshadow -Wno-unused-function

include ../ulib/make/shared.mk

TARGET = usvgrender
#TARGET = svgconcat
SOURCES = \
  svgnode.cpp \
  svgstyleparser.cpp \
  svgparser.cpp \
  svgpainter.cpp \
  svgwriter.cpp \
  cssparser.cpp \
  test/usvgrender.cpp
#  test/svgconcat.cpp

SOURCES += \
  ../pugixml/src/pugixml.cpp \
  geom.cpp \
  image.cpp \
  path2d.cpp \
  painter.cpp \
  ../nanovgXC/src/nanovg.c \

#SOURCES += \
#  ../miniz/miniz.c \
#  ../miniz/miniz_tdef.c \
#  ../miniz/miniz_tinfl.c

INC = . .. ../nanovgXC/src
# stb headers (e.g. Ascend: make STB_DIR=../../tangram-es/core/deps/stb); relative to this folder
STB_DIR ?= ../stb
INCSYS = ../pugixml/src $(STB_DIR)
DEFS = PUGIXML_NO_XPATH PUGIXML_NO_EXCEPTIONS NO_PAINTER_GL NO_PAINTER_SWU NO_MINIZ

LIBS =

ifeq ($(shell uname -s),Darwin)
include ../ulib/make/mac.mk
else
include ../ulib/make/unix.mk
endif
