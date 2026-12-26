<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; mcc-ping-clang.csd: A Ball Among Five Blocks
; Iain McCurdy. From The Csound Catalog: Iain McCurdy Collection. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          seed      0

giPanelWidth =         610
giPanelHeight =         500
giFloorDepth =         35
gisine    ftgen     0, 0, 131072, 10, 1
gal, gar  init      0
gkactive0, gkactive1, gkactive2, gkactive3, gkactive4, gkactive5, gkactive6, gkactive7 init      0 ; used for polyphony control. Add further variables if additional blocks are needed. NB each block has its own polyphony control mechanism.
giGravAccel =         2*ksmps                             ; Acceleration due to gravity
giStopThreshold =         1.2                             ; Speed threshold below which the current ball will be removed and a new ball will be thrown. Values from 1 to 5 are appropriate. Higher values for ball to be thrown quicker.
giWallFloorAmp =         0.2                              ; Amplitude of bounce sound effects off the walls and floor
          instr     1999                                  ; the end
          event_i   "e", 0, 30
          endin

          instr     1                                     ; Track mouse position and clicks and move objects as appropriate
kMOUSE_X  chnget    "MOUSE_X"
kMOUSE_Y  chnget    "MOUSE_Y"
kMOUSE_DOWN_LEFT chnget    "MOUSE_DOWN_LEFT"
kMOUSE_DOWN_MIDDLE chnget    "MOUSE_DOWN_MIDDLE"
kMOUSE_DOWN_RIGHT chnget    "MOUSE_DOWN_RIGHT"
kprevX    init      i(kMOUSE_X)                           ; Mouse position from previous k-pass
kprevY    init      i(kMOUSE_Y)

gkNBlocks init      5                                     ; number of blocks counter
kNBlocksDn init      0                                    ; N blocks down
kNBlocksUp init      0                                    ; N blocks up
          if trigger(kNBlocksDn,0.5,0)==1 then            ; if 'down' button is triggered...
gkNBlocks limit     gkNBlocks-1, 0, 7                     ; increment counter up one step (within limits)
Smess     sprintfk  "text(%d)", gkNBlocks                 ; create message to change value indicator (a text label)
          chnset    Smess, "NBlocksID"                    ; send message to widget
          elseif trigger(kNBlocksUp,0.5,0)==1 then        ; do the same for the 'up' counter button
gkNBlocks limit     gkNBlocks+1, 0, 7
Smess     sprintfk  "text(%d)", gkNBlocks
          chnset    Smess, "NBlocksID"
          endif

gkdamping init      0.1                                   ; Damping, 0 to 0.999
gkfriction init      0.03                                 ; Friction, 0.001 to 0.999
gkspeed   init      1                                     ; Speed, 0.01 to 20
gksize    init      15                                    ; Size, 2 to 80
gkangle   init      3                                     ; Angle, 0 to 5
gkresonance init      2                                   ; Resonance, 0.1 to 30
; gkNBlocks chnget "NBlocks"
gkfundemental init      0                                 ; Notch
gkNewBall init      0                                     ; New ball

ktrig     metro     kr/(ksmps)
          if ktrig==1 then

kMOUSE_DOWN_LEFT_trig trigger   kMOUSE_DOWN_LEFT, 0.5, 0
kMOUSE_DOWN_RIGHT_trig trigger   kMOUSE_DOWN_RIGHT, 0.5, 0

gkDeltaX  =         kMOUSE_X - kprevX                     ; Change in mouse x position
gkDeltaY  =         kMOUSE_Y - kprevY                     ; Change in mouse y position

kcount    =         1
gkSizeX1  init      random(1, 170)
gkSizeY1  init      random(1, 170)
gkLocX1   init      random(0, giPanelWidth-i(gkSizeX1))
gkLocY1   init      random(150, giPanelHeight-i(gkSizeY1)-giFloorDepth)

kMoveFlag1 init      0

kRelL     trigger   kMOUSE_DOWN_LEFT, 0.5, 1
kRelR     trigger   kMOUSE_DOWN_RIGHT, 0.5, 1
          if kRelL==1||kRelR==1 then
kMoveFlag1 =         0
          endif

          if ((kMOUSE_DOWN_LEFT_trig==1||kMOUSE_DOWN_RIGHT_trig==1) && kMOUSE_X>=(gkLocX1-1) && kMOUSE_X<=(gkLocX1+gkSizeX1+1) && kMOUSE_Y>=(gkLocY1-1) && kMOUSE_Y<=(gkLocY1+gkSizeY1+1)) || kMoveFlag1==1 then
kMoveFlag1 =         1

          if changed(gkDeltaX,gkDeltaY)==1 then
          if kMOUSE_DOWN_LEFT==1 then
gkLocX1   limit     gkLocX1 + gkDeltaX, 0, giPanelWidth - gkSizeX1
gkLocY1   limit     gkLocY1 + gkDeltaY, 0, giPanelHeight - gkSizeY1 - giFloorDepth
          elseif kMOUSE_DOWN_RIGHT==1 then
gkSizeX1  limit     gkSizeX1 + gkDeltaX, 2, giPanelWidth-gkLocX1
gkSizeY1  limit     gkSizeY1 + gkDeltaY, 2, giPanelHeight-gkLocY1-giFloorDepth
          endif
kSizeX1   =         (kcount>gkNBlocks?0 : gkSizeX1)
kSizeY1   =         (kcount>gkNBlocks?0 : gkSizeY1)
Smess     sprintfk  "bounds(%d, %d, %d, %d)", gkLocX1, gkLocY1, kSizeX1, kSizeY1
          chnset    Smess, "block1"
          endif

          endif

          if changed(gkNBlocks)==1 then
kSizeX1   =         (kcount>gkNBlocks?0 : gkSizeX1)
kSizeY1   =         (kcount>gkNBlocks?0 : gkSizeY1)
Smess     sprintfk  "bounds(%d, %d, %d, %d)", gkLocX1, gkLocY1, kSizeX1, kSizeY1
          chnset    Smess, "block1"
          endif
kcount    =         2
gkSizeX2  init      random(1, 170)
gkSizeY2  init      random(1, 170)
gkLocX2   init      random(0, giPanelWidth-i(gkSizeX2))
gkLocY2   init      random(150, giPanelHeight-i(gkSizeY2)-giFloorDepth)

kMoveFlag2 init      0

kRelL     trigger   kMOUSE_DOWN_LEFT, 0.5, 1
kRelR     trigger   kMOUSE_DOWN_RIGHT, 0.5, 1
          if kRelL==1||kRelR==1 then
kMoveFlag2 =         0
          endif

          if ((kMOUSE_DOWN_LEFT_trig==1||kMOUSE_DOWN_RIGHT_trig==1) && kMOUSE_X>=(gkLocX2-1) && kMOUSE_X<=(gkLocX2+gkSizeX2+1) && kMOUSE_Y>=(gkLocY2-1) && kMOUSE_Y<=(gkLocY2+gkSizeY2+1)) || kMoveFlag2==1 then
kMoveFlag2 =         1

          if changed(gkDeltaX,gkDeltaY)==1 then
          if kMOUSE_DOWN_LEFT==1 then
gkLocX2   limit     gkLocX2 + gkDeltaX, 0, giPanelWidth - gkSizeX2
gkLocY2   limit     gkLocY2 + gkDeltaY, 0, giPanelHeight - gkSizeY2 - giFloorDepth
          elseif kMOUSE_DOWN_RIGHT==1 then
gkSizeX2  limit     gkSizeX2 + gkDeltaX, 2, giPanelWidth-gkLocX2
gkSizeY2  limit     gkSizeY2 + gkDeltaY, 2, giPanelHeight-gkLocY2-giFloorDepth
          endif
kSizeX2   =         (kcount>gkNBlocks?0 : gkSizeX2)
kSizeY2   =         (kcount>gkNBlocks?0 : gkSizeY2)
Smess     sprintfk  "bounds(%d, %d, %d, %d)", gkLocX2, gkLocY2, kSizeX2, kSizeY2
          chnset    Smess, "block2"
          endif

          endif

          if changed(gkNBlocks)==1 then
kSizeX2   =         (kcount>gkNBlocks?0 : gkSizeX2)
kSizeY2   =         (kcount>gkNBlocks?0 : gkSizeY2)
Smess     sprintfk  "bounds(%d, %d, %d, %d)", gkLocX2, gkLocY2, kSizeX2, kSizeY2
          chnset    Smess, "block2"
          endif
kcount    =         3
gkSizeX3  init      random(1, 170)
gkSizeY3  init      random(1, 170)
gkLocX3   init      random(0, giPanelWidth-i(gkSizeX3))
gkLocY3   init      random(150, giPanelHeight-i(gkSizeY3)-giFloorDepth)

kMoveFlag3 init      0

kRelL     trigger   kMOUSE_DOWN_LEFT, 0.5, 1
kRelR     trigger   kMOUSE_DOWN_RIGHT, 0.5, 1
          if kRelL==1||kRelR==1 then
kMoveFlag3 =         0
          endif

          if ((kMOUSE_DOWN_LEFT_trig==1||kMOUSE_DOWN_RIGHT_trig==1) && kMOUSE_X>=(gkLocX3-1) && kMOUSE_X<=(gkLocX3+gkSizeX3+1) && kMOUSE_Y>=(gkLocY3-1) && kMOUSE_Y<=(gkLocY3+gkSizeY3+1)) || kMoveFlag3==1 then
kMoveFlag3 =         1

          if changed(gkDeltaX,gkDeltaY)==1 then
          if kMOUSE_DOWN_LEFT==1 then
gkLocX3   limit     gkLocX3 + gkDeltaX, 0, giPanelWidth - gkSizeX3
gkLocY3   limit     gkLocY3 + gkDeltaY, 0, giPanelHeight - gkSizeY3 - giFloorDepth
          elseif kMOUSE_DOWN_RIGHT==1 then
gkSizeX3  limit     gkSizeX3 + gkDeltaX, 2, giPanelWidth-gkLocX3
gkSizeY3  limit     gkSizeY3 + gkDeltaY, 2, giPanelHeight-gkLocY3-giFloorDepth
          endif
kSizeX3   =         (kcount>gkNBlocks?0 : gkSizeX3)
kSizeY3   =         (kcount>gkNBlocks?0 : gkSizeY3)
Smess     sprintfk  "bounds(%d, %d, %d, %d)", gkLocX3, gkLocY3, kSizeX3, kSizeY3
          chnset    Smess, "block3"
          endif

          endif

          if changed(gkNBlocks)==1 then
kSizeX3   =         (kcount>gkNBlocks?0 : gkSizeX3)
kSizeY3   =         (kcount>gkNBlocks?0 : gkSizeY3)
Smess     sprintfk  "bounds(%d, %d, %d, %d)", gkLocX3, gkLocY3, kSizeX3, kSizeY3
          chnset    Smess, "block3"
          endif
kcount    =         4
gkSizeX4  init      random(1, 170)
gkSizeY4  init      random(1, 170)
gkLocX4   init      random(0, giPanelWidth-i(gkSizeX4))
gkLocY4   init      random(150, giPanelHeight-i(gkSizeY4)-giFloorDepth)

kMoveFlag4 init      0

kRelL     trigger   kMOUSE_DOWN_LEFT, 0.5, 1
kRelR     trigger   kMOUSE_DOWN_RIGHT, 0.5, 1
          if kRelL==1||kRelR==1 then
kMoveFlag4 =         0
          endif

          if ((kMOUSE_DOWN_LEFT_trig==1||kMOUSE_DOWN_RIGHT_trig==1) && kMOUSE_X>=(gkLocX4-1) && kMOUSE_X<=(gkLocX4+gkSizeX4+1) && kMOUSE_Y>=(gkLocY4-1) && kMOUSE_Y<=(gkLocY4+gkSizeY4+1)) || kMoveFlag4==1 then
kMoveFlag4 =         1

          if changed(gkDeltaX,gkDeltaY)==1 then
          if kMOUSE_DOWN_LEFT==1 then
gkLocX4   limit     gkLocX4 + gkDeltaX, 0, giPanelWidth - gkSizeX4
gkLocY4   limit     gkLocY4 + gkDeltaY, 0, giPanelHeight - gkSizeY4 - giFloorDepth
          elseif kMOUSE_DOWN_RIGHT==1 then
gkSizeX4  limit     gkSizeX4 + gkDeltaX, 2, giPanelWidth-gkLocX4
gkSizeY4  limit     gkSizeY4 + gkDeltaY, 2, giPanelHeight-gkLocY4-giFloorDepth
          endif
kSizeX4   =         (kcount>gkNBlocks?0 : gkSizeX4)
kSizeY4   =         (kcount>gkNBlocks?0 : gkSizeY4)
Smess     sprintfk  "bounds(%d, %d, %d, %d)", gkLocX4, gkLocY4, kSizeX4, kSizeY4
          chnset    Smess, "block4"
          endif

          endif

          if changed(gkNBlocks)==1 then
kSizeX4   =         (kcount>gkNBlocks?0 : gkSizeX4)
kSizeY4   =         (kcount>gkNBlocks?0 : gkSizeY4)
Smess     sprintfk  "bounds(%d, %d, %d, %d)", gkLocX4, gkLocY4, kSizeX4, kSizeY4
          chnset    Smess, "block4"
          endif
kcount    =         5
gkSizeX5  init      random(1, 170)
gkSizeY5  init      random(1, 170)
gkLocX5   init      random(0, giPanelWidth-i(gkSizeX5))
gkLocY5   init      random(150, giPanelHeight-i(gkSizeY5)-giFloorDepth)

kMoveFlag5 init      0

kRelL     trigger   kMOUSE_DOWN_LEFT, 0.5, 1
kRelR     trigger   kMOUSE_DOWN_RIGHT, 0.5, 1
          if kRelL==1||kRelR==1 then
kMoveFlag5 =         0
          endif

          if ((kMOUSE_DOWN_LEFT_trig==1||kMOUSE_DOWN_RIGHT_trig==1) && kMOUSE_X>=(gkLocX5-1) && kMOUSE_X<=(gkLocX5+gkSizeX5+1) && kMOUSE_Y>=(gkLocY5-1) && kMOUSE_Y<=(gkLocY5+gkSizeY5+1)) || kMoveFlag5==1 then
kMoveFlag5 =         1

          if changed(gkDeltaX,gkDeltaY)==1 then
          if kMOUSE_DOWN_LEFT==1 then
gkLocX5   limit     gkLocX5 + gkDeltaX, 0, giPanelWidth - gkSizeX5
gkLocY5   limit     gkLocY5 + gkDeltaY, 0, giPanelHeight - gkSizeY5 - giFloorDepth
          elseif kMOUSE_DOWN_RIGHT==1 then
gkSizeX5  limit     gkSizeX5 + gkDeltaX, 2, giPanelWidth-gkLocX5
gkSizeY5  limit     gkSizeY5 + gkDeltaY, 2, giPanelHeight-gkLocY5-giFloorDepth
          endif
kSizeX5   =         (kcount>gkNBlocks?0 : gkSizeX5)
kSizeY5   =         (kcount>gkNBlocks?0 : gkSizeY5)
Smess     sprintfk  "bounds(%d, %d, %d, %d)", gkLocX5, gkLocY5, kSizeX5, kSizeY5
          chnset    Smess, "block5"
          endif

          endif

          if changed(gkNBlocks)==1 then
kSizeX5   =         (kcount>gkNBlocks?0 : gkSizeX5)
kSizeY5   =         (kcount>gkNBlocks?0 : gkSizeY5)
Smess     sprintfk  "bounds(%d, %d, %d, %d)", gkLocX5, gkLocY5, kSizeX5, kSizeY5
          chnset    Smess, "block5"
          endif
kcount    =         6
gkSizeX6  init      random(1, 170)
gkSizeY6  init      random(1, 170)
gkLocX6   init      random(0, giPanelWidth-i(gkSizeX6))
gkLocY6   init      random(150, giPanelHeight-i(gkSizeY6)-giFloorDepth)

kMoveFlag6 init      0

kRelL     trigger   kMOUSE_DOWN_LEFT, 0.5, 1
kRelR     trigger   kMOUSE_DOWN_RIGHT, 0.5, 1
          if kRelL==1||kRelR==1 then
kMoveFlag6 =         0
          endif

          if ((kMOUSE_DOWN_LEFT_trig==1||kMOUSE_DOWN_RIGHT_trig==1) && kMOUSE_X>=(gkLocX6-1) && kMOUSE_X<=(gkLocX6+gkSizeX6+1) && kMOUSE_Y>=(gkLocY6-1) && kMOUSE_Y<=(gkLocY6+gkSizeY6+1)) || kMoveFlag6==1 then
kMoveFlag6 =         1

          if changed(gkDeltaX,gkDeltaY)==1 then
          if kMOUSE_DOWN_LEFT==1 then
gkLocX6   limit     gkLocX6 + gkDeltaX, 0, giPanelWidth - gkSizeX6
gkLocY6   limit     gkLocY6 + gkDeltaY, 0, giPanelHeight - gkSizeY6 - giFloorDepth
          elseif kMOUSE_DOWN_RIGHT==1 then
gkSizeX6  limit     gkSizeX6 + gkDeltaX, 2, giPanelWidth-gkLocX6
gkSizeY6  limit     gkSizeY6 + gkDeltaY, 2, giPanelHeight-gkLocY6-giFloorDepth
          endif
kSizeX6   =         (kcount>gkNBlocks?0 : gkSizeX6)
kSizeY6   =         (kcount>gkNBlocks?0 : gkSizeY6)
Smess     sprintfk  "bounds(%d, %d, %d, %d)", gkLocX6, gkLocY6, kSizeX6, kSizeY6
          chnset    Smess, "block6"
          endif

          endif

          if changed(gkNBlocks)==1 then
kSizeX6   =         (kcount>gkNBlocks?0 : gkSizeX6)
kSizeY6   =         (kcount>gkNBlocks?0 : gkSizeY6)
Smess     sprintfk  "bounds(%d, %d, %d, %d)", gkLocX6, gkLocY6, kSizeX6, kSizeY6
          chnset    Smess, "block6"
          endif
kcount    =         7
gkSizeX7  init      random(1, 170)
gkSizeY7  init      random(1, 170)
gkLocX7   init      random(0, giPanelWidth-i(gkSizeX7))
gkLocY7   init      random(150, giPanelHeight-i(gkSizeY7)-giFloorDepth)

kMoveFlag7 init      0

kRelL     trigger   kMOUSE_DOWN_LEFT, 0.5, 1
kRelR     trigger   kMOUSE_DOWN_RIGHT, 0.5, 1
          if kRelL==1||kRelR==1 then
kMoveFlag7 =         0
          endif

          if ((kMOUSE_DOWN_LEFT_trig==1||kMOUSE_DOWN_RIGHT_trig==1) && kMOUSE_X>=(gkLocX7-1) && kMOUSE_X<=(gkLocX7+gkSizeX7+1) && kMOUSE_Y>=(gkLocY7-1) && kMOUSE_Y<=(gkLocY7+gkSizeY7+1)) || kMoveFlag7==1 then
kMoveFlag7 =         1

          if changed(gkDeltaX,gkDeltaY)==1 then
          if kMOUSE_DOWN_LEFT==1 then
gkLocX7   limit     gkLocX7 + gkDeltaX, 0, giPanelWidth - gkSizeX7
gkLocY7   limit     gkLocY7 + gkDeltaY, 0, giPanelHeight - gkSizeY7 - giFloorDepth
          elseif kMOUSE_DOWN_RIGHT==1 then
gkSizeX7  limit     gkSizeX7 + gkDeltaX, 2, giPanelWidth-gkLocX7
gkSizeY7  limit     gkSizeY7 + gkDeltaY, 2, giPanelHeight-gkLocY7-giFloorDepth
          endif
kSizeX7   =         (kcount>gkNBlocks?0 : gkSizeX7)
kSizeY7   =         (kcount>gkNBlocks?0 : gkSizeY7)
Smess     sprintfk  "bounds(%d, %d, %d, %d)", gkLocX7, gkLocY7, kSizeX7, kSizeY7
          chnset    Smess, "block7"
          endif

          endif

          if changed(gkNBlocks)==1 then
kSizeX7   =         (kcount>gkNBlocks?0 : gkSizeX7)
kSizeY7   =         (kcount>gkNBlocks?0 : gkSizeY7)
Smess     sprintfk  "bounds(%d, %d, %d, %d)", gkLocX7, gkLocY7, kSizeX7, kSizeY7
          chnset    Smess, "block7"
          endif

SKIP:

kprevX    =         kMOUSE_X                              ; Set 'previous' mouse x and y for next k-pass
kprevY    =         kMOUSE_Y
          endif

          endin

          instr     2
isize     =         i(gksize)                             ; 15 ; Size of ball
icps_floor init      500*(15/isize)                       ; Floor bounce noise frequency (also dependent upon ball size)
icps_wall init      300*(15/isize)                        ; Wall bounce noise frequency (also dependent upon ball size)
iBlipDur  =         0.05*(isize/15)                       ; Duration of wall bounce noise
Sid       =         "ball"                                ; Ball ident
ky        init      -isize                                ; Initial y location of ball
kx        init      random(isize, giPanelWidth-isize)     ; Initial x location of ball
kxIncr    init      random(-i(gkangle)*ksmps, i(gkangle)*ksmps) ; Initial x increment - left/right direction of throw
kyIncr    init      0                                     ; Initial y increment. Zero means ball is dropped

irate     =         ksmps*2                               ; Rate of gui refresh and data checking
ktrig     metro     irate

          if ktrig==1 then
ky        limit     ky + (kyIncr*gkspeed), -isize, giPanelHeight-giFloorDepth-isize ; increment x and y locations
kx        limit     kx + (kxIncr*gkspeed), 0, giPanelWidth - isize

          if( (abs(kyIncr)+abs(kxIncr))<giStopThreshold && ky>=(giPanelHeight-giFloorDepth-isize-1)) || changed(gkNewBall)==1 then ; if ball has come to rest...
          event     "i", 100, 0, 0                        ; launch a new ball
          turnoff
          endif

          if ky>=(giPanelHeight-giFloorDepth-isize) then  ; hitting floor
          event     "i", 20, 0, iBlipDur, kyIncr, icps_floor, kx/giPanelWidth
kyIncr    =         -kyIncr*(1-gkdamping)                 ; flip direction and absorb some energy in the bounce
kxIncr    =         kxIncr*(1-gkfriction)                 ; absorb some horizontal energy in the bounce
          endif

          if kx>=(giPanelWidth-isize) || kx<=0 then       ; flip x direction when hitting a wall
kxIncr    =         -kxIncr*(1-gkdamping)
          event     "i", 20, 0, iBlipDur, kyIncr, icps_wall, kx/giPanelWidth
          endif

kcount    =         1
          if kcount>gkNBlocks kgoto SKIP
          if trigger(ky+isize,gkLocY1,0)==1 && (kx+isize)>=gkLocX1 && kx<=(gkLocX1+gkSizeX1) then
kyIncr    =         (-kyIncr*(1-gkdamping)) - gkDeltaY
kxIncr    =         kxIncr*(1-gkfriction)
          event     "i", 90+1, 0, gkresonance, kx, kxIncr, kyIncr
ky        =         gkLocY1-isize
          elseif trigger(kx,gkLocX1+gkSizeX1,1)==1 && (ky+isize)>=gkLocY1 && ky<=(gkLocY1+gkSizeY1) then
kxIncr    =         (-kxIncr*(1-gkdamping)) - gkDeltaX
          event     "i", 90+1, 0, gkresonance, kx, kxIncr, kyIncr
kx        =         gkLocX1+gkSizeX1
          elseif trigger(kx+isize,gkLocX1,0)==1 && (ky+isize)>=gkLocY1 && ky<=(gkLocY1+gkSizeY1) then
kxIncr    =         (-kxIncr*(1-gkdamping)) - gkDeltaX
          event     "i", 90+1, 0, gkresonance, kx, kxIncr, kyIncr
kx        =         gkLocX1-isize
          elseif trigger(ky,gkLocY1+gkSizeY1,1)==1 && (kx+isize)>=gkLocX1 && kx<=(gkLocX1+gkSizeX1) then
kyIncr    =         (-kyIncr*(1-gkdamping)) - gkDeltaY
          event     "i", 90+1, 0, gkresonance, kx, kxIncr, kyIncr
ky        =         gkLocY1+gkSizeY1
          endif
kcount    =         2
          if kcount>gkNBlocks kgoto SKIP
          if trigger(ky+isize,gkLocY2,0)==1 && (kx+isize)>=gkLocX2 && kx<=(gkLocX2+gkSizeX2) then
kyIncr    =         (-kyIncr*(1-gkdamping)) - gkDeltaY
kxIncr    =         kxIncr*(1-gkfriction)
          event     "i", 90+2, 0, gkresonance, kx, kxIncr, kyIncr
ky        =         gkLocY2-isize
          elseif trigger(kx,gkLocX2+gkSizeX2,1)==1 && (ky+isize)>=gkLocY2 && ky<=(gkLocY2+gkSizeY2) then
kxIncr    =         (-kxIncr*(1-gkdamping)) - gkDeltaX
          event     "i", 90+2, 0, gkresonance, kx, kxIncr, kyIncr
kx        =         gkLocX2+gkSizeX2
          elseif trigger(kx+isize,gkLocX2,0)==1 && (ky+isize)>=gkLocY2 && ky<=(gkLocY2+gkSizeY2) then
kxIncr    =         (-kxIncr*(1-gkdamping)) - gkDeltaX
          event     "i", 90+2, 0, gkresonance, kx, kxIncr, kyIncr
kx        =         gkLocX2-isize
          elseif trigger(ky,gkLocY2+gkSizeY2,1)==1 && (kx+isize)>=gkLocX2 && kx<=(gkLocX2+gkSizeX2) then
kyIncr    =         (-kyIncr*(1-gkdamping)) - gkDeltaY
          event     "i", 90+2, 0, gkresonance, kx, kxIncr, kyIncr
ky        =         gkLocY2+gkSizeY2
          endif
kcount    =         3
          if kcount>gkNBlocks kgoto SKIP
          if trigger(ky+isize,gkLocY3,0)==1 && (kx+isize)>=gkLocX3 && kx<=(gkLocX3+gkSizeX3) then
kyIncr    =         (-kyIncr*(1-gkdamping)) - gkDeltaY
kxIncr    =         kxIncr*(1-gkfriction)
          event     "i", 90+3, 0, gkresonance, kx, kxIncr, kyIncr
ky        =         gkLocY3-isize
          elseif trigger(kx,gkLocX3+gkSizeX3,1)==1 && (ky+isize)>=gkLocY3 && ky<=(gkLocY3+gkSizeY3) then
kxIncr    =         (-kxIncr*(1-gkdamping)) - gkDeltaX
          event     "i", 90+3, 0, gkresonance, kx, kxIncr, kyIncr
kx        =         gkLocX3+gkSizeX3
          elseif trigger(kx+isize,gkLocX3,0)==1 && (ky+isize)>=gkLocY3 && ky<=(gkLocY3+gkSizeY3) then
kxIncr    =         (-kxIncr*(1-gkdamping)) - gkDeltaX
          event     "i", 90+3, 0, gkresonance, kx, kxIncr, kyIncr
kx        =         gkLocX3-isize
          elseif trigger(ky,gkLocY3+gkSizeY3,1)==1 && (kx+isize)>=gkLocX3 && kx<=(gkLocX3+gkSizeX3) then
kyIncr    =         (-kyIncr*(1-gkdamping)) - gkDeltaY
          event     "i", 90+3, 0, gkresonance, kx, kxIncr, kyIncr
ky        =         gkLocY3+gkSizeY3
          endif
kcount    =         4
          if kcount>gkNBlocks kgoto SKIP
          if trigger(ky+isize,gkLocY4,0)==1 && (kx+isize)>=gkLocX4 && kx<=(gkLocX4+gkSizeX4) then
kyIncr    =         (-kyIncr*(1-gkdamping)) - gkDeltaY
kxIncr    =         kxIncr*(1-gkfriction)
          event     "i", 90+4, 0, gkresonance, kx, kxIncr, kyIncr
ky        =         gkLocY4-isize
          elseif trigger(kx,gkLocX4+gkSizeX4,1)==1 && (ky+isize)>=gkLocY4 && ky<=(gkLocY4+gkSizeY4) then
kxIncr    =         (-kxIncr*(1-gkdamping)) - gkDeltaX
          event     "i", 90+4, 0, gkresonance, kx, kxIncr, kyIncr
kx        =         gkLocX4+gkSizeX4
          elseif trigger(kx+isize,gkLocX4,0)==1 && (ky+isize)>=gkLocY4 && ky<=(gkLocY4+gkSizeY4) then
kxIncr    =         (-kxIncr*(1-gkdamping)) - gkDeltaX
          event     "i", 90+4, 0, gkresonance, kx, kxIncr, kyIncr
kx        =         gkLocX4-isize
          elseif trigger(ky,gkLocY4+gkSizeY4,1)==1 && (kx+isize)>=gkLocX4 && kx<=(gkLocX4+gkSizeX4) then
kyIncr    =         (-kyIncr*(1-gkdamping)) - gkDeltaY
          event     "i", 90+4, 0, gkresonance, kx, kxIncr, kyIncr
ky        =         gkLocY4+gkSizeY4
          endif
kcount    =         5
          if kcount>gkNBlocks kgoto SKIP
          if trigger(ky+isize,gkLocY5,0)==1 && (kx+isize)>=gkLocX5 && kx<=(gkLocX5+gkSizeX5) then
kyIncr    =         (-kyIncr*(1-gkdamping)) - gkDeltaY
kxIncr    =         kxIncr*(1-gkfriction)
          event     "i", 90+5, 0, gkresonance, kx, kxIncr, kyIncr
ky        =         gkLocY5-isize
          elseif trigger(kx,gkLocX5+gkSizeX5,1)==1 && (ky+isize)>=gkLocY5 && ky<=(gkLocY5+gkSizeY5) then
kxIncr    =         (-kxIncr*(1-gkdamping)) - gkDeltaX
          event     "i", 90+5, 0, gkresonance, kx, kxIncr, kyIncr
kx        =         gkLocX5+gkSizeX5
          elseif trigger(kx+isize,gkLocX5,0)==1 && (ky+isize)>=gkLocY5 && ky<=(gkLocY5+gkSizeY5) then
kxIncr    =         (-kxIncr*(1-gkdamping)) - gkDeltaX
          event     "i", 90+5, 0, gkresonance, kx, kxIncr, kyIncr
kx        =         gkLocX5-isize
          elseif trigger(ky,gkLocY5+gkSizeY5,1)==1 && (kx+isize)>=gkLocX5 && kx<=(gkLocX5+gkSizeX5) then
kyIncr    =         (-kyIncr*(1-gkdamping)) - gkDeltaY
          event     "i", 90+5, 0, gkresonance, kx, kxIncr, kyIncr
ky        =         gkLocY5+gkSizeY5
          endif
kcount    =         6
          if kcount>gkNBlocks kgoto SKIP
          if trigger(ky+isize,gkLocY6,0)==1 && (kx+isize)>=gkLocX6 && kx<=(gkLocX6+gkSizeX6) then
kyIncr    =         (-kyIncr*(1-gkdamping)) - gkDeltaY
kxIncr    =         kxIncr*(1-gkfriction)
          event     "i", 90+6, 0, gkresonance, kx, kxIncr, kyIncr
ky        =         gkLocY6-isize
          elseif trigger(kx,gkLocX6+gkSizeX6,1)==1 && (ky+isize)>=gkLocY6 && ky<=(gkLocY6+gkSizeY6) then
kxIncr    =         (-kxIncr*(1-gkdamping)) - gkDeltaX
          event     "i", 90+6, 0, gkresonance, kx, kxIncr, kyIncr
kx        =         gkLocX6+gkSizeX6
          elseif trigger(kx+isize,gkLocX6,0)==1 && (ky+isize)>=gkLocY6 && ky<=(gkLocY6+gkSizeY6) then
kxIncr    =         (-kxIncr*(1-gkdamping)) - gkDeltaX
          event     "i", 90+6, 0, gkresonance, kx, kxIncr, kyIncr
kx        =         gkLocX6-isize
          elseif trigger(ky,gkLocY6+gkSizeY6,1)==1 && (kx+isize)>=gkLocX6 && kx<=(gkLocX6+gkSizeX6) then
kyIncr    =         (-kyIncr*(1-gkdamping)) - gkDeltaY
          event     "i", 90+6, 0, gkresonance, kx, kxIncr, kyIncr
ky        =         gkLocY6+gkSizeY6
          endif
kcount    =         7
          if kcount>gkNBlocks kgoto SKIP
          if trigger(ky+isize,gkLocY7,0)==1 && (kx+isize)>=gkLocX7 && kx<=(gkLocX7+gkSizeX7) then
kyIncr    =         (-kyIncr*(1-gkdamping)) - gkDeltaY
kxIncr    =         kxIncr*(1-gkfriction)
          event     "i", 90+7, 0, gkresonance, kx, kxIncr, kyIncr
ky        =         gkLocY7-isize
          elseif trigger(kx,gkLocX7+gkSizeX7,1)==1 && (ky+isize)>=gkLocY7 && ky<=(gkLocY7+gkSizeY7) then
kxIncr    =         (-kxIncr*(1-gkdamping)) - gkDeltaX
          event     "i", 90+7, 0, gkresonance, kx, kxIncr, kyIncr
kx        =         gkLocX7+gkSizeX7
          elseif trigger(kx+isize,gkLocX7,0)==1 && (ky+isize)>=gkLocY7 && ky<=(gkLocY7+gkSizeY7) then
kxIncr    =         (-kxIncr*(1-gkdamping)) - gkDeltaX
          event     "i", 90+7, 0, gkresonance, kx, kxIncr, kyIncr
kx        =         gkLocX7-isize
          elseif trigger(ky,gkLocY7+gkSizeY7,1)==1 && (kx+isize)>=gkLocX7 && kx<=(gkLocX7+gkSizeX7) then
kyIncr    =         (-kyIncr*(1-gkdamping)) - gkDeltaY
          event     "i", 90+7, 0, gkresonance, kx, kxIncr, kyIncr
ky        =         gkLocY7+gkSizeY7
          endif
SKIP:                                                     ; Escape to here if finished checking for block collisions
Smess     sprintfk  "bounds(%d, %d, %d, %d)", kx, ky, isize, isize
          chnset    Smess, Sid

kyIncr    =         kyIncr + (giGravAccel/irate)
          endif

          endin

          instr     20                                    ; wall ricochet sound effect

gkactive0 init      i(gkactive0) + 1                      ; INCREMENT NOTE COUNTER
          if gkactive0>1 then                             ; IF POLYPHONY IS EXCEEDED (THROUGH THE ADDITION OF NEW NOTE)
          turnoff                                         ; REMOVE THIS NOTE
          endif
krel      release                                         ; IF NOTE HELD = 0, IF NOTE RELEASED = 1
ktrig     trigger   krel, 0.5, 0                          ; WHEN RELEASE FLAG CROSSES 0.5 UPWARDS, I.E. NOTE HAS BEEN RELEASED...
          if ktrig==1 then
gkactive0 =         gkactive0 - 1                         ; ...DECREMENT ACTIVE NOTES COUNTER
          endif
aenv      expon     giWallFloorAmp, p3, giWallFloorAmp*0.001
asig      poscil    aenv*((p4/50)^2)*gkspeed, p5
al, ar    pan2      asig, p6
          outs      al*3.1, ar*3.1
gal       +=        al
gar       +=        ar
          endin

; Object ricochet sound effect

          instr     91
p3        =         p3 * ((1-(i(gkSizeY1)/giPanelHeight))^4)

gkactive1 init      i(gkactive1) + 1
          if gkactive1>1 then
          turnoff
          endif
krel      release
ktrig     trigger   krel, 0.5, 0
          if ktrig==1 then
gkactive1 =         gkactive1 - 1
          endif

iamp      =         (abs(p5) + abs(p6)) * 0.006
aenv      expsegr   iamp, p3, iamp*0.001, 0.05, iamp*0.001
kndx      expsegr   (abs(p5)+abs(p6))*0.01, p3, 0.0001, 0.05, 0.0001
kporttime linseg    0, 0.001, 0.05
kcps      =         cpsoct(((1-(gkSizeX1/giPanelWidth))*8)+4)
kcps      portk     kcps, kporttime
kmod      =         1 + ((gkSizeY1-1)/300)
kmod      portk     kmod, kporttime
acar      expseg    0.993, 0.04, 1, 5, 1

kampscale =         (gkspeed-0.01)/(20-0.01)
kampscale scale     kampscale, 3, 0.1
asig      foscil    aenv*kampscale, kcps, acar, kmod, kndx, gisine, 0

abr       butbr     asig*3, kcps, kcps*0.1
asig      ntrpol    asig, abr, gkfundemental

al, ar    pan2      asig, p4
gal       +=        al
gar       +=        ar
          outs      al*3.1, ar*3.1
          endin

          instr     92
p3        =         p3 * ((1-(i(gkSizeY2)/giPanelHeight))^4)

gkactive2 init      i(gkactive2) + 1
          if gkactive2>1 then
          turnoff
          endif
krel      release
ktrig     trigger   krel, 0.5, 0
          if ktrig==1 then
gkactive2 =         gkactive2 - 1
          endif

iamp      =         (abs(p5) + abs(p6)) * 0.006
aenv      expsegr   iamp, p3, iamp*0.001, 0.05, iamp*0.001
kndx      expsegr   (abs(p5)+abs(p6))*0.01, p3, 0.0001, 0.05, 0.0001
kporttime linseg    0, 0.001, 0.05
kcps      =         cpsoct(((1-(gkSizeX2/giPanelWidth))*8)+4)
kcps      portk     kcps, kporttime
kmod      =         1 + ((gkSizeY2-1)/300)
kmod      portk     kmod, kporttime
acar      expseg    0.993, 0.04, 1, 5, 1

kampscale =         (gkspeed-0.01)/(20-0.01)
kampscale scale     kampscale, 3, 0.1
asig      foscil    aenv*kampscale, kcps, acar, kmod, kndx, gisine, 0

abr       butbr     asig*3, kcps, kcps*0.1
asig      ntrpol    asig, abr, gkfundemental

al, ar    pan2      asig, p4
gal       +=        al
gar       +=        ar
          outs      al*3.1, ar*3.1
          endin

          instr     93
p3        =         p3 * ((1-(i(gkSizeY3)/giPanelHeight))^4)

gkactive3 init      i(gkactive3) + 1
          if gkactive3>1 then
          turnoff
          endif
krel      release
ktrig     trigger   krel, 0.5, 0
          if ktrig==1 then
gkactive3 =         gkactive3 - 1
          endif

iamp      =         (abs(p5) + abs(p6)) * 0.006
aenv      expsegr   iamp, p3, iamp*0.001, 0.05, iamp*0.001
kndx      expsegr   (abs(p5)+abs(p6))*0.01, p3, 0.0001, 0.05, 0.0001
kporttime linseg    0, 0.001, 0.05
kcps      =         cpsoct(((1-(gkSizeX3/giPanelWidth))*8)+4)
kcps      portk     kcps, kporttime
kmod      =         1 + ((gkSizeY3-1)/300)
kmod      portk     kmod, kporttime
acar      expseg    0.993, 0.04, 1, 5, 1

kampscale =         (gkspeed-0.01)/(20-0.01)
kampscale scale     kampscale, 3, 0.1
asig      foscil    aenv*kampscale, kcps, acar, kmod, kndx, gisine, 0

abr       butbr     asig*3, kcps, kcps*0.1
asig      ntrpol    asig, abr, gkfundemental

al, ar    pan2      asig, p4
gal       +=        al
gar       +=        ar
          outs      al*3.1, ar*3.1
          endin

          instr     94
p3        =         p3 * ((1-(i(gkSizeY4)/giPanelHeight))^4)

gkactive4 init      i(gkactive4) + 1
          if gkactive4>1 then
          turnoff
          endif
krel      release
ktrig     trigger   krel, 0.5, 0
          if ktrig==1 then
gkactive4 =         gkactive4 - 1
          endif

iamp      =         (abs(p5) + abs(p6)) * 0.006
aenv      expsegr   iamp, p3, iamp*0.001, 0.05, iamp*0.001
kndx      expsegr   (abs(p5)+abs(p6))*0.01, p3, 0.0001, 0.05, 0.0001
kporttime linseg    0, 0.001, 0.05
kcps      =         cpsoct(((1-(gkSizeX4/giPanelWidth))*8)+4)
kcps      portk     kcps, kporttime
kmod      =         1 + ((gkSizeY4-1)/300)
kmod      portk     kmod, kporttime
acar      expseg    0.993, 0.04, 1, 5, 1

kampscale =         (gkspeed-0.01)/(20-0.01)
kampscale scale     kampscale, 3, 0.1
asig      foscil    aenv*kampscale, kcps, acar, kmod, kndx, gisine, 0

abr       butbr     asig*3, kcps, kcps*0.1
asig      ntrpol    asig, abr, gkfundemental

al, ar    pan2      asig, p4
gal       +=        al
gar       +=        ar
          outs      al*3.1, ar*3.1
          endin

          instr     95
p3        =         p3 * ((1-(i(gkSizeY5)/giPanelHeight))^4)

gkactive5 init      i(gkactive5) + 1
          if gkactive5>1 then
          turnoff
          endif
krel      release
ktrig     trigger   krel, 0.5, 0
          if ktrig==1 then
gkactive5 =         gkactive5 - 1
          endif

iamp      =         (abs(p5) + abs(p6)) * 0.006
aenv      expsegr   iamp, p3, iamp*0.001, 0.05, iamp*0.001
kndx      expsegr   (abs(p5)+abs(p6))*0.01, p3, 0.0001, 0.05, 0.0001
kporttime linseg    0, 0.001, 0.05
kcps      =         cpsoct(((1-(gkSizeX5/giPanelWidth))*8)+4)
kcps      portk     kcps, kporttime
kmod      =         1 + ((gkSizeY5-1)/300)
kmod      portk     kmod, kporttime
acar      expseg    0.993, 0.04, 1, 5, 1

kampscale =         (gkspeed-0.01)/(20-0.01)
kampscale scale     kampscale, 3, 0.1
asig      foscil    aenv*kampscale, kcps, acar, kmod, kndx, gisine, 0

abr       butbr     asig*3, kcps, kcps*0.1
asig      ntrpol    asig, abr, gkfundemental

al, ar    pan2      asig, p4
gal       +=        al
gar       +=        ar
          outs      al*3.1, ar*3.1
          endin

          instr     96
p3        =         p3 * ((1-(i(gkSizeY6)/giPanelHeight))^4)

gkactive6 init      i(gkactive6) + 1
          if gkactive6>1 then
          turnoff
          endif
krel      release
ktrig     trigger   krel, 0.5, 0
          if ktrig==1 then
gkactive6 =         gkactive6 - 1
          endif

iamp      =         (abs(p5) + abs(p6)) * 0.006
aenv      expsegr   iamp, p3, iamp*0.001, 0.05, iamp*0.001
kndx      expsegr   (abs(p5)+abs(p6))*0.01, p3, 0.0001, 0.05, 0.0001
kporttime linseg    0, 0.001, 0.05
kcps      =         cpsoct(((1-(gkSizeX6/giPanelWidth))*8)+4)
kcps      portk     kcps, kporttime
kmod      =         1 + ((gkSizeY6-1)/300)
kmod      portk     kmod, kporttime
acar      expseg    0.993, 0.04, 1, 5, 1

kampscale =         (gkspeed-0.01)/(20-0.01)
kampscale scale     kampscale, 3, 0.1
asig      foscil    aenv*kampscale, kcps, acar, kmod, kndx, gisine, 0

abr       butbr     asig*3, kcps, kcps*0.1
asig      ntrpol    asig, abr, gkfundemental

al, ar    pan2      asig, p4
gal       +=        al
gar       +=        ar
          outs      al*3.1, ar*3.1
          endin

          instr     97
p3        =         p3 * ((1-(i(gkSizeY7)/giPanelHeight))^4)

gkactive7 init      i(gkactive7) + 1
          if gkactive7>1 then
          turnoff
          endif
krel      release
ktrig     trigger   krel, 0.5, 0
          if ktrig==1 then
gkactive7 =         gkactive7 - 1
          endif

iamp      =         (abs(p5) + abs(p6)) * 0.006
aenv      expsegr   iamp, p3, iamp*0.001, 0.05, iamp*0.001
kndx      expsegr   (abs(p5)+abs(p6))*0.01, p3, 0.0001, 0.05, 0.0001
kporttime linseg    0, 0.001, 0.05
kcps      =         cpsoct(((1-(gkSizeX7/giPanelWidth))*8)+4)
kcps      portk     kcps, kporttime
kmod      =         1 + ((gkSizeY7-1)/300)
kmod      portk     kmod, kporttime
acar      expseg    0.993, 0.04, 1, 5, 1

kampscale =         (gkspeed-0.01)/(20-0.01)
kampscale scale     kampscale, 3, 0.1
asig      foscil    aenv*kampscale, kcps, acar, kmod, kndx, gisine, 0

abr       butbr     asig*3, kcps, kcps*0.1
asig      ntrpol    asig, abr, gkfundemental

al, ar    pan2      asig, p4
gal       +=        al
gar       +=        ar
          outs      al*3.1, ar*3.1
          endin

          instr     100                                   ; Launch a new ball
          event_i   "i", 2, 0, 300
          endin

          instr     999
iChoRte   =         1.2
iChoDep   =         0.01
kporttime linseg    0, 0.001, 1
kporttime =         kporttime/iChoRte
kdlt1     randomi   ksmps/sr, iChoDep, iChoRte, 1
kdlt1     portk     kdlt1, kporttime
adlt1     interp    kdlt1
acho1     vdelay    gal, adlt1*1000, 1*1000

kdlt2     randomi   ksmps/sr, iChoDep, iChoRte, 1
kdlt2     portk     kdlt2, kporttime
adlt2     interp    kdlt2
acho2     vdelay    gal, adlt2*1000, 1*1000

          outs      acho1*3.1, acho2*3.1
gal       +=        acho1
gar       +=        acho2
          endin

          instr     1000                                  ; Reverb
al, ar    reverbsc  gal, gar, 0.7, 5000
          outs      (al*0.3)*3.1, (ar*0.3)*3.1
          clear     gal, gar
          endin

          instr     1001                                  ; Print and then hide instructions
kMOUSE_DOWN_LEFT chnget    "MOUSE_DOWN_LEFT"              ; sense left click
kEscapeTrig trigger   kMOUSE_DOWN_LEFT, 0.5, 0            ; trigger of left click is pressed
krel      release                                         ; release flag - normally 0, 1 at note release
kalpha    transeg   0, 0.5, 4, 255, p3-1, 0, 255, 0.5, -4, -1 ; colour alpha channel: fades in, holds, fades out

          if metro(ksmps)==1||krel==1 then                ; peg updates or interrupt if mouse has been clicked
Smess1    sprintfk  "bounds(%d, %d, 400, 17), fontcolour(255, 255, 255, %d)", (giPanelWidth*0.5) - 200, (giPanelHeight*0.5) - 50, kalpha*(1-krel)
Smess2    sprintfk  "bounds(%d, %d, 400, 17), fontcolour(255, 255, 255, %d)", (giPanelWidth*0.5) - 200, (giPanelHeight*0.5) - 25, kalpha*(1-krel)
          chnset    Smess1, "instructions1"
          chnset    Smess2, "instructions2"
          endif

ktime     times                                           ; note elapsed time in seconds
          if trigger(ktime,p3-0.2,0)==1||kEscapeTrig==1 then ; if time is up mouse has been clicked...
          event     "i", 1, 0, 3600*24*7                  ; track mouse, move and resize blocks, and read in widgets
          event     "i", 2, 0.1, 3600                     ; first throw
          turnoff
          endif

          endin
</CsInstruments>
<CsScore>
i 1999 0 30  ; stops after 30 seconds
i 1001 0 4  ; Instructions fade up then down (currently not working)
i 999  0 40  ; chorus
i 1000 0 40  ; reverb
</CsScore>
</CsoundSynthesizer>
