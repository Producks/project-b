; A = time to set
SetTime:
  LDY #$00 ; Ten counter
@Loop:
  CMP #$0A
  BCC SetSingleDigit
  SEC
  SBC #$0A
  INY
  BNE @Loop

SetSingleDigit:
  STY HudBufferTimeTens
  STA HudBufferTimeOnes
  LDA #$3C ; Set timer to 60 frame. Which should be ~ 1 second every 60 NMI
  STA SecondTimer
  RTS

CheckDeathTimer:
  LDA HudBufferTimeTens
  BNE LeaveTickTime
SetDeathTimer:
  INC Dead ; GG
  RTS

TickTime:
  DEC SecondTimer
  BPL LeaveTickTime
  LDA #$3C
  STA SecondTimer

  DEC VRAM_Update
  LDA #FIVE_ScoreAmount | HundredThousandsScore
  JSR AddScore
  JSR UpdatePowerHud

  DEC HudBufferTimeOnes
  BEQ CheckDeathTimer
  BPL LeaveTickTime
  LDA #$09
  STA HudBufferTimeOnes
  DEC HudBufferTimeTens

LeaveTickTime:
  RTS

; Always add 10 seconds?
AddTime:
  INC HudBufferTimeTens
  LDA HudBufferTimeTens
  CMP #$0A
  BNE LeaveAddTime
  LDA #$09
  STA HudBufferTimeTens
  STA HudBufferTimeOnes
LeaveAddTime:
  RTS
