TitleScreen:
  LDA #$3F
  STA PPUADDR
  LDA #$00
  STA PPUADDR
  LDY #$00
@Loop:
  LDA PaletteTitleScreen, Y
  STA PPUDATA
  INY
  CPY #$20
  BNE @Loop

;DumpArrowHud:

SetHudBlack:
  LDX PPUSTATUS
  LDA #$24
  STA PPUADDR
  LDA #$00
  STA PPUADDR
  LDY #$00
  LDA #$FF
SetHudBlackLoop:
  STA PPUDATA
  INY
  CPY #$80
  BNE SetHudBlackLoop

  LDY #$00
Loop:
  LDA TitleScreenGFX, Y
  STA PPUBuffer, Y
  INY
  CPY #$4E
  BNE Loop

  INC VRAM_Update
  LDA #$00
  STA PPUSCROLL_XMirror
  LDA #$00
  STA PPUSCROLL_YMirror

  JSR EnableNMI
  JSR WaitNMI

  LDY #$00
Loop2:
  LDA HudGFX, Y
  STA PPUBuffer, Y
  INY
  CPY #$14
  BNE Loop2
  INC VRAM_Update
  JSR WaitNMI

;  LDY #$00
;Loop3:
;  LDA BottomHudGFX, Y
;  STA PPUBuffer, Y
;  INY
;  CPY #$20
;  BNE Loop3
;
;  INC VRAM_Update
  LDA #$10
  JSR SetTime
  DEC VRAM_Update

  JSR WaitNMI
  JSR EnablePPU
b:
  JSR TickTime
  JSR WaitNMI
  JMP b


PaletteTitleScreen:
  .byte $0C, $0F, $16, $30
  .byte $0C, $0F, $0F, $0F
  .byte $0C, $0F, $0F, $0F
  .byte $0C, $0F, $0F, $0F
  .byte $0C, $0F, $0F, $0F
  .byte $0C, $0F, $0F, $0F
  .byte $0C, $0F, $0F, $0F
  .byte $0C, $0F, $0F, $0F

TitleScreenGFX:
  .byte $20, $C0, $20
  .byte $40, $41, $42, $43, $44, $45, $46, $47, $48, $49, $4A, $4B, $4C, $4D, $4E, $4F
  .byte $50, $51, $52, $53, $54, $55, $56, $57, $58, $59, $5A, $5B, $5C, $5D, $5E, $5F
  .byte $40, $41, $42, $43, $44, $45, $46, $47, $48, $49, $4A, $4B, $4C, $4D, $4E, $4F
  .byte $50, $51, $52, $53, $54, $55, $56, $57, $58, $59, $5A, $5B, $5C, $5D, $5E, $5F
  .byte $23, $C8, $04
  .byte $00, $00, $00, $00, $00, $00, $00, $00

HudGFX:
 .byte $24, $43, $08
 .byte $F9, $E4, $E6, $E2
 .byte $FF, $FF, $FF, $FF, $FF, $FF, $FF
 .byte $E9, $E1, $E7, $F8, $E2
 .byte $00

BottomHudGFX:
  .byte $24, $63, $0E
  .byte $FF 
  .byte $C0, $C0
  .byte $FF, $FF
  .byte $FF, $FF
  .byte $FF, $FF
  .byte $FF
  .byte $C0, $C0
  .byte $C0, $C0
  .byte $C0, $C0
  .byte $C0
  .byte $FF, $FF, $FF, $FF
  .byte $FF
  .byte $FE, $FE, $FD, $FD, $FD, $FD
  .byte $00
