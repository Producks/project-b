DisableNMI:
	LDA #PPUCTRL_BASE_2400 | PPUCTRL_WRITE_HORIZONTAL | PPUCTRL_SPRITE_0000 | PPUCTRL_BACKGROUND_1000 | PPUCTRL_SPRITE_SIZE_8x8 | PPUCTRL_NMI_DISABLED
	STA PPUCTRL_Mirror
	STA PPUCTRL
	RTS

EnableNMI:
	LDA #PPUCTRL_BASE_2400 | PPUCTRL_WRITE_HORIZONTAL | PPUCTRL_SPRITE_0000 | PPUCTRL_BACKGROUND_1000 | PPUCTRL_SPRITE_SIZE_8x8 | PPUCTRL_NMI_ENABLED
	STA PPUCTRL_Mirror
	STA PPUCTRL
	RTS

DisablePPU:
  LDA #PPUMASK_DISABLE_SPRITE_RENDERING | PPUMASK_DISABLE_BACKGROUND_RENDERING | PPUMASK_ENABLE_LEFT_8_BACKGROUND_PIXEL | PPUMASK_ENABLE_LEFT_8_SPRITE_PIXEL
  STA PPUMASK_Mirror
  BNE WaitNMI

EnablePPU:
  LDA #PPUMASK_ENABLE_SPRITE_RENDERING | PPUMASK_ENABLE_BACKGROUND_RENDERING | PPUMASK_ENABLE_LEFT_8_BACKGROUND_PIXEL | PPUMASK_ENABLE_LEFT_8_SPRITE_PIXEL
  STA PPUMASK_Mirror

WaitNMI:
  LDA NMI_flag
@Loop:
  CMP NMI_flag
  BEQ @Loop
  RTS

LeaveDrawGraphicsPointer:
  RTS

; temp_lo and high hold the data where we are reading from
; Len - 1 = true len. Because 0 count!
DrawGraphicsPointer:
  LDY #$FF
ReadAddressDrawGraphics:
  INY
  LDX PPUSTATUS
  LDA (temp_lo), Y
  BEQ LeaveDrawGraphicsPointer ; Check if we found the terminating 0
  STA PPUADDR
  INY
  LDA (temp_lo), Y
  STA PPUADDR
  INY
  LDA (temp_lo), Y
  BMI DrawRepeatPointer
  TAX
DrawNormalPointerLoop:
  INY
  LDA (temp_lo), Y
  STA PPUDATA
  DEX
  BPL DrawNormalPointerLoop
  BMI ReadAddressDrawGraphics

DrawRepeatPointer:
  AND #$7F ; Get rid of the left bit
  TAX
  INY
  LDA (temp_lo), Y
DrawRepeatPointerLoop:
  STA PPUDATA
  DEX
  BPL DrawRepeatPointerLoop
  BMI ReadAddressDrawGraphics

BlankScreen:
  LDX PPUSTATUS
  LDA #$24
  STA PPUADDR
  LDA #$80
  STA PPUADDR
  LDX #$1A
  JSR BlankScreenRoutine

  LDA #$20
  STA PPUADDR
  LDA #$00
  STA PPUADDR
  LDX #$1E
  LDA #$FE
  JMP SetY

BlankScreenRoutine:
  LDA #$FC
SetY:
@SetY:
  LDY #$20
@Loop:
  STA PPUDATA
  DEY
  BNE @Loop
  DEX
  BNE @SetY
  RTS

HideAllSprites:
  LDY #$00
  LDA #$F0
@Loop:
  STA OAM_DMA, Y
  INY
  INY
  INY
  INY
  BNE @Loop
  RTS

UpdateHeld:
  LDA Controller_Press
  TAY
  EOR Controller_Held
  AND Controller_Press
  STA Controller_Press
  STY Controller_Held
  RTS
