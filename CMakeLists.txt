cmake_minimum_required(VERSION 3.20)

# Toolchain, project()'ten ÖNCE gelmeli
set(CMAKE_TOOLCHAIN_FILE "${CMAKE_SOURCE_DIR}/cmake/arm-none-eabi.cmake" CACHE PATH "")

project(BareMetalLED C CXX ASM)

# CPU flagleri LİSTE olarak
set(CPU_FLAGS
    -mcpu=cortex-m4
    -mthumb
    -mfloat-abi=hard
    -mfpu=fpv4-sp-d16
)

set(LD_FLAGS
    -T${CMAKE_SOURCE_DIR}/linker/tm4c123g.ld
    -Wl,-Map=${PROJECT_NAME}.map
    --specs=nosys.specs
    --specs=nano.specs
    -nostartfiles
    -lstdc++          # C++ standart kütüphane fonksiyonlarını bağlamak için eklendi
    -lm
)

file(GLOB_RECURSE SRC_FILES "src/*.c" "src/*.cpp" "startup/*.c" "startup/*.cpp")

add_executable(${PROJECT_NAME}.elf ${SRC_FILES})

target_compile_options(${PROJECT_NAME}.elf PRIVATE
    ${CPU_FLAGS}
    -O0 -g3
    -Wall -Wextra
)

target_link_options(${PROJECT_NAME}.elf PRIVATE
    ${CPU_FLAGS}
    ${LD_FLAGS}
)

target_include_directories(${PROJECT_NAME}.elf PRIVATE inc)

# Toolchain araçlarını bul
find_program(CMAKE_OBJCOPY arm-none-eabi-objcopy REQUIRED)
find_program(CMAKE_SIZE    arm-none-eabi-size    REQUIRED)

add_custom_command(TARGET ${PROJECT_NAME}.elf POST_BUILD
    COMMAND ${CMAKE_OBJCOPY} -O binary  $<TARGET_FILE:${PROJECT_NAME}.elf> ${PROJECT_NAME}.bin
    COMMAND ${CMAKE_OBJCOPY} -O ihex    $<TARGET_FILE:${PROJECT_NAME}.elf> ${PROJECT_NAME}.hex
    COMMAND ${CMAKE_SIZE}               $<TARGET_FILE:${PROJECT_NAME}.elf>
    COMMENT "Generating .bin and .hex"
)