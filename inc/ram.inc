.segment "ZEROPAGE"
VRAM_Update:        .res 1   ; Check if we need to update vram
Controller_Press:   .res 1   ;
Controller_Press_2: .res 1
Controller_Held:    .res 1   ; 
temp_lo:            .res 1   ; temporary variable
temp_hi:            .res 1   ; temporary variable
scroll_y:           .res 1
nametable_y:        .res 1

.segment "STACK"
Stack:              .res 256 ; Stack

.segment "OAM"
OAM_DMA:            .res 256 ; sprite OAM data to be uploaded by DMA

.segment "BSS"
PPUBuffer:          .res 128 ; Could be smaller?
HudBufferTimeTens:  .res 1
HudBufferTimeOnes:  .res 1
HudBufferScore:     .res 6   ;  6 digits that change
HudArrowPower:      .res 6

BufferTimeOnes:     .res 1
NMI_flag:           .res 1   ; Did NMI happen?
Dead:               .res 1   ; Did NMI happen?
SecondTimer:        .res 1   ;
UpdateHud:          .res 1
PPUMASK_Mirror:     .res 1   ; Backup for PPUMASK
PPUCTRL_Mirror:     .res 1   ; Backup for PPUCTRL
PPUSCROLL_YMirror:  .res 1
PPUSCROLL_XMirror:  .res 1
PowerAmount:        .res 1 ;
