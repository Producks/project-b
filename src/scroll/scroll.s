WasteTimeUntilNoNMI:
  BIT PPUSTATUS
  BVS WasteTimeUntilNoNMI

PrepareSplitScroll:
; add logic here
  LDA #$00

SpriteZeroHitLoop:
  BIT PPUSTATUS
  BVC SpriteZeroHitLoop

  STA PPUADDR ; Nametable numba
  STA PPUSCROLL ; Y to $2005

; Hblank write
  STA PPUSCROLL ; X to $2005
  STY PPUADDR   ; coarse YY XXXX
  RTS
