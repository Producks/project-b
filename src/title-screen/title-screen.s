TitleScreen:
  JSR BlankScreen
  JSR HideAllSprites

  LDA #<PaletteTitleScreen
  STA temp_lo
  LDA #>PaletteTitleScreen
  STA temp_hi
  JSR DrawGraphicsPointer

  LDA #$10
  JSR SetTime
  DEC VRAM_Update

  LDA #$17
  STA OAM_DMA
  LDA #$0B
  STA OAM_DMA + 1
  LDA #$C9
  STA OAM_DMA + 3

  JSR EnableNMI
  JSR EnablePPU

b:
  LDA #$00
  STA temp_hi
waste:
  BIT PPUSTATUS
  bvs waste

; Split X/Y scroll

; Cleanly setting the complete scroll position (X and Y) mid-screen takes four writes:
; 
;     Nametable number << 2 (that is: $00, $04, $08, or $0C) to $2006
;     Y to $2005
;     X to $2005
;     Low byte of nametable address to $2006, which is ((Y & $F8) << 2) | (X >> 3)
PrepareSplitScroll:
;  LDA nametable_y
  LDA #$00
  LDX #$00
  LDY #$00

@Loop:
  BIT PPUSTATUS
  BVC @Loop

  STA PPUADDR ; Nametable numba
  STA PPUSCROLL ; Y to $2005

; Hblank write
  STA PPUSCROLL ; X to $2005
  STY PPUADDR   ; coarse YY XXXX

  JSR TickTime
  JSR WaitNMI
  JMP b

PaletteTitleScreen:
  .byte $3F, $00
  .byte MACRO_LEN(@start, @end)
@start:
  .byte $0C, $0F, $16, $30
  .byte $0C, $0F, $0F, $0F
  .byte $0C, $0F, $0F, $0F
  .byte $0C, $0F, $0F, $0F
  .byte $0C, $0A, $1A, $2A
  .byte $0C, $0F, $0F, $0F
  .byte $0C, $0F, $0F, $0F
  .byte $0C, $0F, $0F, $0F
@end:

SetHudBlack:
  .byte $24, $00, MACRO_LEN_REPEAT($80), $FD

HudTimeGFX:
 .byte $24, $43
 .byte MACRO_LEN(@start, @end)
@start: 
 .byte $29, $14, $16, $12
@end:

HudScoreGFX:
 .byte $24, $4E
 .byte MACRO_LEN(@start, @end)
@start:
 .byte $19, $11, $17, $28, $12
@end:

HudFrozenDigit:
 .byte $24, $73
 .byte MACRO_LEN(@start, @end)
@start:
 .byte $00
@end:

 .byte EOF

HudBlobSprite:
