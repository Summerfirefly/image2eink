CC      := gcc
CFLAGS  += -Iinclude -std=c11 -Wall -Wextra
LD      := gcc
LDFLAGS += -lm

TARGET := image2eink
TMPDIR := build

SRCS := $(wildcard src/*.c)
OBJS := $(patsubst src/%.c, $(TMPDIR)/%.o, $(SRCS))

.PHONY: all clean

all: $(TMPDIR)/$(TARGET)

$(TMPDIR)/$(TARGET): $(OBJS)
	@mkdir -p $(dir $@)
	$(LD) -o $@ $(LDFLAGS) $(OBJS)

$(TMPDIR)/%.o: src/%.c
	@mkdir -p $(dir $@)
	$(CC) $(CFLAGS) -c $< -o $@

clean:
	-rm -rf $(TMPDIR)
