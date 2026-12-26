AS := nasm
BUILD := build

ASFLAGS := -f elf64
BOOT_ASFLAGS := -f bin

ASM_SOURCES := $(shell find . -type f -name '*.asm' -not -path './$(BUILD)/*')
BOOT_SOURCES := $(patsubst ./%,%,$(filter ./boot/%,$(ASM_SOURCES)))
KERNEL_SOURCES := $(filter-out ./boot/%,$(ASM_SOURCES))

BOOT_OUTPUTS := $(patsubst %.asm,$(BUILD)/%.bin,$(BOOT_SOURCES))
KERNEL_OUTPUTS := $(patsubst %.asm,$(BUILD)/%.o,$(KERNEL_SOURCES))

.PHONY: all clean

all: $(BOOT_OUTPUTS) $(KERNEL_OUTPUTS)

$(BUILD)/boot/%.bin: boot/%.asm
	@mkdir -p $(dir $@)
	@$(AS) $(BOOT_ASFLAGS) $< -o $@

$(BUILD)/%.o: %.asm
	@mkdir -p $(dir $@)
	@$(AS) $(ASFLAGS) $< -o $@

clean:
	rm -rf $(BUILD)
