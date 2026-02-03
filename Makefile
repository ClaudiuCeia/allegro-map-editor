# Simple Linux build for Allegro 4.x

CXX ?= g++
PKG_CONFIG ?= pkg-config

TARGET := build/allmap-editor

SRC := $(shell find source -name '*.cpp')
OBJ := $(SRC:source/%.cpp=build/%.o)

CXXFLAGS ?= -O2 -g -std=gnu++98 -Wall
CPPFLAGS ?= -Isource
LDFLAGS ?=

ALLEGRO_PKG ?= allegro
ALLEGRO_CFLAGS := $(shell $(PKG_CONFIG) --cflags $(ALLEGRO_PKG) 2>/dev/null)
ALLEGRO_LIBS := $(shell $(PKG_CONFIG) --libs $(ALLEGRO_PKG) 2>/dev/null)

ifeq ($(strip $(ALLEGRO_CFLAGS)),)
ALLEGRO_PKG := allegro4
ALLEGRO_CFLAGS := $(shell $(PKG_CONFIG) --cflags $(ALLEGRO_PKG) 2>/dev/null)
ALLEGRO_LIBS := $(shell $(PKG_CONFIG) --libs $(ALLEGRO_PKG) 2>/dev/null)
endif

ifeq ($(strip $(ALLEGRO_LIBS)),)
$(warning Allegro 4 pkg-config libs not found; falling back to -lalleg)
ALLEGRO_LIBS := -lalleg
endif

.PHONY: all clean

all: $(TARGET)

$(TARGET): $(OBJ)
	@mkdir -p $(dir $@)
	$(CXX) $(CXXFLAGS) $(OBJ) -o $@ $(LDFLAGS) $(ALLEGRO_LIBS)

build/%.o: source/%.cpp
	@mkdir -p $(dir $@)
	$(CXX) $(CXXFLAGS) $(CPPFLAGS) $(ALLEGRO_CFLAGS) -c $< -o $@

clean:
	rm -rf build
