UpdatePowerHud:
  LDX #$05
  LDY PowerAmount
  BEQ NoArrow

PowerArrow:
  LDA #$0B ; powa arrow
PowerArrowLoop:
  STA HudArrowPower, X
  DEX
  BMI LeaveUpdateArrow
  DEY
  BNE PowerArrowLoop

NoArrow:
  LDA #$0A ; No arrow
NoArrowLoop:
  STA HudArrowPower, X
  DEX
  BPL NoArrowLoop

LeaveUpdateArrow:
  RTS
