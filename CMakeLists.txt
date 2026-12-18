cmake_minimum_required(VERSION 3.31)

project(AVR_Toolchain C CXX)



#this stuff should go into the toolchain file later
function(gcc_partname_to_avrdude GCC_MCU OUTPUT)
    string(TOLOWER "${GCC_MCU}" MCU)

    if(MCU MATCHES "^atmega")
        string(REGEX REPLACE "^atmega" "m" PART "${MCU}")

    elseif(MCU MATCHES "^attiny")
        string(REGEX REPLACE "^attiny" "t" PART "${MCU}")

    elseif(MCU MATCHES "^atxmega")
        string(REGEX REPLACE "^atxmega" "x" PART "${MCU}")

    elseif(MCU MATCHES "^at90can")
        string(REGEX REPLACE "^at90can" "c" PART "${MCU}")

    elseif(MCU MATCHES "^at90usb")
        string(REGEX REPLACE "^at90usb" "usb" PART "${MCU}")

    elseif(MCU MATCHES "^at90pwm")
        string(REGEX REPLACE "^at90pwm" "pwm" PART "${MCU}")

    elseif(MCU MATCHES "^at90s")
        string(REGEX REPLACE "^at90s" "" PART "${MCU}")

    elseif(MCU MATCHES "^ata")
        string(REGEX REPLACE "^ata" "a" PART "${MCU}")

    elseif(MCU MATCHES "^avr[0-9]+")
        string(REGEX REPLACE "^avr" "" PART "${MCU}")

    else()
        set(PART "")
    endif()

    set(${OUTPUT} "${PART}" PARENT_SCOPE)
endfunction()



# Set system name, etc.
set(CMAKE_SYSTEM_NAME Generic)
set(CMAKE_SYSTEM_PROCESSOR avr)

# Set programs
find_program(AVR_GCC "avr-gcc") 
find_program(AVR_OBJCOPY "avr-objcopy")
find_program(AVRDUDE "avrdude")

set(CMAKE_C_COMPILER ${AVR-GCC})
set(CMAKE_CXX_COMPILER ${AVR-GCC})

message(STATUS "avr-gcc: ${AVR_GCC}")
message(STATUS "avr-objcopy: ${AVR_OBJCOPY}")
message(STATUS "avrdude: ${AVRDUDE}")


set(EXE_NAME "AVR_Toolchain_Test")

add_executable(${EXE_NAME})

target_sources(${EXE_NAME} PRIVATE main.c)

target_compile_options(${EXE_NAME} PRIVATE "-o build/${PROJECT_NAME}.elf")

add_custom_command(
    TARGET ${EXE_NAME}
    POST_BUILD
    COMMAND ${AVR_OBJCOPY}
        -O ihex
        $<TARGET_FILE:${EXE_NAME}>
        Main.hex
    COMMENT "Generating Intel HEX file"
    VERBATIM
)
