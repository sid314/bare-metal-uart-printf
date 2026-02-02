set(CMAKE_SYSTEM_NAME Generic)
set(CMAKE_SYSTEM_PROCESSOR avr)

# Specify the cross-compiler
set(CMAKE_C_COMPILER avr-gcc)
set(CMAKE_CXX_COMPILER avr-g++)

# Force CMake to skip the standard compiler tests (which fail on bare metal)
set(CMAKE_TRY_COMPILE_TARGET_TYPE STATIC_LIBRARY)

# Adjust these for your specific Arduino (e.g., atmega328p for Uno)
set(MCU "atmega328p")
set(F_CPU "16000000UL")

add_compile_options("-mmcu=${MCU}")
add_compile_options("-DF_CPU=${F_CPU}")
add_compile_options("-Os") # Optimize for size
