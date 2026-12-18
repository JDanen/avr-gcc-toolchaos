
find_program(AVR_GCC "avr-gcc") 
find_program(AVR_OBJCOPY "avr-objcopy")
find_program(AVRDUDE "avrdude")

message("avr-gcc: ${AVR_GCC}")
message("avr-objcopy: ${AVR_OBJCOPY}")
message("avrdude: ${AVRDUDE}")
