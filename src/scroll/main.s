SpriteZeroHitScroll:
WasteTimeUntilNoNMI:
  BIT PPUSTATUS
  BVS WasteTimeUntilNoNMI

; Do logic here to waste time? Or before it...
PrepareSplitScroll:
  LDA #$00

SpriteZeroHitLoop:
  BIT PPUSTATUS
  BVC SpriteZeroHitLoop

  STA PPUADDR ; Nametable numba
  STA PPUSCROLL ; Y to $2005

; Hblank write
  STA PPUSCROLL ; X to $2005
  STA PPUADDR   ; coarse YY XXXX
  RTS
