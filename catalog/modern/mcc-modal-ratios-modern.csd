<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// mcc-modal-ratios-modern.csd: Tibetan Bowl and Other Modal Ratios
// Iain McCurdy. From The Csound Catalog: Iain McCurdy Collection. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// fltk interface code

// label                                    | width | height | x | y

// counters       min | max | STEP1 | STEP2 | type | width | height | x  | y | opcode
gsound@global:k init 5                                    // Sound, 1 to 21
// text boxes       type | font | size | width | height | x |  y

// switches                                   on | off | type | width | height | x | y | opcode | ins | starttim | dur
gSusOnOff@global:k init 1                                 // Sustain On/Off
gChoOnOff@global:k init 1                                 // Chorus On/Off

// value display boxes     width | height |  x  |  y

// sliders                   min  | max | exp | type | disp      | width | height | x | y
gatt@global:k init 0.002                                  // Attack Time, 0.001 to 50
gdec@global:k init 12                                     // Decay Time, 0.1 to 20
gdamping@global:k init 5.4                                // Damping, 0.1 to 100
gbrite@global:k init -10                                  // Brightness, -20 to 20
gvelocity@global:k init 0.1                               // Velocity to Brightness, 0 to 1
gampvar@global:k init 0.5                                 // Timbral Variation, 0 to 1
gspeed@global:k init 0.5                                  // Speed, 0.1 to 2
gwidth@global:k init 1                                    // Width, 1 to 0
gchomix@global:k init 1                                   // Mix, 0 to 1
gGlobGain@global:k init 0.3                               // Global Amplitude, 0 to 1

// set initial values

// instructions and info panel

// text boxes            type | font | size | width | height | x |  y

// end of fltk interface code

gsine@global:i = ftgen(0, 0, 129, 10, 1)

// function tables storing modal frequency ratios
// plucked string
grtos1@global:i = ftgen(0, 0, -20, -2, 1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20)

// dahina
grtos2@global:i = ftgen(0, 0, -6, -2, 1, 2.89, 4.95, 6.99, 8.01, 9.02)

// banyan
grtos3@global:i = ftgen(0, 0, -6, -2, 1, 2.0, 3.01, 4.01, 4.69, 5.63)

// xylophone
grtos4@global:i = ftgen(0, 0, -6, -2, 1, 3.932, 9.538, 16.688, 24.566, 31.147)

// tibetan bowl (180mm)
grtos5@global:i = ftgen(0, 0, -7, -2, 1, 2.77828, 5.18099, 8.16289, 11.66063, 15.63801, 19.99)

// spinel sphere with diameter of 3.6675mm
grtos6@global:i = ftgen(0, 0, -24, -2, 1, 1.026513174725, 1.4224916858532, 1.4478690202098, 1.4661959580455, 1.499452545408, 1.7891839345101, 1.8768994627782, 1.9645945254541, 1.9786543873113, 2.0334612432847, 2.1452852391916, 2.1561524686621, 2.2533435661294, 2.2905090816065, 2.3331798413917, 2.4567715528268, 2.4925556408289, 2.5661806088514, 2.6055768738808, 2.6692760296751, 2.7140956766436, 2.7543617293425, 2.7710411870043)

// pot lid
grtos7@global:i = ftgen(0, 0, -6, -2, 1, 3.2, 6.23, 6.27, 9.92, 14.15)

// red cedar wood plate
grtos8@global:i = ftgen(0, 0, -4, -2, 1, 1.47, 2.09, 2.56)

// tubular bell
grtos9@global:i = ftgen(0, 0, -10, -2, 272 / 437, 538 / 437, 874 / 437, 1281 / 437, 1755 / 437, 2264 / 437, 2813 / 437, 3389 / 437, 4822 / 437, 5255 / 437)

// redwood wood plate
grtos10@global:i = ftgen(0, 0, -4, -2, 1, 1.47, 2.11, 2.57)

// douglas fir wood plate
grtos11@global:i = ftgen(0, 0, -4, -2, 1, 1.42, 2.11, 2.47)

// uniform wooden bar
grtos12@global:i = ftgen(0, 0, -6, -2, 1, 2.572, 4.644, 6.984, 9.723, 12)

// uniform aluminum bar
grtos13@global:i = ftgen(0, 0, -6, -2, 1, 2.756, 5.423, 8.988, 13.448, 18.680)

// vibraphone 1
grtos14@global:i = ftgen(0, 0, -6, -2, 1, 3.984, 10.668, 17.979, 23.679, 33.642)

// vibraphone 2
grtos15@global:i = ftgen(0, 0, -6, -2, 1, 3.997, 9.469, 15.566, 20.863, 29.440)

// Chalandi plates
grtos16@global:i = ftgen(0, 0, -5, -2, 1, 1.72581, 5.80645, 7.41935, 13.91935)

// tibetan bowl (152 mm)
grtos17@global:i = ftgen(0, 0, -7, -2, 1, 2.66242, 4.83757, 7.51592, 10.64012, 14.21019, 18.14027)

// tibetan bowl (140 mm)
grtos18@global:i = ftgen(0, 0, -5, -2, 1, 2.76515, 5.12121, 7.80681, 10.78409)

// wine glass
grtos19@global:i = ftgen(0, 0, -5, -2, 1, 2.32, 4.25, 6.63, 9.38)

// small handbell
grtos20@global:i = ftgen(0, 0, -22, -2, 1, 1.0019054878049, 1.7936737804878, 1.8009908536585, 2.5201981707317, 2.5224085365854, 2.9907012195122, 2.9940548780488, 3.7855182926829, 3.8061737804878, 4.5689024390244, 4.5754573170732, 5.0296493902439, 5.0455030487805, 6.0759908536585, 5.9094512195122, 6.4124237804878, 6.4430640243902, 7.0826219512195, 7.0923780487805, 7.3188262195122, 7.5551829268293)

// albert clock bell, belfast
grtos21@global:i = ftgen(0, 0, -22, -2, 2.043260, 1.482916, 1.000000, 3.328848, 4.761811, 1.477056, 0.612007, 2.661295, 1.002793, 4.023776, 0.254139, 2.043916, 4.032463, 2.659438, 4.775560, 5.500494, 3.331014, 0.809697, 2.391301, 0.254098, 1.901476, 2.366563)

gDampCurve@global:i = ftgen(1, 0, -20000, -16, 1, 20000, -10, 0.001) // damping curve scales durations of the decay of each partial
gAmpCurve@global:i = ftgen(2, 0, 128, -16, 1, 128, -10, 0) // amplitude scaling for partials - a brightness control
gVelCurve@global:i = ftgen(0, 0, 128, -16, 0, 128, 20, 1) // velocity response curve
gAttTime@global:i = ftgen(0, 0, 128, -16, 1, 128, 0, 0.001) // attact time curve for partials
glfoshape@global:i = ftgen(0, 0, 131072, 19, 0.5, 1, 180, 1) // u-shape parabola

opcode ModalAddSyn(cps:i, vel:i, VelSens:i, iatt:i, ampvar:i, sus:i, ifn:i, icount:i, NRatios:i):a
  ratio:i = table:i(icount - 1, ifn)                      // ratio for this partial
  dur:i = table:i(cps * ratio, gDampCurve)                // damping value for this partial - used to scale the amplitude decay time

  ampNdx:i = table:i(vel, gVelCurve, 1)                   // amplitude scaling for this partial - a brightness control
  amp:i = table:i((icount - 1) / (NRatios - 1), gAmpCurve, 1)
  amp = ntrpol:i(amp, 1, vel * VelSens)

  attScl:i = table:i((icount - 1) / (NRatios - 1), gAttTime, 1) // attack time scaling for *this* partial

  if sus == 1 then
  dec:a = linsegr:a(0, attScl * iatt, 0, (p3 * dur) - (attScl * iatt), -98, (p3 * dur) - (attScl * iatt), -98) // amplitude decay envelope
  else
  dec = linsegr:a(0, attScl * iatt, 0, (p3 * dur) - (attScl * iatt), -98, dur * 0.4, -98) // amplitude decay envelope
  endif

  aatt:a = linseg:a(0, attScl * iatt, 1)                  // amplitude attack envelope

  ampvar = random:i(1 - ampvar, 1)
  ampvar = pow:i(ampvar, 2)
  a1:a = oscili:a(ampdb(dec) * amp * vel * aatt * ampvar, cps * ratio, gsine) // create the audio for this partial
  if icount < NRatios then                                // if there are still more partials to be created...
  icount = icount + 1                                     // increment counter
  mix:a = ModalAddSyn(cps, vel, VelSens, iatt, ampvar, sus, ifn, icount, NRatios) // call the udo again
  endif
  xout a1 / NRatios + mix                                 // send all audio back to the caller instrument
endop

instr 2
  trig1:k = changed(gdamping)                             // if 'damping' curve parameter is changed generate a trigger impulse
  if trig1 == 1 then                                      // if 'damping' curve parameter has been changed...
  reinit update1                                          // ...BEGIN A REINITIALISATION PASS FROM LABEL 'update1'
  endif                                                   // end of conditional branch
update1:                                                  // label - reinitialisation begins from here
  gDampCurve = ftgen(1, 0, -20000, -16, 1, 20000, -i(gdamping), 0.001) // damping curve function table created with new curvature value
  rireturn                                                // return from reinitialisation pass

  trig2:k = changed(gbrite)                               // if 'brightness' curve parameter is changed generate a trigger impulse
  if trig2 == 1 then                                      // if 'brightness' curve parameter has been changed...
  reinit update2                                          // ...BEGIN A REINITIALISATION PASS FROM LABEL 'update2'
  endif                                                   // end of conditional branch
update2:                                                  // label - reinitialisation begins from here
  gAmpCurve = ftgen(2, 0, 128, -16, 1, 128, i(gbrite), 0) // damping curve function table created with new curvature value
  rireturn                                                // return from reinitialisation pass

  trig3:k = changed(gsound)                               // if 'sound' type selecter is changed generate a trigger impulse
  if trig3 == 1 then                                      // if 'sound' type selecter has been changed...
  reinit update3                                          // ...BEGIN A REINITIALISATION PASS FROM LABEL 'update3'
  endif                                                   // end of conditional branch
update3:                                                  // label - reinitialisation begins from here
  iN:i = ftlen(i(gsound) - 1 + grtos1)                    // derive number of frequency ratios used in the selected algorithm

  if i(gsound) == 1 then                                  // if sound type 1...
  Sname:S = sprintf("Plucked String (%d)", iN)            // create a string for the name of this algorithm. append the number of ratios used in brackets.

  elseif i(gsound) == 2 then                              // ...and so on...
  Sname = sprintf("Dahina (%d)", iN)

  elseif i(gsound) == 3 then
  Sname = sprintf("Banyan (%d)", iN)

  elseif i(gsound) == 4 then
  Sname = sprintf("Xylophone (%d)", iN)

  elseif i(gsound) == 5 then
  Sname = sprintf("Tibetan Bowl (180mm) (%d)", iN)

  elseif i(gsound) == 6 then
  Sname = sprintf("Spinel Sphere (%d)", iN)

  elseif i(gsound) == 7 then
  Sname = sprintf("Pot Lid (%d)", iN)

  elseif i(gsound) == 8 then
  Sname = sprintf("Red Cedar Wood Plate (%d)", iN)

  elseif i(gsound) == 9 then
  Sname = sprintf("Tubular Bell (%d)", iN)

  elseif i(gsound) == 10 then
  Sname = sprintf("Redwood Wood Plate (%d)", iN)

  elseif i(gsound) == 11 then
  Sname = sprintf("Douglas Fir Wood Plate (%d)", iN)

  elseif i(gsound) == 12 then
  Sname = sprintf("Uniform Wooden Bar (%d)", iN)

  elseif i(gsound) == 13 then
  Sname = sprintf("Uniform Aluminium Bar (%d)", iN)

  elseif i(gsound) == 14 then
  Sname = sprintf("Vibraphone 1 (%d)", iN)

  elseif i(gsound) == 15 then
  Sname = sprintf("Vibraphone 2 (%d)", iN)

  elseif i(gsound) == 16 then
  Sname = sprintf("Chalandi Plates (%d)", iN)

  elseif i(gsound) == 17 then
  Sname = sprintf("Tibetan Bowl (152mm) (%d)", iN)

  elseif i(gsound) == 18 then
  Sname = sprintf("Tibetan Bowl (140mm) (%d)", iN)

  elseif i(gsound) == 19 then
  Sname = sprintf("Wine Glass (%d)", iN)

  elseif i(gsound) == 20 then
  Sname = sprintf("Small Hand Bell (%d)", iN)

  elseif i(gsound) == 21 then
  Sname = sprintf("Albert Clock Bell (%d)", iN)

  endif

  rireturn                                                // return from reinitialisation pass

endin

instr 1                                                   // MIDI triggered instrument - calls udo multiple times
  ifn:i = grtos1 + i(gsound) - 1                          // derive function table number
  vel:i = 0 + p5 * (1 - (0)) / 127                        // read in MIDI velocity
  NRatios:i = ftlen(ifn)                                  // derive the number of modal frequency ratios from the selected function table

  p3 = i(gatt) + i(gdec)                                  // derive duration from attack time and decay time

  cps:i = cpsmidinn(p4)                                   // read in MIDI pitch

  icount:i = 1                                            // initial value of counter

  aout:a = ModalAddSyn(cps, vel, i(gvelocity), i(gatt), i(gampvar), i(gSusOnOff), ifn, icount, NRatios) // call udo - will be called within the udo itself recursively

  // stereo chorus
  if gChoOnOff == 1 then
  dly1:a = oscili:a(1, gspeed, glfoshape)                 // chorus delay time LFO 1
  dly2:a = oscili:a(1, gspeed, glfoshape, 0.5)            // chorus delay time LFO 2
  cho1:a = vdelay(aout * gGlobGain, dly1 + 0.1, 2)        // chorus signal 1 (modulating delay time and therefore modulating pitch also)
  cho2:a = vdelay(aout * gGlobGain, dly2 + 0.1, 2)        // chorus signal 2
  aL:a = sum:a(aout, cho1 * gchomix, cho2 * gchomix * gwidth) // create left channel mix
  aR:a = sum:a(aout, cho1 * gchomix * gwidth, cho2 * gchomix) // create right channel mix
  // send stereo audio to outputs
  outs (cho1 * gchomix + cho2 * gchomix * gwidth) * 5.9, (cho1 * gchomix * gwidth + cho2 * gchomix) * 5.9
  endif

  outs (aout * gGlobGain) * 5.9, (aout * gGlobGain) * 5.9
endin
</CsInstruments>
<CsScore>
i 2 0 14  // ALWAYS ON INSTRUMENT UPDATES FUNCTION TABLES WHEN REQUIRED
// a phrase for the keyboard: p4 = MIDI key, p5 = velocity
i 1 0   0.66 48 100
i 1 0.6 0.66 55 80
i 1 1.2 0.66 60 90
i 1 1.8 0.66 63 85
i 1 2.4 0.66 67 95
i 1 3   0.66 72 110
i 1 3.6 0.66 70 90
i 1 4.2 1.32 67 80
i 1 5.4 3    48 85
i 1 5.4 3    60 85
i 1 5.4 3    63 85
i 1 5.4 3    67 85
</CsScore>
</CsoundSynthesizer>
