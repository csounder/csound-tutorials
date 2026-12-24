<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// mcc-inharmonic-ten-modern.csd: Tune Every Partial Yourself
// Iain McCurdy. From The Csound Catalog: Iain McCurdy Collection. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// fltk interface code
// label                           | width | height | x | y

// switches                                              on | off | type | width | height | x | y | opcode | ins | starttim | dur
gFLTK_MIDI@global:k init 1        // fltk/midi

// value_display_boxes     width | height | x | y

// general_text_settings   isize, ifont, ialign, ired, igreen, iblue

// sliders                   min | max | exp | type | disp  | width | height | x  | y
gPartAmp1@global:k init 1 - 0.05  // 1, 0 to 1
gPartAmp2@global:k init 1 - 0.1   // 2, 0 to 1
gPartAmp3@global:k init 1 - 0.23  // 3, 0 to 1
gPartAmp4@global:k init 1 - 1     // 4, 0 to 1
gPartAmp5@global:k init 1 - 0.2   // 5, 0 to 1
gPartAmp6@global:k init 1 - 0.18  // 6, 0 to 1
gPartAmp7@global:k init 1 - 0.1   // 7, 0 to 1
gPartAmp8@global:k init 1 - 0.067 // 8, 0 to 1
gPartAmp9@global:k init 1 - 0.05  // 9, 0 to 1
gPartAmp10@global:k init 1 - 0.3  // 10, 0 to 1
// text boxes                 type | font | size | width | height | x | y

// sliders                   min | max  | exp | type | disp  | width | height | x | y
gfund@global:k init 437           // Fundemental (Hertz), 20 to 10000
gamp@global:k init 0.3            // Global Amplitude, 0 to 1
// value boxes         min | max | step | type | width | height | x  | y
gratio1@global:k init 272 / 437   // Ratio 1, .125 to 8
gratio2@global:k init 538 / 437   // Ratio 2, .125 to 8
gratio3@global:k init 874 / 437   // Ratio 3, .125 to 8
gratio4@global:k init 1281 / 437  // Ratio 4, .125 to 8
gratio5@global:k init 1755 / 437  // Ratio 5, .125 to 8
gratio6@global:k init 2264 / 437  // Ratio 6, .125 to 8
gratio7@global:k init 2813 / 437  // Ratio 7, .125 to 8
gratio8@global:k init 3389 / 437  // Ratio 8, .125 to 8
gratio9@global:k init 4822 / 437  // Ratio 9, .125 to 8
gratio10@global:k init 5255 / 437 // Ratio 10, .125 to 8
gampatt1@global:k init 0.003      // Attack 1, .0001 to 8
gampatt2@global:k init 0.003      // Attack 2, .0001 to 8
gampatt3@global:k init 0.003      // Attack 3, .0001 to 8
gampatt4@global:k init 0.003      // Attack 4, .0001 to 8
gampatt5@global:k init 0.003      // Attack 5, .0001 to 8
gampatt6@global:k init 0.003      // Attack 6, .0001 to 8
gampatt7@global:k init 0.003      // Attack 7, .0001 to 8
gampatt8@global:k init 0.003      // Attack 8, .0001 to 8
gampatt9@global:k init 0.003      // Attack 9, .0001 to 8
gampatt10@global:k init 0.003     // Attack 10, .0001 to 8
gampdec1@global:k init 4.5        // Decay 1, .001 to 30
gampdec2@global:k init 7.22       // Decay 2, .001 to 30
gampdec3@global:k init 9.26       // Decay 3, .001 to 30
gampdec4@global:k init 9.42       // Decay 4, .001 to 30
gampdec5@global:k init 8.7        // Decay 5, .001 to 30
gampdec6@global:k init 4.98       // Decay 6, .001 to 30
gampdec7@global:k init 4.5        // Decay 7, .001 to 30
gampdec8@global:k init 2.22       // Decay 8, .001 to 30
gampdec9@global:k init 2.42       // Decay 9, .001 to 30
gampdec10@global:k init 1.34      // Decay 10, .001 to 30
gamprel1@global:k init 0.3        // Release 1, .001 to 8
gamprel2@global:k init 0.4        // Release 2, .001 to 8
gamprel3@global:k init 0.5        // Release 3, .001 to 8
gamprel4@global:k init 0.32       // Release 4, .001 to 8
gamprel5@global:k init 0.25       // Release 5, .001 to 8
gamprel6@global:k init 0.1        // Release 6, .001 to 8
gamprel7@global:k init 0.04       // Release 7, .001 to 8
gamprel8@global:k init 0.02       // Release 8, .001 to 8
gamprel9@global:k init 0.01       // Release 9, .001 to 8
gamprel10@global:k init 0.005     // Release 10, .001 to 8
// set_initial_values  value         | handle

// instructions and info panel
// text boxes            type | font | size | width | height | x | y

// end of fltk interface code
gsine@global:i = ftgen(0, 0, 4096, 10, 1) // a sine wave
instr 1
  porttime:k = linseg:k(0, 0.01, 0.05) // portamento time ramps up quickly from zero
  MIDIActiveValue:i = 1           // if MIDI activated
  MIDIflag:i = (p4 > 0 ? 1 : 0)   // if fltk activated

  cps:i = (p4 > 0 ? cpsmidinn(p4) : 220) // read MIDI pitch values - this value can be mapped to grain density and/or pitch depending on the setting of the MIDI mapping switches
  vel:i = (p4 > 0 ? p5 / 127 : 1) // read note velocity. will be within the range 0 and 1
  if gFLTK_MIDI == 0 && MIDIflag == 0 then // sense fltk on/off switch & whether this is a MIDI note its status will be ignored
  turnoff                         // turn off this instrument immediately
  endif                           // end of this conditional branch
  if MIDIflag == 1 then           // if this is a MIDI activated note...
  fund:k = cps                    // map MIDI note value to WGUIDE1 frequency
  amp:k = gamp * vel
  else                            // otherwise...
  fund = portk(gfund, porttime)   // smooth variable changes with portk
  amp = gamp
  endif                           // end of this conditional branch
  // amplitude envelopes (with MIDI release segment)
  env1:a = expsegr:a(0.001, i(gampatt1), 1.001, i(gampdec1), 0.001, i(gamprel1), 0.001)
  env2:a = expsegr:a(0.001, i(gampatt2), 1.001, i(gampdec2), 0.001, i(gamprel2), 0.001)
  env3:a = expsegr:a(0.001, i(gampatt3), 1.001, i(gampdec3), 0.001, i(gamprel3), 0.001)
  env4:a = expsegr:a(0.001, i(gampatt4), 1.001, i(gampdec4), 0.001, i(gamprel4), 0.001)
  env5:a = expsegr:a(0.001, i(gampatt5), 1.001, i(gampdec5), 0.001, i(gamprel5), 0.001)
  env6:a = expsegr:a(0.001, i(gampatt6), 1.001, i(gampdec6), 0.001, i(gamprel6), 0.001)
  env7:a = expsegr:a(0.001, i(gampatt7), 1.001, i(gampdec7), 0.001, i(gamprel7), 0.001)
  env8:a = expsegr:a(0.001, i(gampatt8), 1.001, i(gampdec8), 0.001, i(gamprel8), 0.001)
  env9:a = expsegr:a(0.001, i(gampatt9), 1.001, i(gampdec9), 0.001, i(gamprel9), 0.001)
  env10:a = expsegr:a(0.001, i(gampatt10), 1.001, i(gampdec10), 0.001, i(gamprel10), 0.001)
  // separate oscillators create each of the partials (note that fltk vertical sliders are inverted to allow minimum values to be lowest on the screen)
  // output  opcode amplitude                         | frequency    | function_table
  part1:a = oscili:a(amp * (env1 - 0.001) * (1 - gPartAmp1), fund * gratio1, gsine)
  part2:a = oscili:a(amp * (env2 - 0.001) * (1 - gPartAmp2), fund * gratio2, gsine)
  part3:a = oscili:a(amp * (env3 - 0.001) * (1 - gPartAmp3), fund * gratio3, gsine)
  part4:a = oscili:a(amp * (env4 - 0.001) * (1 - gPartAmp4), fund * gratio4, gsine)
  part5:a = oscili:a(amp * (env5 - 0.001) * (1 - gPartAmp5), fund * gratio5, gsine)
  part6:a = oscili:a(amp * (env6 - 0.001) * (1 - gPartAmp6), fund * gratio6, gsine)
  part7:a = oscili:a(amp * (env7 - 0.001) * (1 - gPartAmp7), fund * gratio7, gsine)
  part8:a = oscili:a(amp * (env8 - 0.001) * (1 - gPartAmp8), fund * gratio8, gsine)
  part9:a = oscili:a(amp * (env9 - 0.001) * (1 - gPartAmp9), fund * gratio9, gsine)
  part10:a = oscili:a(amp * (env10 - 0.001) * (1 - gPartAmp10), fund * gratio10, gsine)
  // sum the 10 oscillators:
  mix:a = sum:a(part1, part2, part3, part4, part5, part6, part7, part8, part9, part10)
  outs mix, mix                   // send mixed signal to the outputs
endin
</CsInstruments>
<CsScore>
// a MIDI keyboard can play instrument 1: p4 = MIDI key, p5 = velocity
i 1 0 14 0 0
</CsScore>
</CsoundSynthesizer>
