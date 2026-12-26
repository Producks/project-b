HudGFX:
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

HudAttributeData:
  .byte $27, $C0
  .byte MACRO_LEN_REPEAT($08), $FF

 .byte EOF
