<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// cbg-gen19-terrain-modern.csd: GEN19: A Ball on a Wave
// Iain McCurdy. From The Csound Catalog: Cabbage Collection. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// sr set by host

seed 0                                    // seed random number generators for the system clock
opcode scale_i(val:i, imax:i, imin:i):i
  val = (val * (imax - imin)) + imin
  xout val
endop

instr 1
  PhsrSpd:k = 0.1                         // initial phasor speed
  Speed:k init 1                          // Speed, 0.1 to 16
  kphasor:k = phasor:k(PhsrSpd)           // phasor that moves the 'ball'
  AmpMod:k init 0.2                       // Amplitude rate, 0.1 to 5
  PhsMod:k init 0.2                       // Phase rate, 0.1 to 5
  DCMod:k init 0.2                        // DC rate, 0.1 to 5
  kNorm:k init 1                          // Norm
  Sound:k init 1                          // Sound
  Friction:k init 0.03                    // Friction, 0 to 1
  Density:k init 50                       // Density, 10 to 200

  // define a macro to read in and process attributes for each partial

  // expand macro for each partial required
  On1:k = chnget:k("On1")
  PN1:k = chnget:k("PN1")
  amp:k = chnget:k("Amp1")
  kphs:k = chnget:k("Phs1")
  kDC:k = chnget:k("DC1")
  amp1:k = rspline:k(0, amp, AmpMod, AmpMod)
  amp1 = limit:k(amp1, -1, 1)
  phs1:k = rspline:k(-kphs, kphs, PhsMod, PhsMod)
  DC1:k = rspline:k(-kDC, kDC, DCMod, DCMod)
  DC1 = limit:k(DC1, -1, 1)
  On2:k = chnget:k("On2")
  PN2:k = chnget:k("PN2")
  amp = chnget:k("Amp2")
  kphs = chnget:k("Phs2")
  kDC = chnget:k("DC2")
  amp2:k = rspline:k(0, amp, AmpMod, AmpMod)
  amp2 = limit:k(amp2, -1, 1)
  phs2:k = rspline:k(-kphs, kphs, PhsMod, PhsMod)
  DC2:k = rspline:k(-kDC, kDC, DCMod, DCMod)
  DC2 = limit:k(DC2, -1, 1)
  On3:k = chnget:k("On3")
  PN3:k = chnget:k("PN3")
  amp = chnget:k("Amp3")
  kphs = chnget:k("Phs3")
  kDC = chnget:k("DC3")
  amp3:k = rspline:k(0, amp, AmpMod, AmpMod)
  amp3 = limit:k(amp3, -1, 1)
  phs3:k = rspline:k(-kphs, kphs, PhsMod, PhsMod)
  DC3:k = rspline:k(-kDC, kDC, DCMod, DCMod)
  DC3 = limit:k(DC3, -1, 1)
  On4:k = chnget:k("On4")
  PN4:k = chnget:k("PN4")
  amp = chnget:k("Amp4")
  kphs = chnget:k("Phs4")
  kDC = chnget:k("DC4")
  amp4:k = rspline:k(0, amp, AmpMod, AmpMod)
  amp4 = limit:k(amp4, -1, 1)
  phs4:k = rspline:k(-kphs, kphs, PhsMod, PhsMod)
  DC4:k = rspline:k(-kDC, kDC, DCMod, DCMod)
  DC4 = limit:k(DC4, -1, 1)
  On5:k = chnget:k("On5")
  PN5:k = chnget:k("PN5")
  amp = chnget:k("Amp5")
  kphs = chnget:k("Phs5")
  kDC = chnget:k("DC5")
  amp5:k = rspline:k(0, amp, AmpMod, AmpMod)
  amp5 = limit:k(amp5, -1, 1)
  phs5:k = rspline:k(-kphs, kphs, PhsMod, PhsMod)
  DC5:k = rspline:k(-kDC, kDC, DCMod, DCMod)
  DC5 = limit:k(DC5, -1, 1)
  On6:k = chnget:k("On6")
  PN6:k = chnget:k("PN6")
  amp = chnget:k("Amp6")
  kphs = chnget:k("Phs6")
  kDC = chnget:k("DC6")
  amp6:k = rspline:k(0, amp, AmpMod, AmpMod)
  amp6 = limit:k(amp6, -1, 1)
  phs6:k = rspline:k(-kphs, kphs, PhsMod, PhsMod)
  DC6:k = rspline:k(-kDC, kDC, DCMod, DCMod)
  DC6 = limit:k(DC6, -1, 1)
  On7:k = chnget:k("On7")
  PN7:k = chnget:k("PN7")
  amp = chnget:k("Amp7")
  kphs = chnget:k("Phs7")
  kDC = chnget:k("DC7")
  amp7:k = rspline:k(0, amp, AmpMod, AmpMod)
  amp7 = limit:k(amp7, -1, 1)
  phs7:k = rspline:k(-kphs, kphs, PhsMod, PhsMod)
  DC7:k = rspline:k(-kDC, kDC, DCMod, DCMod)
  DC7 = limit:k(DC7, -1, 1)
  On8:k = chnget:k("On8")
  PN8:k = chnget:k("PN8")
  amp = chnget:k("Amp8")
  kphs = chnget:k("Phs8")
  kDC = chnget:k("DC8")
  amp8:k = rspline:k(0, amp, AmpMod, AmpMod)
  amp8 = limit:k(amp8, -1, 1)
  phs8:k = rspline:k(-kphs, kphs, PhsMod, PhsMod)
  DC8:k = rspline:k(-kDC, kDC, DCMod, DCMod)
  DC8 = limit:k(DC8, -1, 1)

  kmetro:k = metro(16)                    // a metronome trigger used to restrict the rate of updates
  if kmetro == 1 then                     // if trigger is generated...
  reinit REBUILD_TABLE                    // ... do a reinit in order to rebuild the table
  endif
REBUILD_TABLE:
  iNorm:i = (i(kNorm) * 2) - 1            // Normalise value: 0 to 1 mapped to -1 to 1
  // create the new updated table
  gfun@global:i = ftgen(1, 0, 512, 19 * iNorm, i(PN1), i(amp1) * i(On1), i(phs1), i(DC1) * i(On1), i(PN2), i(amp2) * i(On2), i(phs2), i(DC2) * i(On2), i(PN3), i(amp3) * i(On3), i(phs3), i(DC3) * i(On3), i(PN4), i(amp4) * i(On4), i(phs4), i(DC4) * i(On4), i(PN5), i(amp5) * i(On5), i(phs5), i(DC5) * i(On5), i(PN6), i(amp6) * i(On6), i(phs6), i(DC6) * i(On6), i(PN7), i(amp7) * i(On7), i(phs7), i(DC7) * i(On7), i(PN8), i(amp8) * i(On8), i(phs8), i(DC8) * i(On8))
  rireturn                                // out of reinit
  if kmetro == 1 then                     // if trigger was '1' (i.e. and table was updated...

  ndx:k = ftlen(gfun) * kphasor           // convert phasor (0 to 1) to raw index (0 to 512(table size))
  val:k = table:k(kphasor, gfun, 1)       // read value from table (used to calculate ball graphical height
  k1:k = table:k(ndx - 1, gfun)           // read the value before the widget location
  k2:k = table:k(ndx + 1, gfun)           // read the value after the widget location
  Dlta:k = k2 - k1                        // difference between the next table value and the previous table value to the ball location. This indicates slope (magnitude) and direction (sign)
  PhsrSpd = PhsrSpd - (Dlta * Speed)      // acceleration/deceleration due to gravity
  PhsrSpd = PhsrSpd * (1 - (0.1 * Friction * (Speed^0.25))) // friction

  // move the 'ball' widget (account for ball size, n.b. widget location refers to the top left hand corner)

  endif

  trig:k = metro(abs(PhsrSpd) * Density)  // trigger for sound pulses. Density depends on ball speed (regardless of direction (abs)) and Density slider
  schedkwhen trig * Sound, 0, 0, 2, 0, 0.3, val, abs(PhsrSpd), kphasor // trigger a sound pulse and send it table value (height), widget speed and y position as p4,p5 and p6

endin

instr 2                                   // sound pulse
  spd:i = limit:i(p5, 0.05, 0.4)          // limit speed values. Otherwise when the ball move very fast the sound sound gets too loud.
  sig:a = mpulse(0.2 * (spd^2), 0)        // generate a click
  cfoct:i = scale_i((p4 * 0.5) + 1, 10, 5) // derive a pitch value (in oct) from ball height
  cfoct = limit:i(cfoct, 4, 12)           // convert to CPS (and limit - use of unnormalised GEN19 can result in tables that extend way beyond the graphical limits)
  Level:i = 1                             // Level, 0 to 2
  sig = reson(sig * 100 * Level, cpsoct(cfoct), cpsoct(cfoct) * 0.05, 2) // filter the click to produce a note
  aL:a, aR:a pan2 sig, p6                 // pan the click
  aL = delay(aL, 0.0001 + 0.01 * (1 - p6)) // spatialise
  aR = delay(aR, 0.0001 + 0.01 * p6)
  outs aL * 30, aR * 30
endin
</CsInstruments>
<CsScore>
i 1 0 36
</CsScore>
</CsoundSynthesizer>
