
TitleScreen:
  JSR InitTitleScreen
  JSR EnableNMI
  JSR EnablePPU

b:
  JMP b

.include "init.s"
.include "gfx.s"
