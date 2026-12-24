<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// mcc-draw-adsr-modern.csd: An ADSR You Can Copy
// Iain McCurdy. From The Csound Catalog: Iain McCurdy Collection. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

opcode CabbageADSR(iTabX:i, iTabY:i, iTabWidth:i, iTabHeight:i, iNodeSize:i, ifn:i, STabIdent:S, SA:S, SD:S, SR:S):(k, k, k, k, k)

  // read in mouse activity: X, Y and left-click
  MOUSE_X:k = chnget:k("MOUSE_X")
  MOUSE_Y:k = chnget:k("MOUSE_Y")
  MOUSE_DOWN_LEFT:k = chnget:k("MOUSE_DOWN_LEFT")

  iFtLen:i = 512                                          // length of table in point (really only affects the GUI appearance of the table). Lower table sizes slightly more efficient but if table size is less than gentable size in pixels the envelope shape can appear jagged and ugly.

  inA:k, inD:k, inS:k, inR:k init 0                       // flags to indication whether mouse is 'in' a node and left-click is held
  click:k = trigger(MOUSE_DOWN_LEFT, 0.5, 2)              // momentary '1' whenever mouse is left-clicked on or off

  kAX:k init iTabX - (iNodeSize * 0.5) + (iTabWidth * 0.1) // initial attack node X position in pixels from the left panel edge
  kAY:k init iTabY - (iNodeSize * 0.5)                    // initial attack node Y position in pixels from the upper panel edge
  kDX:k init iTabX - (iNodeSize * 0.5) + (iTabWidth * 0.2) // initial decay node X position in pixels from the left panel edge
  kSY:k init iTabY - (iNodeSize * 0.5) + (iTabHeight * 0.5) // initial sustain level in pixels from the upper panel edge. Used to define the initial Y positions of the decay and release nodes.
  kRX:k init iTabX - (iNodeSize * 0.5) + (iTabWidth * 0.8) // initial release node X position in pixels from the left panel edge

  // test whether mouse is in widget when clicked or not
  if click == 1 then
  inA = (MOUSE_X > kAX - 5 && MOUSE_X < kAX + 10 && MOUSE_Y > kAY - 10 && MOUSE_Y < kAY + 10 && MOUSE_DOWN_LEFT == 1) ? 1 : 0 // attack node
  inD = (MOUSE_X > kDX - 5 && MOUSE_X < kDX + 10 && MOUSE_Y > kSY - 10 && MOUSE_Y < kSY + 10 && MOUSE_DOWN_LEFT == 1) ? 1 : 0 // decay node
  inR = (MOUSE_X > kRX - 5 && MOUSE_X < kRX + 10 && MOUSE_Y > kSY - 10 && MOUSE_Y < kSY + 10 && MOUSE_DOWN_LEFT == 1) ? 1 : 0 // release node
  endif

  // click and drag
  if inA == 1 then                                        // if 'in' attack node, click-and-drag it
  kAX = limit:k(MOUSE_X - (iNodeSize * 0.5), iTabX - (iNodeSize * 0.5), kDX) // restrict its X movement to be within the gentable area and not beyond the decay node
  kAY = limit:k(MOUSE_Y - (iNodeSize * 0.5), iTabY - (iNodeSize * 0.5), iTabY + iTabHeight - (iNodeSize * 0.5)) // restrict its Y movement to be within the gentable area
  elseif inD == 1 then                                    // if 'in' decay node, click-and-drag it
  kDX = limit:k(MOUSE_X - (iNodeSize * 0.5), kAX, kRX)    // restrict its X movement to be not before the attack node and not beyond the release node
  kSY = limit:k(MOUSE_Y - (iNodeSize * 0.5), iTabY - (iNodeSize * 0.5), iTabY + iTabHeight - (iNodeSize * 0.5)) // restrict its Y movement to be within the gentable area
  elseif inR == 1 then                                    // if 'in' release node, click-and-drag it
  kRX = limit:k(MOUSE_X - (iNodeSize * 0.5), kDX, iTabX + iTabWidth - (iNodeSize * 0.5)) // restrict its X movement to be not before the decay node and not beyond the area of the gentable
  kSY = limit:k(MOUSE_Y - (iNodeSize * 0.5), iTabY - (iNodeSize * 0.5), iTabY + iTabHeight - (iNodeSize * 0.5)) // restrict its Y movement to be within the gentable area
  endif

  // update widget position
  kmetro:k = metro(ksmps)                                 // metronome to restrict the rate of updates
  if kmetro == 1 then                                     // only check for changes upon metronome impulses
  trig:k = changed(kAX, kAY)                              // if attack node has been moved generate a trigger
  if trig == 1 then                                       // if triggered...
  Smsg:S = sprintfk("pos(%d, %d)", kAX, kAY)              // new attack node widget position
  chnset Smsg, SA                                         // send new position to attack node widget
  reinit REBUILD_TABLE                                    // begin a reinitialisation to update the table
  endif
  trig = changed(kDX, kSY)                                // if decay node has been moved generate a trigger
  if trig == 1 then                                       // if triggered...
  Smsg = sprintfk("pos(%d, %d)", kDX, kSY)                // new decay node widget position
  chnset Smsg, SD                                         // send new position to decay node widget
  reinit REBUILD_TABLE                                    // begin a reinitialisation to update the table
  endif
  trig = changed(kRX, kSY)                                // if release node has been moved generate a trigger
  if trig == 1 then                                       // if triggered...
  Smsg = sprintfk("pos(%d, %d)", kRX, kSY)                // new decay node widget position
  chnset Smsg, SR                                         // send new position to decay node widget
  reinit REBUILD_TABLE                                    // begin a reinitialisation to update the table
  endif

REBUILD_TABLE:
  iAX:i = limit:i(round(((i(kAX) + (iNodeSize * 0.5) - iTabX) / iTabWidth * iFtLen)), 1, iFtLen - 1) // attack breakpoint X position
  iAY:i = limit:i(1 - ((i(kAY) + (iNodeSize * 0.5) - iTabY) / iTabHeight), 0, 1) // attack breakpoint value
  iDX:i = limit:i(round(((i(kDX) + (iNodeSize * 0.5) - iTabX) / iTabWidth * iFtLen)), 1, iFtLen - 1) // decay breakpoint X position
  iSY:i = limit:i(1 - ((i(kSY) + (iNodeSize * 0.5) - iTabY) / iTabHeight), 0, 1) // sustain value
  iRX:i = limit:i(round(((i(kRX) + (iNodeSize * 0.5) - iTabX) / iTabWidth * iFtLen)), 1, iFtLen - 1) // release breakpoint value

  gtable1@global:i = ftgen(ifn, 0, iFtLen, -27, 0, 0, iAX, iAY, iDX, iSY, iRX, iSY, iFtLen - 1, 0) // create the table
  Smsg = sprintf("tablenumber(%d)", ifn)                  // create the 'update table' message
  chnset Smsg, STabIdent                                  // send 'update table' message to gentable
  rireturn
  endif

  AXo:k = (kAX - iTabX + (iNodeSize * 0.5)) / iTabWidth   // output attack time
  AYo:k = 1 - ((kAY - iTabY + (iNodeSize * 0.5)) / iTabHeight) // output attack level
  DXo:k = ((kDX - iTabX + (iNodeSize * 0.5)) / iTabWidth) - AXo // output decay time
  SYo:k = 1 - ((kSY - iTabY + (iNodeSize * 0.5)) / iTabHeight) // output sustain level
  RXo:k = 1 - (kRX - iTabX + (iNodeSize * 0.5)) / iTabWidth // output release time

  xout AXo, AYo, DXo, SYo, RXo                            // send values back to caller instrument
endop

instr 1                                                   // create the envelope
  TabX:i = 10                                             // table x location in pixels
  TabY:i = 10                                             // table y location in pixels
  TabWidth:i = 280                                        // width of the table in pixels
  TabHeight:i = 190                                       // height of the table in pixels
  NodeSize:i = 6                                          // size of the breakpoint widget in pixels
  ifn:i = 1                                               // table number
  STabIdent:S = "table1"                                  // table ident channel
  SA:S = "A"                                              // attack node ident channel
  SD:S = "D"                                              // decay node ident channel
  SR:S = "R"                                              // release node ident channel

  // call the UDO. Output values should be global variables so that they can be used in instr 2
  gkAX@global:k, gkAY@global:k, gkDX@global:k, gkDY@global:k, gkRX@global:k CabbageADSR TabX, TabY, TabWidth, TabHeight, NodeSize, ifn, STabIdent, SA, SD, SR
endin

instr 2                                                   // MIDI triggered instrument. Reads envelope created in instr 1
  cps:i = cpsmidinn(p4)                                   // read in midi pitch in cps
  dur:i = chnget:i("dur")                                 // scale durations
  kenv:k = linsegr:k(0, (i(gkAX) * dur) + 0.0001, i(gkAY), (i(gkDX) * dur) + 0.0001, i(gkDY), (i(gkRX) * dur), 0) // create envelope
  kenv = expcurve(kenv, 8)                                // shape envelope values to be more musical as amplitudes
  aenv:a = interp(kenv)                                   // interpolate to create a-rate version of envelope
  sig:a = vco2(0.2, cps, 4, 0.5)                          // create a triangle wave oscillator
  outs (sig * aenv) * 16, (sig * aenv) * 16               // send audio to outputs and apply amplitude envelope
endin
</CsInstruments>
<CsScore>
i 1 0 14  // instr 1 creates envelope and interacts with Cabbage GUI
// a phrase for the keyboard: p4 = MIDI key, p5 = velocity
i 2 0   0.57 48 100
i 2 0.6 0.57 55 80
i 2 1.2 0.57 60 90
i 2 1.8 0.57 63 85
i 2 2.4 0.57 67 95
i 2 3   0.57 72 110
i 2 3.6 0.57 70 90
i 2 4.2 1.14 67 80
</CsScore>
</CsoundSynthesizer>
