UpdatePowerHud:
  LDX #$05
  LDY PowerAmount
  BEQ NoArrow

PowerArrow:
  LDA #$FE ; powa arrow
PowerArrowLoop:
  STA HudArrowPower, X
  DEX
  BMI LeaveUpdateArrow
  DEY
  BNE PowerArrowLoop

NoArrow:
  LDA #$FD ; No arrow
NoArrowLoop:
  STA HudArrowPower, X
  DEX
  BPL NoArrowLoop

LeaveUpdateArrow:
  RTS
