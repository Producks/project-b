; A = amount to add?
; xx00 0xx = the amount to add 0-7
; xxxx x000 = the index
AddScore:
  PHA
  AND #$07
  TAX
  PLA
  LSR
  LSR
  LSR

AddChain:
  STA temp_lo
  LDA HudBufferScore, X
  CLC
  ADC temp_lo
  STA HudBufferScore, X
  CMP #$0A
  BCC LeaveAddChain ; branch if Result < #$0A
  PHA
  LDA #$00
  STA HudBufferScore, X ; reset digit to 0
  PLA
  SEC
  SBC #$09 ; get reminder
  INX
  CPX #$06
  BNE AddChain

LeaveAddChain:
  RTS

; A = amount to sub should always be 5000 for player death
SubScore:
