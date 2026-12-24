<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// mcc-ten-harmonics-modern.csd: Ten Harmonics, Ten Sliders
// Iain McCurdy. From The Csound Catalog: Iain McCurdy Collection. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// fltk interface code

// label                 | width | height | x | y

// switches                                                on | off | type | width | height | x  | y | opcode | ins | starttim | dur p4 p5 p6 p7 p8 p9 p10 p11 p12 p13 p14 p15 p16 p17 p18 p19 p20 p21 p22 p23 p24 p25 p26 p27 p28 p29 p30 p31 p32 p33
gFLTK_MIDI@global:k init 1                                // on (fltk) / off (MIDI)

gReset@global:k init 0                                    // Reset

// value_display_boxes    width | height | x | y

// sliders                     min | max | exp | type | disp  | width | height | x   | y
gPartAmp1@global:k init 1 - 0.55                          // 1, 0 to 1
gPartAmp2@global:k init 1 - 0.55                          // 2, 0 to 1
gPartAmp3@global:k init 1 - 0.9                           // 3, 0 to 1
gPartAmp4@global:k init 1 - 0.45                          // 4, 0 to 1
gPartAmp5@global:k init 1 - 0.5                           // 5, 0 to 1
gPartAmp6@global:k init 1 - 0.5                           // 6, 0 to 1
gPartAmp7@global:k init 1 - 0.8                           // 7, 0 to 1
gPartAmp8@global:k init 1 - 0.3                           // 8, 0 to 1
gPartAmp9@global:k init 1 - 0.3                           // 9, 0 to 1
gPartAmp10@global:k init 1 - 0.3                          // 10, 0 to 1
gfund@global:k init 440                                   // Fundemental (Hertz), 20 to 10000
gamp@global:k init 0.05                                   // Global Amplitude, 0 to 1
gwarp@global:k init 1                                     // Warp Partial Spacings, 0 to 2
grnd@global:k init 0                                      // Partial Spacings Random Factor, 0 to 1

// text boxes                 type | font | size | width | height | x | y

// set_initial_values  value         | handle

// instructions and info panel

// text boxes            type | font | size | width | height | x | y

// end of fltk interface code

gsine@global:i = ftgen(0, 0, 4096, 10, 1)                 // a sine wave

instr 2                                                   // partial spacings random factors (always on)
  rnd1:i = gauss:i(1)                                     // random factors
  rnd2:i = gauss:i(1)                                     // random factors
  rnd3:i = gauss:i(1)                                     // random factors
  rnd4:i = gauss:i(1)                                     // random factors
  rnd5:i = gauss:i(1)                                     // random factors
  rnd6:i = gauss:i(1)                                     // random factors
  rnd7:i = gauss:i(1)                                     // random factors
  rnd8:i = gauss:i(1)                                     // random factors
  rnd9:i = gauss:i(1)                                     // random factors
  rnd10:i = gauss:i(1)                                    // random factors

  grnd1@global:k = 1 + (rnd1 * grnd)
  grnd2@global:k = 1 + (rnd2 * grnd)
  grnd3@global:k = 1 + (rnd3 * grnd)
  grnd4@global:k = 1 + (rnd4 * grnd)
  grnd5@global:k = 1 + (rnd5 * grnd)
  grnd6@global:k = 1 + (rnd6 * grnd)
  grnd7@global:k = 1 + (rnd7 * grnd)
  grnd8@global:k = 1 + (rnd8 * grnd)
  grnd9@global:k = 1 + (rnd9 * grnd)
  grnd10@global:k = 1 + (rnd10 * grnd)
endin

instr 1                                                   // synthesis instrument (fltk and MIDI)
  porttime:k = linseg:k(0, 0.01, 0.05)                    // portamento time ramps up quickly from zero
  MIDIActiveValue:i = 1                                   // if MIDI activated
  MIDIflag:i = (p4 > 0 ? 1 : 0)                           // if fltk activated

  cps:i = (p4 > 0 ? cpsmidinn(p4) : 220)                  // read MIDI pitch values - this value can be mapped to grain density and/or pitch depending on the setting of the MIDI mapping switches
  vel:i = (p4 > 0 ? p5 / 127 : 1)                         // read note velocity. will be within the range 0 and 1
  bend:k = pchbend:k(0, 2)                                // PITCH BEND VARIABLE (IN oct FORMAT)

  if gFLTK_MIDI == 0 && MIDIflag == 0 then                // sense fltk on/off switch & whether this is a MIDI note its status will be ignored
  turnoff                                                 // turn off this instrument immediately
  endif                                                   // end of this conditional branch

  if MIDIflag == 1 then                                   // if this is a MIDI activated note...
  fund:k = cps * semitone(bend)                           // map MIDI note value to WGUIDE1 frequency
  amp:k = gamp * vel
  else                                                    // otherwise...
  fund = portk(gfund, porttime)                           // smooth variable changes with portk
  amp = portk(gamp, porttime)                             // apply portamento smoothing
  endif                                                   // end of this conditional branch

  // separate oscillators create each of the partials. each partial follows the harmonic series
  // output  opcode amplitude             | frequency                      | function_table
  part1:a = oscili:a(amp * (1 - gPartAmp1), fund * grnd1, gsine) // fundemental
  part2:a = oscili:a(amp * (1 - gPartAmp2), (fund + (fund * gwarp)) * grnd2, gsine) // 1st harmonic
  part3:a = oscili:a(amp * (1 - gPartAmp3), (fund + (fund * 2 * gwarp)) * grnd3, gsine) // 2nd harmonic
  part4:a = oscili:a(amp * (1 - gPartAmp4), (fund + (fund * 3 * gwarp)) * grnd4, gsine) // 3rd harmonic
  part5:a = oscili:a(amp * (1 - gPartAmp5), (fund + (fund * 4 * gwarp)) * grnd5, gsine) // 4th harmonic
  part6:a = oscili:a(amp * (1 - gPartAmp6), (fund + (fund * 5 * gwarp)) * grnd6, gsine) // 5th harmonic
  part7:a = oscili:a(amp * (1 - gPartAmp7), (fund + (fund * 6 * gwarp)) * grnd7, gsine) // 6th harmonic
  part8:a = oscili:a(amp * (1 - gPartAmp8), (fund + (fund * 7 * gwarp)) * grnd8, gsine) // 7th harmonic
  part9:a = oscili:a(amp * (1 - gPartAmp9), (fund + (fund * 8 * gwarp)) * grnd9, gsine) // 8th harmonic
  part10:a = oscili:a(amp * (1 - gPartAmp10), (fund + (fund * 9 * gwarp)) * grnd10, gsine) // 9th harmonic

  // sum the 10 oscillators:
  mix:a = sum:a(part1, part2, part3, part4, part5, part6, part7, part8, part9, part10)
  env:a = linsegr:a(0, 0.01, 1, 0.1, 0)                   // create an amplitude envelope with 'anti click' attack and a release segment
  outs (mix * env) * 4.4, (mix * env) * 4.4               // send mixed signal multiplied by the amplitude envelope to the outputs
endin

instr 4                                                   // set warp slider to '1'

endin
</CsInstruments>
<CsScore>
i 2 0 36  // PARTIAL SPACINGS RANDOM FACTORS INSTRUMENTS PLAYS A NOTE FOR 1 HOUR (AND KEEPS PERFORMANCE GOING)
// a MIDI keyboard can play instrument 1: p4 = MIDI key, p5 = velocity
i 1 0 14 0 0
</CsScore>
</CsoundSynthesizer>
