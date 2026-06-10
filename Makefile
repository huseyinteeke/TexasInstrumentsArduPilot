# Target project name
TARGET = BareMetalLED

# Configure SHELL to use MSYS2 sh if available (to support mkdir -p and rm -rf on Windows)
ifneq ($(wildcard C:/msys64/usr/bin/sh.exe),)
    SHELL = C:/msys64/usr/bin/sh.exe
    export PATH := C:/msys64/usr/bin:$(PATH)
endif

# Toolchain configuration
PREFIX = arm-none-eabi-
CC      = $(PREFIX)gcc
CXX     = $(PREFIX)g++    # 🛠️ C++ Derleyicisi eklendi
CP      = $(PREFIX)objcopy
SZ      = $(PREFIX)size
HEX     = $(CP) -O ihex
BIN     = $(CP) -O binary

# Directory structure
BUILD_DIR = build
SRC_DIRS  = src startup
INC_DIRS  = inc

# Source and Object files (🛠️ Hem .c hem .cpp dosyalarını otomatik tarar)
SRCS_C   = $(foreach dir,$(SRC_DIRS),$(wildcard $(dir)/*.c))
SRCS_CPP = $(foreach dir,$(SRC_DIRS),$(wildcard $(dir)/*.cpp))

OBJS = $(patsubst %.c,$(BUILD_DIR)/%.o,$(SRCS_C)) \
       $(patsubst %.cpp,$(BUILD_DIR)/%.o,$(SRCS_CPP))

# CPU and FPU flags
CPU = -mcpu=cortex-m4
FPU = -mfpu=fpv4-sp-d16
FLOAT-ABI = -mfloat-abi=hard
MCU = $(CPU) -mthumb $(FPU) $(FLOAT-ABI)

# Compiler flags
CFLAGS   = $(MCU) $(addprefix -I,$(INC_DIRS)) -O0 -g3 -Wall -Wextra
CXXFLAGS = $(CFLAGS) -std=c++17 -fno-exceptions -fno-rtti # 🛠️ C++ Flagleri (Gömülü için RTTI ve Exception kapatıldı)

# Linker flags (🛠️ C++ Standart kütüphaneleri -lstdc++ ve -lm eklendi)
LDSCRIPT = linker/tm4c123g.ld
LDFLAGS = $(MCU) -T$(LDSCRIPT) -Wl,-Map=$(BUILD_DIR)/$(TARGET).map --specs=nosys.specs --specs=nano.specs -nostartfiles -lstdc++ -lm

# Flashing Tool Configuration
FLASH_TOOL ?= openocd
OPENOCD ?= openocd
OPENOCD_FLAGS ?= -f board/ek-tm4c123gxl.cfg -c "program $(BUILD_DIR)/$(TARGET).bin verify reset exit"
LM4FLASH ?= lm4flash

# Default Rule: build the target
all: $(BUILD_DIR)/$(TARGET).elf $(BUILD_DIR)/$(TARGET).bin $(BUILD_DIR)/$(TARGET).hex

# Compile C files
$(BUILD_DIR)/%.o: %.c | $(BUILD_DIR)
	@mkdir -p $(dir $@)
	$(CC) -c $(CFLAGS) $< -o $@

# 🛠️ Compile C++ files (Yeni kural)
$(BUILD_DIR)/%.o: %.cpp | $(BUILD_DIR)
	@mkdir -p $(dir $@)
	$(CXX) -c $(CXXFLAGS) $< -o $@

# Link ELF (🛠️ Buraya | $(BUILD_DIR) eklendi ve CXX ile linkleniyor)
$(BUILD_DIR)/$(TARGET).elf: $(OBJS) | $(BUILD_DIR)
	$(CXX) $(OBJS) $(LDFLAGS) -o $@
	$(SZ) $@

# Generate BIN
$(BUILD_DIR)/%.bin: $(BUILD_DIR)/%.elf
	$(BIN) $< $@

# Generate HEX
$(BUILD_DIR)/%.hex: $(BUILD_DIR)/%.elf
	$(HEX) $< $@

# Create build directory
$(BUILD_DIR):
	@mkdir -p $@

# Clean artifacts
clean:
	rm -rf $(BUILD_DIR)

# Upload/Flash target
flash: all
ifeq ($(FLASH_TOOL),openocd)
	$(OPENOCD) $(OPENOCD_FLAGS)
else ifeq ($(FLASH_TOOL),lm4flash)
	$(LM4FLASH) $(BUILD_DIR)/$(TARGET).bin
else
	@echo "Error: Unknown FLASH_TOOL '$(FLASH_TOOL)'"
	@exit 1
endif

.PHONY: all clean flash