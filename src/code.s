.include "title-screen.s"
.include "/hud/time.s"
.include "/hud/score.s"
.include "/hud/power.s"

NextLevel:

Respawn:

MainLoop:

  LDA Dead
  BNE Respawn

  JSR WaitNMI
  JMP MainLoop

.include "helper.s"
