NMI:
  PHA
	TXA
	PHA
	TYA
	PHA

; OAMDMA
  LDA #$00
  STA OAMADDR
  LDA #$02
  STA OAMDMA

  LDA VRAM_Update
  BEQ SetScrollNMI
  BMI DrawHudNMI

; Drawing routine for tiles, attribute and palette!
  LDY #$00
  LDA PPUBuffer, Y
StartDrawing:
  LDX PPUSTATUS
  STA PPUADDR
  INY
  LDA PPUBuffer, Y
  STA PPUADDR
  INY
  LDA PPUBuffer, Y
  TAX ; len
@Loop:
  INY
  LDA PPUBuffer, Y
  STA PPUDATA
  INY
  LDA PPUBuffer, Y
  STA PPUDATA
  DEX
  BNE @Loop

  INY
  LDA PPUBuffer, Y
  BNE StartDrawing

DrawingDone:
  DEC VRAM_Update

SetScrollNMI:
  LDA PPUMASK_Mirror
  STA PPUMASK
  LDA PPUSTATUS
  LDA #$00
  STA PPUSCROLL
  LDA #$00
  STA PPUSCROLL

;  JSR AudioDriver

  INC NMI_flag
Exit_NMI:
	PLA
	TAY
	PLA
	TAX
	PLA
	RTI

; Only used to draw the hud. Will skip this if we need any scrolling and do it next frame
DrawHudNMI:
  LDX PPUSTATUS
  LDY #$24
  STY PPUADDR
  LDA #$64
  STA PPUADDR
  LDA HudBufferTimeTens
  STA PPUDATA
  LDA HudBufferTimeOnes
  STA PPUDATA


  LDX PPUSTATUS
  STY PPUADDR
  LDA #$6D
  STA PPUADDR
  LDX #$05
@Loop:
  LDA HudBufferScore, X
  STA PPUDATA
  DEX
  BPL @Loop

UpdateArrowPower:
  LDX PPUSTATUS
  STY PPUADDR
  LDA #$79
  STA PPUADDR
  LDX #$05
@Loop:
  LDA HudArrowPower, X
  STA PPUDATA
  DEX
  BPL @Loop

  INC VRAM_Update
  JMP SetScrollNMI
