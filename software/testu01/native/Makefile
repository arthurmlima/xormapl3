CC ?= cc
TESTU01_PREFIX ?= /usr/local
TESTU01_VERSION ?= 1.2.3
TESTU01_SOURCE_COMMIT ?= unknown
TESTU01_LIB_DIR := $(TESTU01_PREFIX)/lib
TESTU01_STATIC_LIBS := $(TESTU01_LIB_DIR)/libtestu01.a \
	$(TESTU01_LIB_DIR)/libprobdist.a \
	$(TESTU01_LIB_DIR)/libmylib.a

CPPFLAGS += -I$(TESTU01_PREFIX)/include
CPPFLAGS += -DXORMAP_TESTU01_VERSION=\"$(TESTU01_VERSION)\"
CPPFLAGS += -DXORMAP_TESTU01_SOURCE_COMMIT=\"$(TESTU01_SOURCE_COMMIT)\"
CFLAGS ?= -O3 -g
CFLAGS += -std=c11 -Wall -Wextra -Wpedantic
LDLIBS += -lm

.PHONY: all clean

all: xormap_testu01

xormap_testu01: xormap_testu01.c $(TESTU01_STATIC_LIBS)
	$(CC) $(CPPFLAGS) $(CFLAGS) $< $(LDFLAGS) $(TESTU01_STATIC_LIBS) $(LDLIBS) -o $@

clean:
	rm -f xormap_testu01
