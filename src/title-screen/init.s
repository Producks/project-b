InitTitleScreen:
  JSR BlankScreen
  JSR HideAllSprites

  LDA #<TitleScreenGFX
  STA temp_lo
  LDA #>TitleScreenGFX
  STA temp_hi
  JSR DrawGraphicsPointer
  JSR EnableNMI
  JMP EnablePPU
