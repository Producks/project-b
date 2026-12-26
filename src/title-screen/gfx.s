TitleScreenGFX:

PaletteTitleScreen:
  .byte $3F, $00
  .byte MACRO_LEN(@start, @end)
@start:
  .byte $0C, $0F, $0F, $0F
  .byte $0C, $0F, $0F, $0F
  .byte $0C, $0F, $0F, $0F
  .byte $0C, $0F, $16, $30
  .byte $0C, $0A, $1A, $2A
  .byte $0C, $0F, $0F, $0F
  .byte $0C, $0F, $0F, $0F
  .byte $0C, $0F, $0F, $0F
@end:

;AttributeTitleScreenFill:
;  .byte $23, $C0
;  .byte MACRO_LEN(@start, @end)
;@start:
;  
;@end:

  .byte EOF
