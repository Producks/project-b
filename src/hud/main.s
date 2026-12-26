  .include "/hud/time.s"
  .include "/hud/score.s"
  .include "/hud/power.s"
  .include "/hud/gfx.s"

InitHud:
  LDA #$0A ; Set the base tile powa value
  LDX #$05
@loop:
  STA HudArrowPower, X
  DEX
  BPL @loop

  LDA #<HudGFX
  STA temp_lo
  LDA #>HudGFX
  STA temp_hi
  JSR DrawGraphicsPointer

; Setup sprite 0 hit for the hud
  LDA #$17
  STA OAM_DMA
  LDA #$0B
  STA OAM_DMA + 1
  LDA #$C9
  STA OAM_DMA + 3
  RTS

CommonFrameHud:
  JSR TickTime
  JMP UpdatePowerHud
