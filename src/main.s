.include "../inc/ppu.inc"
.include "../inc/controller.inc"
.include "../inc/ram.inc"
.include "../inc/score.inc"
.include "../inc/general.inc"

.include "../macro/macro.inc"

.segment "HEADER"
  .byte "NES", $1a
  .byte $02         ; PRG-ROM size LSB (32k)
  .byte $01         ; CHR-ROM size LSB (8k)
  .byte %00000001   ; Vertical scrolling
  .byte %00001000   ; iNes 2.0
  .byte $00         ; Sub mapper & mapper number
  .byte $00         ; PRG-ROM/CHR-ROM size MSB
  .byte $00         ; PRG-RAM/EEPROM size
  .byte $00         ; CHR-RAM size
  .byte $00         ; CPU/PPU Timing
  .byte $00         ; When Byte 7 AND 3 =1: Vs. System Type
  .byte $00         ; Miscellaneous ROMs
  .byte $00         ; Default Expansion Device

.segment "CODE"
  .include "/vectors/main.s"
  .include "/title-screen/main.s"
  .include "/hud/main.s"
  .include "helper.s"

InitBoot:
  JSR InitHud
  JSR TitleScreen

CommonFrame:

GameplayLoop:

.segment "VECTORS"
 .word NMI
 .word RESET
 .word IRQ

.segment "TILES"
 .incbin "../chr/gfx.chr"
