cmake_minimum_required(VERSION 3.15)
project(ArduinoBareMetalUART C)

set(CMAKE_EXPORT_COMPILE_COMMANDS ON)

if(NOT MCU)
  set(MCU "atmega328p")
endif()

file(GLOB_RECURSE SOURCES "src/*.c")

add_executable(uart.elf ${SOURCES})

target_include_directories(uart.elf PUBLIC include)

target_compile_options(uart.elf PUBLIC "-mmcu=${MCU}" "-Os" "-Wall")
target_link_options(uart.elf PUBLIC "-mmcu=${MCU}")

add_custom_command(TARGET uart.elf POST_BUILD
    COMMAND avr-objcopy -O ihex -R .eeprom uart.elf uart.hex
    COMMENT "Generating HEX file for flashing"
)

set(PROG_TYPE "arduino")
set(PROG_PORT "/dev/ttyACM0")
set(BAUD_RATE "115200")

add_custom_target(upload
    COMMAND avrdude -v -p ${MCU} -c ${PROG_TYPE} -P ${PROG_PORT} -b ${BAUD_RATE} -U flash:w:uart.hex:i
    DEPENDS uart.elf
    COMMENT "Flashing uart.hex to Arduino on ${PROG_PORT}"
)

add_custom_target(monitor
    COMMAND screen ${PROG_PORT} ${BAUD_RATE}
    COMMENT "Opening serial monitor..."
)
