# Firmware

Tweaked for ATMega644
Using GreatCowBASIC/AVRASM2, https://github.com/GreatCowBASIC/AVRASM2

### Changes made:

- Power led polarity backwards so cbi/sbi swapped.
- Memory mapped IO needs rewrite due to sbi/cbi only working on low I/O addressed
- Timer registers are different, changeds to match desired settings

### Docs

- [ATmega32 Datasheet](https://ww1.microchip.com/downloads/en/DeviceDoc/doc2503.pdf)
- [ATmega644 Datasheet](https://ww1.microchip.com/downloads/en/DeviceDoc/doc2593.pdf)
- [AVR Instruction Set Manual](https://ww1.microchip.com/downloads/en/devicedoc/AVR-Instruction-Set-Manual-DS40002198A.pdf)