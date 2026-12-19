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

  JSR EnableNMI
  JSR EnablePPU
b:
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
  .byte $0C, $0F, $0F, $0F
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
