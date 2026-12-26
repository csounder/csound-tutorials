<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// mcc-ping-clang-modern.csd: A Ball Among Five Blocks
// Iain McCurdy. From The Csound Catalog: Iain McCurdy Collection. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

seed 0

gPanelWidth@global:i = 610
gPanelHeight@global:i = 500
gFloorDepth@global:i = 35
gsine@global:i = ftgen(0, 0, 131072, 10, 1)
gal@global:a, gar@global:a init 0
gactive0@global:k, gactive1@global:k, gactive2@global:k, gactive3@global:k, gactive4@global:k, gactive5@global:k, gactive6@global:k, gactive7@global:k init 0 // used for polyphony control. Add further variables if additional blocks are needed. NB each block has its own polyphony control mechanism.
gGravAccel@global:i = 2 * ksmps                  // Acceleration due to gravity
gStopThreshold@global:i = 1.2                    // Speed threshold below which the current ball will be removed and a new ball will be thrown. Values from 1 to 5 are appropriate. Higher values for ball to be thrown quicker.
gWallFloorAmp@global:i = 0.2                     // Amplitude of bounce sound effects off the walls and floor
instr 1999                                       // the end
  event_i "e", 0, 30
endin

instr 1                                          // Track mouse position and clicks and move objects as appropriate
  MOUSE_X:k = chnget:k("MOUSE_X")
  MOUSE_Y:k = chnget:k("MOUSE_Y")
  MOUSE_DOWN_LEFT:k = chnget:k("MOUSE_DOWN_LEFT")
  MOUSE_DOWN_MIDDLE:k = chnget:k("MOUSE_DOWN_MIDDLE")
  MOUSE_DOWN_RIGHT:k = chnget:k("MOUSE_DOWN_RIGHT")
  prevX:k init i(MOUSE_X)                        // Mouse position from previous k-pass
  prevY:k init i(MOUSE_Y)

  gNBlocks@global:k init 5                       // number of blocks counter
  NBlocksDn:k init 0                             // N blocks down
  NBlocksUp:k init 0                             // N blocks up
  if trigger(NBlocksDn, 0.5, 0) == 1 then        // if 'down' button is triggered...
  gNBlocks = limit:k(gNBlocks - 1, 0, 7)         // increment counter up one step (within limits)
  Smess:S = sprintfk("text(%d)", gNBlocks)       // create message to change value indicator (a text label)
  chnset Smess, "NBlocksID"                      // send message to widget
  elseif trigger(NBlocksUp, 0.5, 0) == 1 then    // do the same for the 'up' counter button
  gNBlocks = limit:k(gNBlocks + 1, 0, 7)
  Smess = sprintfk("text(%d)", gNBlocks)
  chnset Smess, "NBlocksID"
  endif

  gdamping@global:k init 0.1                     // Damping, 0 to 0.999
  gfriction@global:k init 0.03                   // Friction, 0.001 to 0.999
  gspeed@global:k init 1                         // Speed, 0.01 to 20
  gsize@global:k init 15                         // Size, 2 to 80
  gangle@global:k init 3                         // Angle, 0 to 5
  gresonance@global:k init 2                     // Resonance, 0.1 to 30
  // gkNBlocks chnget "NBlocks"
  gfundemental@global:k init 0                   // Notch
  gNewBall@global:k init 0                       // New ball

  trig:k = metro(kr / (ksmps))
  if trig == 1 then

  MOUSE_DOWN_LEFT_trig:k = trigger(MOUSE_DOWN_LEFT, 0.5, 0)
  MOUSE_DOWN_RIGHT_trig:k = trigger(MOUSE_DOWN_RIGHT, 0.5, 0)

  gDeltaX@global:k = MOUSE_X - prevX             // Change in mouse x position
  gDeltaY@global:k = MOUSE_Y - prevY             // Change in mouse y position

  kcount:k = 1
  gSizeX1@global:k init random(1, 170)
  gSizeY1@global:k init random(1, 170)
  gLocX1@global:k init random(0, gPanelWidth - i(gSizeX1))
  gLocY1@global:k init random(150, gPanelHeight - i(gSizeY1) - gFloorDepth)

  MoveFlag1:k init 0

  RelL:k = trigger(MOUSE_DOWN_LEFT, 0.5, 1)
  RelR:k = trigger(MOUSE_DOWN_RIGHT, 0.5, 1)
  if RelL == 1 || RelR == 1 then
  MoveFlag1 = 0
  endif

  if ((MOUSE_DOWN_LEFT_trig == 1 || MOUSE_DOWN_RIGHT_trig == 1) && MOUSE_X >= (gLocX1 - 1) && MOUSE_X <= (gLocX1 + gSizeX1 + 1) && MOUSE_Y >= (gLocY1 - 1) && MOUSE_Y <= (gLocY1 + gSizeY1 + 1)) || MoveFlag1 == 1 then
  MoveFlag1 = 1

  if changed(gDeltaX, gDeltaY) == 1 then
  if MOUSE_DOWN_LEFT == 1 then
  gLocX1 = limit:k(gLocX1 + gDeltaX, 0, gPanelWidth - gSizeX1)
  gLocY1 = limit:k(gLocY1 + gDeltaY, 0, gPanelHeight - gSizeY1 - gFloorDepth)
  elseif MOUSE_DOWN_RIGHT == 1 then
  gSizeX1 = limit:k(gSizeX1 + gDeltaX, 2, gPanelWidth - gLocX1)
  gSizeY1 = limit:k(gSizeY1 + gDeltaY, 2, gPanelHeight - gLocY1 - gFloorDepth)
  endif
  SizeX1:k = (kcount > gNBlocks ? 0 : gSizeX1)
  SizeY1:k = (kcount > gNBlocks ? 0 : gSizeY1)
  Smess = sprintfk("bounds(%d, %d, %d, %d)", gLocX1, gLocY1, SizeX1, SizeY1)
  chnset Smess, "block1"
  endif

  endif

  if changed(gNBlocks) == 1 then
  SizeX1 = (kcount > gNBlocks ? 0 : gSizeX1)
  SizeY1 = (kcount > gNBlocks ? 0 : gSizeY1)
  Smess = sprintfk("bounds(%d, %d, %d, %d)", gLocX1, gLocY1, SizeX1, SizeY1)
  chnset Smess, "block1"
  endif
  kcount = 2
  gSizeX2@global:k init random(1, 170)
  gSizeY2@global:k init random(1, 170)
  gLocX2@global:k init random(0, gPanelWidth - i(gSizeX2))
  gLocY2@global:k init random(150, gPanelHeight - i(gSizeY2) - gFloorDepth)

  MoveFlag2:k init 0

  RelL = trigger(MOUSE_DOWN_LEFT, 0.5, 1)
  RelR = trigger(MOUSE_DOWN_RIGHT, 0.5, 1)
  if RelL == 1 || RelR == 1 then
  MoveFlag2 = 0
  endif

  if ((MOUSE_DOWN_LEFT_trig == 1 || MOUSE_DOWN_RIGHT_trig == 1) && MOUSE_X >= (gLocX2 - 1) && MOUSE_X <= (gLocX2 + gSizeX2 + 1) && MOUSE_Y >= (gLocY2 - 1) && MOUSE_Y <= (gLocY2 + gSizeY2 + 1)) || MoveFlag2 == 1 then
  MoveFlag2 = 1

  if changed(gDeltaX, gDeltaY) == 1 then
  if MOUSE_DOWN_LEFT == 1 then
  gLocX2 = limit:k(gLocX2 + gDeltaX, 0, gPanelWidth - gSizeX2)
  gLocY2 = limit:k(gLocY2 + gDeltaY, 0, gPanelHeight - gSizeY2 - gFloorDepth)
  elseif MOUSE_DOWN_RIGHT == 1 then
  gSizeX2 = limit:k(gSizeX2 + gDeltaX, 2, gPanelWidth - gLocX2)
  gSizeY2 = limit:k(gSizeY2 + gDeltaY, 2, gPanelHeight - gLocY2 - gFloorDepth)
  endif
  SizeX2:k = (kcount > gNBlocks ? 0 : gSizeX2)
  SizeY2:k = (kcount > gNBlocks ? 0 : gSizeY2)
  Smess = sprintfk("bounds(%d, %d, %d, %d)", gLocX2, gLocY2, SizeX2, SizeY2)
  chnset Smess, "block2"
  endif

  endif

  if changed(gNBlocks) == 1 then
  SizeX2 = (kcount > gNBlocks ? 0 : gSizeX2)
  SizeY2 = (kcount > gNBlocks ? 0 : gSizeY2)
  Smess = sprintfk("bounds(%d, %d, %d, %d)", gLocX2, gLocY2, SizeX2, SizeY2)
  chnset Smess, "block2"
  endif
  kcount = 3
  gSizeX3@global:k init random(1, 170)
  gSizeY3@global:k init random(1, 170)
  gLocX3@global:k init random(0, gPanelWidth - i(gSizeX3))
  gLocY3@global:k init random(150, gPanelHeight - i(gSizeY3) - gFloorDepth)

  MoveFlag3:k init 0

  RelL = trigger(MOUSE_DOWN_LEFT, 0.5, 1)
  RelR = trigger(MOUSE_DOWN_RIGHT, 0.5, 1)
  if RelL == 1 || RelR == 1 then
  MoveFlag3 = 0
  endif

  if ((MOUSE_DOWN_LEFT_trig == 1 || MOUSE_DOWN_RIGHT_trig == 1) && MOUSE_X >= (gLocX3 - 1) && MOUSE_X <= (gLocX3 + gSizeX3 + 1) && MOUSE_Y >= (gLocY3 - 1) && MOUSE_Y <= (gLocY3 + gSizeY3 + 1)) || MoveFlag3 == 1 then
  MoveFlag3 = 1

  if changed(gDeltaX, gDeltaY) == 1 then
  if MOUSE_DOWN_LEFT == 1 then
  gLocX3 = limit:k(gLocX3 + gDeltaX, 0, gPanelWidth - gSizeX3)
  gLocY3 = limit:k(gLocY3 + gDeltaY, 0, gPanelHeight - gSizeY3 - gFloorDepth)
  elseif MOUSE_DOWN_RIGHT == 1 then
  gSizeX3 = limit:k(gSizeX3 + gDeltaX, 2, gPanelWidth - gLocX3)
  gSizeY3 = limit:k(gSizeY3 + gDeltaY, 2, gPanelHeight - gLocY3 - gFloorDepth)
  endif
  SizeX3:k = (kcount > gNBlocks ? 0 : gSizeX3)
  SizeY3:k = (kcount > gNBlocks ? 0 : gSizeY3)
  Smess = sprintfk("bounds(%d, %d, %d, %d)", gLocX3, gLocY3, SizeX3, SizeY3)
  chnset Smess, "block3"
  endif

  endif

  if changed(gNBlocks) == 1 then
  SizeX3 = (kcount > gNBlocks ? 0 : gSizeX3)
  SizeY3 = (kcount > gNBlocks ? 0 : gSizeY3)
  Smess = sprintfk("bounds(%d, %d, %d, %d)", gLocX3, gLocY3, SizeX3, SizeY3)
  chnset Smess, "block3"
  endif
  kcount = 4
  gSizeX4@global:k init random(1, 170)
  gSizeY4@global:k init random(1, 170)
  gLocX4@global:k init random(0, gPanelWidth - i(gSizeX4))
  gLocY4@global:k init random(150, gPanelHeight - i(gSizeY4) - gFloorDepth)

  MoveFlag4:k init 0

  RelL = trigger(MOUSE_DOWN_LEFT, 0.5, 1)
  RelR = trigger(MOUSE_DOWN_RIGHT, 0.5, 1)
  if RelL == 1 || RelR == 1 then
  MoveFlag4 = 0
  endif

  if ((MOUSE_DOWN_LEFT_trig == 1 || MOUSE_DOWN_RIGHT_trig == 1) && MOUSE_X >= (gLocX4 - 1) && MOUSE_X <= (gLocX4 + gSizeX4 + 1) && MOUSE_Y >= (gLocY4 - 1) && MOUSE_Y <= (gLocY4 + gSizeY4 + 1)) || MoveFlag4 == 1 then
  MoveFlag4 = 1

  if changed(gDeltaX, gDeltaY) == 1 then
  if MOUSE_DOWN_LEFT == 1 then
  gLocX4 = limit:k(gLocX4 + gDeltaX, 0, gPanelWidth - gSizeX4)
  gLocY4 = limit:k(gLocY4 + gDeltaY, 0, gPanelHeight - gSizeY4 - gFloorDepth)
  elseif MOUSE_DOWN_RIGHT == 1 then
  gSizeX4 = limit:k(gSizeX4 + gDeltaX, 2, gPanelWidth - gLocX4)
  gSizeY4 = limit:k(gSizeY4 + gDeltaY, 2, gPanelHeight - gLocY4 - gFloorDepth)
  endif
  SizeX4:k = (kcount > gNBlocks ? 0 : gSizeX4)
  SizeY4:k = (kcount > gNBlocks ? 0 : gSizeY4)
  Smess = sprintfk("bounds(%d, %d, %d, %d)", gLocX4, gLocY4, SizeX4, SizeY4)
  chnset Smess, "block4"
  endif

  endif

  if changed(gNBlocks) == 1 then
  SizeX4 = (kcount > gNBlocks ? 0 : gSizeX4)
  SizeY4 = (kcount > gNBlocks ? 0 : gSizeY4)
  Smess = sprintfk("bounds(%d, %d, %d, %d)", gLocX4, gLocY4, SizeX4, SizeY4)
  chnset Smess, "block4"
  endif
  kcount = 5
  gSizeX5@global:k init random(1, 170)
  gSizeY5@global:k init random(1, 170)
  gLocX5@global:k init random(0, gPanelWidth - i(gSizeX5))
  gLocY5@global:k init random(150, gPanelHeight - i(gSizeY5) - gFloorDepth)

  MoveFlag5:k init 0

  RelL = trigger(MOUSE_DOWN_LEFT, 0.5, 1)
  RelR = trigger(MOUSE_DOWN_RIGHT, 0.5, 1)
  if RelL == 1 || RelR == 1 then
  MoveFlag5 = 0
  endif

  if ((MOUSE_DOWN_LEFT_trig == 1 || MOUSE_DOWN_RIGHT_trig == 1) && MOUSE_X >= (gLocX5 - 1) && MOUSE_X <= (gLocX5 + gSizeX5 + 1) && MOUSE_Y >= (gLocY5 - 1) && MOUSE_Y <= (gLocY5 + gSizeY5 + 1)) || MoveFlag5 == 1 then
  MoveFlag5 = 1

  if changed(gDeltaX, gDeltaY) == 1 then
  if MOUSE_DOWN_LEFT == 1 then
  gLocX5 = limit:k(gLocX5 + gDeltaX, 0, gPanelWidth - gSizeX5)
  gLocY5 = limit:k(gLocY5 + gDeltaY, 0, gPanelHeight - gSizeY5 - gFloorDepth)
  elseif MOUSE_DOWN_RIGHT == 1 then
  gSizeX5 = limit:k(gSizeX5 + gDeltaX, 2, gPanelWidth - gLocX5)
  gSizeY5 = limit:k(gSizeY5 + gDeltaY, 2, gPanelHeight - gLocY5 - gFloorDepth)
  endif
  SizeX5:k = (kcount > gNBlocks ? 0 : gSizeX5)
  SizeY5:k = (kcount > gNBlocks ? 0 : gSizeY5)
  Smess = sprintfk("bounds(%d, %d, %d, %d)", gLocX5, gLocY5, SizeX5, SizeY5)
  chnset Smess, "block5"
  endif

  endif

  if changed(gNBlocks) == 1 then
  SizeX5 = (kcount > gNBlocks ? 0 : gSizeX5)
  SizeY5 = (kcount > gNBlocks ? 0 : gSizeY5)
  Smess = sprintfk("bounds(%d, %d, %d, %d)", gLocX5, gLocY5, SizeX5, SizeY5)
  chnset Smess, "block5"
  endif
  kcount = 6
  gSizeX6@global:k init random(1, 170)
  gSizeY6@global:k init random(1, 170)
  gLocX6@global:k init random(0, gPanelWidth - i(gSizeX6))
  gLocY6@global:k init random(150, gPanelHeight - i(gSizeY6) - gFloorDepth)

  MoveFlag6:k init 0

  RelL = trigger(MOUSE_DOWN_LEFT, 0.5, 1)
  RelR = trigger(MOUSE_DOWN_RIGHT, 0.5, 1)
  if RelL == 1 || RelR == 1 then
  MoveFlag6 = 0
  endif

  if ((MOUSE_DOWN_LEFT_trig == 1 || MOUSE_DOWN_RIGHT_trig == 1) && MOUSE_X >= (gLocX6 - 1) && MOUSE_X <= (gLocX6 + gSizeX6 + 1) && MOUSE_Y >= (gLocY6 - 1) && MOUSE_Y <= (gLocY6 + gSizeY6 + 1)) || MoveFlag6 == 1 then
  MoveFlag6 = 1

  if changed(gDeltaX, gDeltaY) == 1 then
  if MOUSE_DOWN_LEFT == 1 then
  gLocX6 = limit:k(gLocX6 + gDeltaX, 0, gPanelWidth - gSizeX6)
  gLocY6 = limit:k(gLocY6 + gDeltaY, 0, gPanelHeight - gSizeY6 - gFloorDepth)
  elseif MOUSE_DOWN_RIGHT == 1 then
  gSizeX6 = limit:k(gSizeX6 + gDeltaX, 2, gPanelWidth - gLocX6)
  gSizeY6 = limit:k(gSizeY6 + gDeltaY, 2, gPanelHeight - gLocY6 - gFloorDepth)
  endif
  SizeX6:k = (kcount > gNBlocks ? 0 : gSizeX6)
  SizeY6:k = (kcount > gNBlocks ? 0 : gSizeY6)
  Smess = sprintfk("bounds(%d, %d, %d, %d)", gLocX6, gLocY6, SizeX6, SizeY6)
  chnset Smess, "block6"
  endif

  endif

  if changed(gNBlocks) == 1 then
  SizeX6 = (kcount > gNBlocks ? 0 : gSizeX6)
  SizeY6 = (kcount > gNBlocks ? 0 : gSizeY6)
  Smess = sprintfk("bounds(%d, %d, %d, %d)", gLocX6, gLocY6, SizeX6, SizeY6)
  chnset Smess, "block6"
  endif
  kcount = 7
  gSizeX7@global:k init random(1, 170)
  gSizeY7@global:k init random(1, 170)
  gLocX7@global:k init random(0, gPanelWidth - i(gSizeX7))
  gLocY7@global:k init random(150, gPanelHeight - i(gSizeY7) - gFloorDepth)

  MoveFlag7:k init 0

  RelL = trigger(MOUSE_DOWN_LEFT, 0.5, 1)
  RelR = trigger(MOUSE_DOWN_RIGHT, 0.5, 1)
  if RelL == 1 || RelR == 1 then
  MoveFlag7 = 0
  endif

  if ((MOUSE_DOWN_LEFT_trig == 1 || MOUSE_DOWN_RIGHT_trig == 1) && MOUSE_X >= (gLocX7 - 1) && MOUSE_X <= (gLocX7 + gSizeX7 + 1) && MOUSE_Y >= (gLocY7 - 1) && MOUSE_Y <= (gLocY7 + gSizeY7 + 1)) || MoveFlag7 == 1 then
  MoveFlag7 = 1

  if changed(gDeltaX, gDeltaY) == 1 then
  if MOUSE_DOWN_LEFT == 1 then
  gLocX7 = limit:k(gLocX7 + gDeltaX, 0, gPanelWidth - gSizeX7)
  gLocY7 = limit:k(gLocY7 + gDeltaY, 0, gPanelHeight - gSizeY7 - gFloorDepth)
  elseif MOUSE_DOWN_RIGHT == 1 then
  gSizeX7 = limit:k(gSizeX7 + gDeltaX, 2, gPanelWidth - gLocX7)
  gSizeY7 = limit:k(gSizeY7 + gDeltaY, 2, gPanelHeight - gLocY7 - gFloorDepth)
  endif
  SizeX7:k = (kcount > gNBlocks ? 0 : gSizeX7)
  SizeY7:k = (kcount > gNBlocks ? 0 : gSizeY7)
  Smess = sprintfk("bounds(%d, %d, %d, %d)", gLocX7, gLocY7, SizeX7, SizeY7)
  chnset Smess, "block7"
  endif

  endif

  if changed(gNBlocks) == 1 then
  SizeX7 = (kcount > gNBlocks ? 0 : gSizeX7)
  SizeY7 = (kcount > gNBlocks ? 0 : gSizeY7)
  Smess = sprintfk("bounds(%d, %d, %d, %d)", gLocX7, gLocY7, SizeX7, SizeY7)
  chnset Smess, "block7"
  endif

SKIP:

  prevX = MOUSE_X                                // Set 'previous' mouse x and y for next k-pass
  prevY = MOUSE_Y
  endif

endin

instr 2
  size:i = i(gsize)                              // 15 ; Size of ball
  cps_floor:i = 500 * (15 / size)                // Floor bounce noise frequency (also dependent upon ball size)
  cps_wall:i = 300 * (15 / size)                 // Wall bounce noise frequency (also dependent upon ball size)
  BlipDur:i = 0.05 * (size / 15)                 // Duration of wall bounce noise
  Sid:S = "ball"                                 // Ball ident
  ky:k init -size                                // Initial y location of ball
  kx:k init random(size, gPanelWidth - size)     // Initial x location of ball
  xIncr:k init random(-i(gangle) * ksmps, i(gangle) * ksmps) // Initial x increment - left/right direction of throw
  yIncr:k init 0                                 // Initial y increment. Zero means ball is dropped

  rate:i = ksmps * 2                             // Rate of gui refresh and data checking
  trig:k = metro(rate)

  if trig == 1 then
  ky = limit:k(ky + (yIncr * gspeed), -size, gPanelHeight - gFloorDepth - size) // increment x and y locations
  kx = limit:k(kx + (xIncr * gspeed), 0, gPanelWidth - size)

  if ((abs(yIncr) + abs(xIncr)) < gStopThreshold && ky >= (gPanelHeight - gFloorDepth - size - 1)) || changed(gNewBall) == 1 then // if ball has come to rest...
  event "i", 100, 0, 0                           // launch a new ball
  turnoff
  endif

  if ky >= (gPanelHeight - gFloorDepth - size) then // hitting floor
  event "i", 20, 0, BlipDur, yIncr, cps_floor, kx / gPanelWidth
  yIncr = -yIncr * (1 - gdamping)                // flip direction and absorb some energy in the bounce
  xIncr = xIncr * (1 - gfriction)                // absorb some horizontal energy in the bounce
  endif

  if kx >= (gPanelWidth - size) || kx <= 0 then  // flip x direction when hitting a wall
  xIncr = -xIncr * (1 - gdamping)
  event "i", 20, 0, BlipDur, yIncr, cps_wall, kx / gPanelWidth
  endif

  kcount:k = 1
  if kcount > gNBlocks kgoto SKIP
  if trigger(ky + size, gLocY1, 0) == 1 && (kx + size) >= gLocX1 && kx <= (gLocX1 + gSizeX1) then
  yIncr = (-yIncr * (1 - gdamping)) - gDeltaY
  xIncr = xIncr * (1 - gfriction)
  event "i", 90 + 1, 0, gresonance, kx, xIncr, yIncr
  ky = gLocY1 - size
  elseif trigger(kx, gLocX1 + gSizeX1, 1) == 1 && (ky + size) >= gLocY1 && ky <= (gLocY1 + gSizeY1) then
  xIncr = (-xIncr * (1 - gdamping)) - gDeltaX
  event "i", 90 + 1, 0, gresonance, kx, xIncr, yIncr
  kx = gLocX1 + gSizeX1
  elseif trigger(kx + size, gLocX1, 0) == 1 && (ky + size) >= gLocY1 && ky <= (gLocY1 + gSizeY1) then
  xIncr = (-xIncr * (1 - gdamping)) - gDeltaX
  event "i", 90 + 1, 0, gresonance, kx, xIncr, yIncr
  kx = gLocX1 - size
  elseif trigger(ky, gLocY1 + gSizeY1, 1) == 1 && (kx + size) >= gLocX1 && kx <= (gLocX1 + gSizeX1) then
  yIncr = (-yIncr * (1 - gdamping)) - gDeltaY
  event "i", 90 + 1, 0, gresonance, kx, xIncr, yIncr
  ky = gLocY1 + gSizeY1
  endif
  kcount = 2
  if kcount > gNBlocks kgoto SKIP
  if trigger(ky + size, gLocY2, 0) == 1 && (kx + size) >= gLocX2 && kx <= (gLocX2 + gSizeX2) then
  yIncr = (-yIncr * (1 - gdamping)) - gDeltaY
  xIncr = xIncr * (1 - gfriction)
  event "i", 90 + 2, 0, gresonance, kx, xIncr, yIncr
  ky = gLocY2 - size
  elseif trigger(kx, gLocX2 + gSizeX2, 1) == 1 && (ky + size) >= gLocY2 && ky <= (gLocY2 + gSizeY2) then
  xIncr = (-xIncr * (1 - gdamping)) - gDeltaX
  event "i", 90 + 2, 0, gresonance, kx, xIncr, yIncr
  kx = gLocX2 + gSizeX2
  elseif trigger(kx + size, gLocX2, 0) == 1 && (ky + size) >= gLocY2 && ky <= (gLocY2 + gSizeY2) then
  xIncr = (-xIncr * (1 - gdamping)) - gDeltaX
  event "i", 90 + 2, 0, gresonance, kx, xIncr, yIncr
  kx = gLocX2 - size
  elseif trigger(ky, gLocY2 + gSizeY2, 1) == 1 && (kx + size) >= gLocX2 && kx <= (gLocX2 + gSizeX2) then
  yIncr = (-yIncr * (1 - gdamping)) - gDeltaY
  event "i", 90 + 2, 0, gresonance, kx, xIncr, yIncr
  ky = gLocY2 + gSizeY2
  endif
  kcount = 3
  if kcount > gNBlocks kgoto SKIP
  if trigger(ky + size, gLocY3, 0) == 1 && (kx + size) >= gLocX3 && kx <= (gLocX3 + gSizeX3) then
  yIncr = (-yIncr * (1 - gdamping)) - gDeltaY
  xIncr = xIncr * (1 - gfriction)
  event "i", 90 + 3, 0, gresonance, kx, xIncr, yIncr
  ky = gLocY3 - size
  elseif trigger(kx, gLocX3 + gSizeX3, 1) == 1 && (ky + size) >= gLocY3 && ky <= (gLocY3 + gSizeY3) then
  xIncr = (-xIncr * (1 - gdamping)) - gDeltaX
  event "i", 90 + 3, 0, gresonance, kx, xIncr, yIncr
  kx = gLocX3 + gSizeX3
  elseif trigger(kx + size, gLocX3, 0) == 1 && (ky + size) >= gLocY3 && ky <= (gLocY3 + gSizeY3) then
  xIncr = (-xIncr * (1 - gdamping)) - gDeltaX
  event "i", 90 + 3, 0, gresonance, kx, xIncr, yIncr
  kx = gLocX3 - size
  elseif trigger(ky, gLocY3 + gSizeY3, 1) == 1 && (kx + size) >= gLocX3 && kx <= (gLocX3 + gSizeX3) then
  yIncr = (-yIncr * (1 - gdamping)) - gDeltaY
  event "i", 90 + 3, 0, gresonance, kx, xIncr, yIncr
  ky = gLocY3 + gSizeY3
  endif
  kcount = 4
  if kcount > gNBlocks kgoto SKIP
  if trigger(ky + size, gLocY4, 0) == 1 && (kx + size) >= gLocX4 && kx <= (gLocX4 + gSizeX4) then
  yIncr = (-yIncr * (1 - gdamping)) - gDeltaY
  xIncr = xIncr * (1 - gfriction)
  event "i", 90 + 4, 0, gresonance, kx, xIncr, yIncr
  ky = gLocY4 - size
  elseif trigger(kx, gLocX4 + gSizeX4, 1) == 1 && (ky + size) >= gLocY4 && ky <= (gLocY4 + gSizeY4) then
  xIncr = (-xIncr * (1 - gdamping)) - gDeltaX
  event "i", 90 + 4, 0, gresonance, kx, xIncr, yIncr
  kx = gLocX4 + gSizeX4
  elseif trigger(kx + size, gLocX4, 0) == 1 && (ky + size) >= gLocY4 && ky <= (gLocY4 + gSizeY4) then
  xIncr = (-xIncr * (1 - gdamping)) - gDeltaX
  event "i", 90 + 4, 0, gresonance, kx, xIncr, yIncr
  kx = gLocX4 - size
  elseif trigger(ky, gLocY4 + gSizeY4, 1) == 1 && (kx + size) >= gLocX4 && kx <= (gLocX4 + gSizeX4) then
  yIncr = (-yIncr * (1 - gdamping)) - gDeltaY
  event "i", 90 + 4, 0, gresonance, kx, xIncr, yIncr
  ky = gLocY4 + gSizeY4
  endif
  kcount = 5
  if kcount > gNBlocks kgoto SKIP
  if trigger(ky + size, gLocY5, 0) == 1 && (kx + size) >= gLocX5 && kx <= (gLocX5 + gSizeX5) then
  yIncr = (-yIncr * (1 - gdamping)) - gDeltaY
  xIncr = xIncr * (1 - gfriction)
  event "i", 90 + 5, 0, gresonance, kx, xIncr, yIncr
  ky = gLocY5 - size
  elseif trigger(kx, gLocX5 + gSizeX5, 1) == 1 && (ky + size) >= gLocY5 && ky <= (gLocY5 + gSizeY5) then
  xIncr = (-xIncr * (1 - gdamping)) - gDeltaX
  event "i", 90 + 5, 0, gresonance, kx, xIncr, yIncr
  kx = gLocX5 + gSizeX5
  elseif trigger(kx + size, gLocX5, 0) == 1 && (ky + size) >= gLocY5 && ky <= (gLocY5 + gSizeY5) then
  xIncr = (-xIncr * (1 - gdamping)) - gDeltaX
  event "i", 90 + 5, 0, gresonance, kx, xIncr, yIncr
  kx = gLocX5 - size
  elseif trigger(ky, gLocY5 + gSizeY5, 1) == 1 && (kx + size) >= gLocX5 && kx <= (gLocX5 + gSizeX5) then
  yIncr = (-yIncr * (1 - gdamping)) - gDeltaY
  event "i", 90 + 5, 0, gresonance, kx, xIncr, yIncr
  ky = gLocY5 + gSizeY5
  endif
  kcount = 6
  if kcount > gNBlocks kgoto SKIP
  if trigger(ky + size, gLocY6, 0) == 1 && (kx + size) >= gLocX6 && kx <= (gLocX6 + gSizeX6) then
  yIncr = (-yIncr * (1 - gdamping)) - gDeltaY
  xIncr = xIncr * (1 - gfriction)
  event "i", 90 + 6, 0, gresonance, kx, xIncr, yIncr
  ky = gLocY6 - size
  elseif trigger(kx, gLocX6 + gSizeX6, 1) == 1 && (ky + size) >= gLocY6 && ky <= (gLocY6 + gSizeY6) then
  xIncr = (-xIncr * (1 - gdamping)) - gDeltaX
  event "i", 90 + 6, 0, gresonance, kx, xIncr, yIncr
  kx = gLocX6 + gSizeX6
  elseif trigger(kx + size, gLocX6, 0) == 1 && (ky + size) >= gLocY6 && ky <= (gLocY6 + gSizeY6) then
  xIncr = (-xIncr * (1 - gdamping)) - gDeltaX
  event "i", 90 + 6, 0, gresonance, kx, xIncr, yIncr
  kx = gLocX6 - size
  elseif trigger(ky, gLocY6 + gSizeY6, 1) == 1 && (kx + size) >= gLocX6 && kx <= (gLocX6 + gSizeX6) then
  yIncr = (-yIncr * (1 - gdamping)) - gDeltaY
  event "i", 90 + 6, 0, gresonance, kx, xIncr, yIncr
  ky = gLocY6 + gSizeY6
  endif
  kcount = 7
  if kcount > gNBlocks kgoto SKIP
  if trigger(ky + size, gLocY7, 0) == 1 && (kx + size) >= gLocX7 && kx <= (gLocX7 + gSizeX7) then
  yIncr = (-yIncr * (1 - gdamping)) - gDeltaY
  xIncr = xIncr * (1 - gfriction)
  event "i", 90 + 7, 0, gresonance, kx, xIncr, yIncr
  ky = gLocY7 - size
  elseif trigger(kx, gLocX7 + gSizeX7, 1) == 1 && (ky + size) >= gLocY7 && ky <= (gLocY7 + gSizeY7) then
  xIncr = (-xIncr * (1 - gdamping)) - gDeltaX
  event "i", 90 + 7, 0, gresonance, kx, xIncr, yIncr
  kx = gLocX7 + gSizeX7
  elseif trigger(kx + size, gLocX7, 0) == 1 && (ky + size) >= gLocY7 && ky <= (gLocY7 + gSizeY7) then
  xIncr = (-xIncr * (1 - gdamping)) - gDeltaX
  event "i", 90 + 7, 0, gresonance, kx, xIncr, yIncr
  kx = gLocX7 - size
  elseif trigger(ky, gLocY7 + gSizeY7, 1) == 1 && (kx + size) >= gLocX7 && kx <= (gLocX7 + gSizeX7) then
  yIncr = (-yIncr * (1 - gdamping)) - gDeltaY
  event "i", 90 + 7, 0, gresonance, kx, xIncr, yIncr
  ky = gLocY7 + gSizeY7
  endif
SKIP:                                            // Escape to here if finished checking for block collisions
  Smess:S = sprintfk("bounds(%d, %d, %d, %d)", kx, ky, size, size)
  chnset Smess, Sid

  yIncr = yIncr + (gGravAccel / rate)
  endif

endin

instr 20                                         // wall ricochet sound effect

  gactive0 init i(gactive0) + 1                  // increment note counter
  if gactive0 > 1 then                           // if polyphony is exceeded (through the addition of new note)
  turnoff                                        // remove this note
  endif
  rel:k = release()                              // if note held = 0, if note released = 1
  trig:k = trigger(rel, 0.5, 0)                  // when release flag crosses 0.5 upwards, i.e. note has been released...
  if trig == 1 then
  gactive0 = gactive0 - 1                        // ...decrement active notes counter
  endif
  env:a = expon:a(gWallFloorAmp, p3, gWallFloorAmp * 0.001)
  sig:a = poscil:a(env * ((p4 / 50)^2) * gspeed, p5)
  al:a, ar:a pan2 sig, p6
  outs al * 3.1, ar * 3.1
  gal += al
  gar += ar
endin

// Object ricochet sound effect

instr 91
  p3 = p3 * ((1 - (i(gSizeY1) / gPanelHeight))^4)

  gactive1 init i(gactive1) + 1
  if gactive1 > 1 then
  turnoff
  endif
  rel:k = release()
  trig:k = trigger(rel, 0.5, 0)
  if trig == 1 then
  gactive1 = gactive1 - 1
  endif

  amp:i = (abs(p5) + abs(p6)) * 0.006
  env:a = expsegr:a(amp, p3, amp * 0.001, 0.05, amp * 0.001)
  ndx:k = expsegr:k((abs(p5) + abs(p6)) * 0.01, p3, 0.0001, 0.05, 0.0001)
  porttime:k = linseg:k(0, 0.001, 0.05)
  cps:k = cpsoct(((1 - (gSizeX1 / gPanelWidth)) * 8) + 4)
  cps = portk(cps, porttime)
  mod:k = 1 + ((gSizeY1 - 1) / 300)
  mod = portk(mod, porttime)
  car:a = expseg:a(0.993, 0.04, 1, 5, 1)

  ampscale:k = (gspeed - 0.01) / (20 - 0.01)
  ampscale = scale(ampscale, 3, 0.1)
  sig:a = foscil(env * ampscale, cps, car, mod, ndx, gsine, 0)

  abr:a = butbr(sig * 3, cps, cps * 0.1)
  sig = ntrpol:a(sig, abr, gfundemental)

  al:a, ar:a pan2 sig, p4
  gal += al
  gar += ar
  outs al * 3.1, ar * 3.1
endin

instr 92
  p3 = p3 * ((1 - (i(gSizeY2) / gPanelHeight))^4)

  gactive2 init i(gactive2) + 1
  if gactive2 > 1 then
  turnoff
  endif
  rel:k = release()
  trig:k = trigger(rel, 0.5, 0)
  if trig == 1 then
  gactive2 = gactive2 - 1
  endif

  amp:i = (abs(p5) + abs(p6)) * 0.006
  env:a = expsegr:a(amp, p3, amp * 0.001, 0.05, amp * 0.001)
  ndx:k = expsegr:k((abs(p5) + abs(p6)) * 0.01, p3, 0.0001, 0.05, 0.0001)
  porttime:k = linseg:k(0, 0.001, 0.05)
  cps:k = cpsoct(((1 - (gSizeX2 / gPanelWidth)) * 8) + 4)
  cps = portk(cps, porttime)
  mod:k = 1 + ((gSizeY2 - 1) / 300)
  mod = portk(mod, porttime)
  car:a = expseg:a(0.993, 0.04, 1, 5, 1)

  ampscale:k = (gspeed - 0.01) / (20 - 0.01)
  ampscale = scale(ampscale, 3, 0.1)
  sig:a = foscil(env * ampscale, cps, car, mod, ndx, gsine, 0)

  abr:a = butbr(sig * 3, cps, cps * 0.1)
  sig = ntrpol:a(sig, abr, gfundemental)

  al:a, ar:a pan2 sig, p4
  gal += al
  gar += ar
  outs al * 3.1, ar * 3.1
endin

instr 93
  p3 = p3 * ((1 - (i(gSizeY3) / gPanelHeight))^4)

  gactive3 init i(gactive3) + 1
  if gactive3 > 1 then
  turnoff
  endif
  rel:k = release()
  trig:k = trigger(rel, 0.5, 0)
  if trig == 1 then
  gactive3 = gactive3 - 1
  endif

  amp:i = (abs(p5) + abs(p6)) * 0.006
  env:a = expsegr:a(amp, p3, amp * 0.001, 0.05, amp * 0.001)
  ndx:k = expsegr:k((abs(p5) + abs(p6)) * 0.01, p3, 0.0001, 0.05, 0.0001)
  porttime:k = linseg:k(0, 0.001, 0.05)
  cps:k = cpsoct(((1 - (gSizeX3 / gPanelWidth)) * 8) + 4)
  cps = portk(cps, porttime)
  mod:k = 1 + ((gSizeY3 - 1) / 300)
  mod = portk(mod, porttime)
  car:a = expseg:a(0.993, 0.04, 1, 5, 1)

  ampscale:k = (gspeed - 0.01) / (20 - 0.01)
  ampscale = scale(ampscale, 3, 0.1)
  sig:a = foscil(env * ampscale, cps, car, mod, ndx, gsine, 0)

  abr:a = butbr(sig * 3, cps, cps * 0.1)
  sig = ntrpol:a(sig, abr, gfundemental)

  al:a, ar:a pan2 sig, p4
  gal += al
  gar += ar
  outs al * 3.1, ar * 3.1
endin

instr 94
  p3 = p3 * ((1 - (i(gSizeY4) / gPanelHeight))^4)

  gactive4 init i(gactive4) + 1
  if gactive4 > 1 then
  turnoff
  endif
  rel:k = release()
  trig:k = trigger(rel, 0.5, 0)
  if trig == 1 then
  gactive4 = gactive4 - 1
  endif

  amp:i = (abs(p5) + abs(p6)) * 0.006
  env:a = expsegr:a(amp, p3, amp * 0.001, 0.05, amp * 0.001)
  ndx:k = expsegr:k((abs(p5) + abs(p6)) * 0.01, p3, 0.0001, 0.05, 0.0001)
  porttime:k = linseg:k(0, 0.001, 0.05)
  cps:k = cpsoct(((1 - (gSizeX4 / gPanelWidth)) * 8) + 4)
  cps = portk(cps, porttime)
  mod:k = 1 + ((gSizeY4 - 1) / 300)
  mod = portk(mod, porttime)
  car:a = expseg:a(0.993, 0.04, 1, 5, 1)

  ampscale:k = (gspeed - 0.01) / (20 - 0.01)
  ampscale = scale(ampscale, 3, 0.1)
  sig:a = foscil(env * ampscale, cps, car, mod, ndx, gsine, 0)

  abr:a = butbr(sig * 3, cps, cps * 0.1)
  sig = ntrpol:a(sig, abr, gfundemental)

  al:a, ar:a pan2 sig, p4
  gal += al
  gar += ar
  outs al * 3.1, ar * 3.1
endin

instr 95
  p3 = p3 * ((1 - (i(gSizeY5) / gPanelHeight))^4)

  gactive5 init i(gactive5) + 1
  if gactive5 > 1 then
  turnoff
  endif
  rel:k = release()
  trig:k = trigger(rel, 0.5, 0)
  if trig == 1 then
  gactive5 = gactive5 - 1
  endif

  amp:i = (abs(p5) + abs(p6)) * 0.006
  env:a = expsegr:a(amp, p3, amp * 0.001, 0.05, amp * 0.001)
  ndx:k = expsegr:k((abs(p5) + abs(p6)) * 0.01, p3, 0.0001, 0.05, 0.0001)
  porttime:k = linseg:k(0, 0.001, 0.05)
  cps:k = cpsoct(((1 - (gSizeX5 / gPanelWidth)) * 8) + 4)
  cps = portk(cps, porttime)
  mod:k = 1 + ((gSizeY5 - 1) / 300)
  mod = portk(mod, porttime)
  car:a = expseg:a(0.993, 0.04, 1, 5, 1)

  ampscale:k = (gspeed - 0.01) / (20 - 0.01)
  ampscale = scale(ampscale, 3, 0.1)
  sig:a = foscil(env * ampscale, cps, car, mod, ndx, gsine, 0)

  abr:a = butbr(sig * 3, cps, cps * 0.1)
  sig = ntrpol:a(sig, abr, gfundemental)

  al:a, ar:a pan2 sig, p4
  gal += al
  gar += ar
  outs al * 3.1, ar * 3.1
endin

instr 96
  p3 = p3 * ((1 - (i(gSizeY6) / gPanelHeight))^4)

  gactive6 init i(gactive6) + 1
  if gactive6 > 1 then
  turnoff
  endif
  rel:k = release()
  trig:k = trigger(rel, 0.5, 0)
  if trig == 1 then
  gactive6 = gactive6 - 1
  endif

  amp:i = (abs(p5) + abs(p6)) * 0.006
  env:a = expsegr:a(amp, p3, amp * 0.001, 0.05, amp * 0.001)
  ndx:k = expsegr:k((abs(p5) + abs(p6)) * 0.01, p3, 0.0001, 0.05, 0.0001)
  porttime:k = linseg:k(0, 0.001, 0.05)
  cps:k = cpsoct(((1 - (gSizeX6 / gPanelWidth)) * 8) + 4)
  cps = portk(cps, porttime)
  mod:k = 1 + ((gSizeY6 - 1) / 300)
  mod = portk(mod, porttime)
  car:a = expseg:a(0.993, 0.04, 1, 5, 1)

  ampscale:k = (gspeed - 0.01) / (20 - 0.01)
  ampscale = scale(ampscale, 3, 0.1)
  sig:a = foscil(env * ampscale, cps, car, mod, ndx, gsine, 0)

  abr:a = butbr(sig * 3, cps, cps * 0.1)
  sig = ntrpol:a(sig, abr, gfundemental)

  al:a, ar:a pan2 sig, p4
  gal += al
  gar += ar
  outs al * 3.1, ar * 3.1
endin

instr 97
  p3 = p3 * ((1 - (i(gSizeY7) / gPanelHeight))^4)

  gactive7 init i(gactive7) + 1
  if gactive7 > 1 then
  turnoff
  endif
  rel:k = release()
  trig:k = trigger(rel, 0.5, 0)
  if trig == 1 then
  gactive7 = gactive7 - 1
  endif

  amp:i = (abs(p5) + abs(p6)) * 0.006
  env:a = expsegr:a(amp, p3, amp * 0.001, 0.05, amp * 0.001)
  ndx:k = expsegr:k((abs(p5) + abs(p6)) * 0.01, p3, 0.0001, 0.05, 0.0001)
  porttime:k = linseg:k(0, 0.001, 0.05)
  cps:k = cpsoct(((1 - (gSizeX7 / gPanelWidth)) * 8) + 4)
  cps = portk(cps, porttime)
  mod:k = 1 + ((gSizeY7 - 1) / 300)
  mod = portk(mod, porttime)
  car:a = expseg:a(0.993, 0.04, 1, 5, 1)

  ampscale:k = (gspeed - 0.01) / (20 - 0.01)
  ampscale = scale(ampscale, 3, 0.1)
  sig:a = foscil(env * ampscale, cps, car, mod, ndx, gsine, 0)

  abr:a = butbr(sig * 3, cps, cps * 0.1)
  sig = ntrpol:a(sig, abr, gfundemental)

  al:a, ar:a pan2 sig, p4
  gal += al
  gar += ar
  outs al * 3.1, ar * 3.1
endin

instr 100                                        // Launch a new ball
  event_i "i", 2, 0, 300
endin

instr 999
  ChoRte:i = 1.2
  ChoDep:i = 0.01
  porttime:k = linseg:k(0, 0.001, 1)
  porttime = porttime / ChoRte
  kdlt1:k = randomi:k(ksmps / sr, ChoDep, ChoRte, 1)
  kdlt1 = portk(kdlt1, porttime)
  adlt1:a = interp(kdlt1)
  cho1:a = vdelay(gal, adlt1 * 1000, 1 * 1000)

  kdlt2:k = randomi:k(ksmps / sr, ChoDep, ChoRte, 1)
  kdlt2 = portk(kdlt2, porttime)
  adlt2:a = interp(kdlt2)
  cho2:a = vdelay(gal, adlt2 * 1000, 1 * 1000)

  outs cho1 * 3.1, cho2 * 3.1
  gal += cho1
  gar += cho2
endin

instr 1000                                       // Reverb
  al:a, ar:a reverbsc gal, gar, 0.7, 5000
  outs (al * 0.3) * 3.1, (ar * 0.3) * 3.1
  clear gal, gar
endin

instr 1001                                       // Print and then hide instructions
  MOUSE_DOWN_LEFT:k = chnget:k("MOUSE_DOWN_LEFT") // sense left click
  EscapeTrig:k = trigger(MOUSE_DOWN_LEFT, 0.5, 0) // trigger of left click is pressed
  rel:k = release()                              // release flag - normally 0, 1 at note release
  alpha:k = transeg:k(0, 0.5, 4, 255, p3 - 1, 0, 255, 0.5, -4, -1) // colour alpha channel: fades in, holds, fades out

  if metro(ksmps) == 1 || rel == 1 then          // peg updates or interrupt if mouse has been clicked
  Smess1:S = sprintfk("bounds(%d, %d, 400, 17), fontcolour(255, 255, 255, %d)", (gPanelWidth * 0.5) - 200, (gPanelHeight * 0.5) - 50, alpha * (1 - rel))
  Smess2:S = sprintfk("bounds(%d, %d, 400, 17), fontcolour(255, 255, 255, %d)", (gPanelWidth * 0.5) - 200, (gPanelHeight * 0.5) - 25, alpha * (1 - rel))
  chnset Smess1, "instructions1"
  chnset Smess2, "instructions2"
  endif

  time:k = times:k()                             // note elapsed time in seconds
  if trigger(time, p3 - 0.2, 0) == 1 || EscapeTrig == 1 then // if time is up mouse has been clicked...
  event "i", 1, 0, 3600 * 24 * 7                 // track mouse, move and resize blocks, and read in widgets
  event "i", 2, 0.1, 3600                        // first throw
  turnoff
  endif

endin
</CsInstruments>
<CsScore>
i 1999 0 30  // stops after 30 seconds
i 1001 0 4  // Instructions fade up then down (currently not working)
i 999  0 40  // chorus
i 1000 0 40  // reverb
</CsScore>
</CsoundSynthesizer>
