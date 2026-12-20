NMI:
  PHA
	TXA
	PHA
	TYA
	PHA

; OAMDMA
  LDA #$00
  STA OAMADDR

; https://www.nesdev.org/wiki/Controller_reading_code#DPCM_Safety_using_OAM_DMA
  lda #$02
  sta OAMDMA                    ; ------ OAM DMA ------
  ldx #1                        ; get put          <- strobe code must take an odd number of cycles total
  stx Controller_Press + 0      ; get put get      <- buttons must be in the zeropage
  stx CONTROLLER_ONE            ; put get put get
  dex                           ; put get
  stx CONTROLLER_ONE            ; put get put get
@loop:
  lda CONTROLLER_TWO            ; put get put GET  <- loop code must take an even number of cycles total
  and #3                        ; put get
  cmp #1                        ; put get
  rol Controller_Press + 1, x   ; put get put get put get (X = 0; waste 1 cycle for alignment)
  lda CONTROLLER_ONE            ; put get put GET
  and #3                        ; put get
  cmp #1                        ; put get
  rol Controller_Press + 0      ; put get put get put
  bcc @loop                     ; get put [get]    <- this branch must not be allowed to cross a page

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
  LDA PPUCTRL_Mirror
  STA PPUCTRL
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
  STY PPUADDR
  LDA #$78
  STA PPUADDR
  LDX #$05
@Loop:
  LDA HudArrowPower, X
  STA PPUDATA
  DEX
  BPL @Loop

  INC VRAM_Update
  JMP SetScrollNMI
