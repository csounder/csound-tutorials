<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// mcc-thirty-harmonics-modern.csd: Thirty Harmonics with Vibrato
// Iain McCurdy. From The Csound Catalog: Iain McCurdy Collection. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// fltk interface code
// label                 | width | height | x | y

// switches                                               on | off | type | width | height | x | y | opcode | ins | starttim | dur p4 p5 p6 p7 p8 p9 p10 p11 p12 p13 p14 p15 p16 p17 p18 p19 p20 p21 p22 p23 p24 p25 p26 p27 p28 p29 p30 p31 p32 p33
gFLTK_MIDI@global:k init 1          // On (FLTK) / Off (MIDI)
gviolin@global:k init 0             // Violin
gtrumpet@global:k init 0            // Trumpet
gclarinet@global:k init 0           // Clarinet
gkbuzz@global:k init 0              // Buzz
gflat@global:k init 0               // Flat
// value_display_boxes     width | height | x | y

// general_text_settings   isize, ifont, ialign, ired, igreen, iblue

// sliders                   min | max | exp | type | disp  | width | height | x    | y
gPartAmp1@global:k init 1 - 0.55    // 1, 0 to 1
gPartAmp2@global:k init 1 - 0.55    // 2, 0 to 1
gPartAmp3@global:k init 1 - 0.9     // 3, 0 to 1
gPartAmp4@global:k init 1 - 0.45    // 4, 0 to 1
gPartAmp5@global:k init 1 - 0.5     // 5, 0 to 1
gPartAmp6@global:k init 1 - 0.5     // 6, 0 to 1
gPartAmp7@global:k init 1 - 0.8     // 7, 0 to 1
gPartAmp8@global:k init 1 - 0.3     // 8, 0 to 1
gPartAmp9@global:k init 1 - 0.3     // 9, 0 to 1
gPartAmp10@global:k init 1 - 0.3    // 10, 0 to 1
gPartAmp11@global:k init 1 - 0.07   // 11, 0 to 1
gPartAmp12@global:k init 1 - 0.06   // 12, 0 to 1
gPartAmp13@global:k init 1 - 0.26   // 13, 0 to 1
gPartAmp14@global:k init 1 - 0.16   // 14, 0 to 1
gPartAmp15@global:k init 1 - 0.05   // 15, 0 to 1
gPartAmp16@global:k init 1 - 0.05   // 16, 0 to 1
gPartAmp17@global:k init 1 - 0.05   // 17, 0 to 1
gPartAmp18@global:k init 1 - 0.05   // 18, 0 to 1
gPartAmp19@global:k init 1 - 0.05   // 19, 0 to 1
gPartAmp20@global:k init 1 - 0.05   // 20, 0 to 1
gPartAmp21@global:k init 1 - 0.05   // 21, 0 to 1
gPartAmp22@global:k init 1 - 0.04   // 22, 0 to 1
gPartAmp23@global:k init 1 - 0.04   // 23, 0 to 1
gPartAmp24@global:k init 1 - 0.04   // 24, 0 to 1
gPartAmp25@global:k init 1 - 0.023  // 25, 0 to 1
gPartAmp26@global:k init 1 - 0.04   // 26, 0 to 1
gPartAmp27@global:k init 1 - 0.015  // 27, 0 to 1
gPartAmp28@global:k init 1 - 0.01   // 28, 0 to 1
gPartAmp29@global:k init 1 - 0.009  // 29, 0 to 1
gPartAmp30@global:k init 1 - 0.008  // 30, 0 to 1
// general_text_settings   size | font | align | red | green | blue
// text boxes                 type | font | size | width | height | x | y

// sliders                   min | max  | exp | type | disp  | width | height | x  | y
gfund@global:k init 440             // Fundemental (Hertz), 20 to 10000
gamp@global:k init 0.1              // Global amplitude, 0 to 1
// widget group         width | height | x | y | border
// value_display_boxes     width | height | x | y

// knobs        min  | max | exp | type | disp    | width |  x | y
gampatt@global:k init 0.075         // Amplitude envelope: Attack, .001 to 8
gampattlev@global:k init 1          // Amplitude envelope: Attack level, 0 to 1
gampdec@global:k init 0.231         // Amplitude envelope: Decay, 0 to 15
gampdeclev@global:k init 0.31       // Amplitude envelope: Decay level, 0 to 1
gampdec2@global:k init 1.007        // Amplitude envelope: Decay 2, 0 to 15
gampslev@global:k init 0.632        // Amplitude envelope: Sustain, 0 to 1
gamprel@global:k init 0.1           // Amplitude envelope: Release, 0 to 15
// set_initial_values  value         | handle

// widget group    width | height | x | y | border
// value_display_boxes     width | height | x | y

// knobs         min  | max | exp | type | disp    | width |  x | y
gmodrate@global:k init 4.2          // Modulation: Rate, .001 to 20
gvibdep@global:k init 0.004         // Modulation: Vibrato depth, 0 to .1
gtremdep@global:k init 0.17         // Modulation: Tremolo depth, 0 to .5
gmoddel@global:k init 0.5           // Modulation: Delay time, 0 to 3
gmodrise@global:k init 0.87         // Modulation: Rise time, 0 to 5
// set_initial_values  value         | handle

// set_initial_values  value         | handle

// instructions and info panel

// text boxes            type | font | size | width | height | x | y

// end of fltk interface code
gsine@global:i = ftgen(0, 0, 4096, 10, 1) // a sine wave
instr 1                             // synthesis instrument (fltk anf MIDI)
  porttime:k = linseg:k(0, 0.01, 0.05) // portamento time ramps up quickly from zero
  MIDIActiveValue:i = 1             // if MIDI activated
  MIDIflag:i = (p4 > 0 ? 1 : 0)     // if fltk activated

  cps:i = (p4 > 0 ? cpsmidinn(p4) : 220) // read MIDI pitch values - this value can be mapped to grain density and/or pitch depending on the setting of the MIDI mapping switches
  vel:i = (p4 > 0 ? p5 / 127 : 1)   // read note velocity. will be within the range 0 and 1
  bend:k = pchbend:k(0, 2)          // PITCH BEND VARIABLE (IN oct FORMAT)
  if gFLTK_MIDI == 0 && MIDIflag == 0 then // sense fltk on/off switch & whether this is a MIDI note its status will be ignored
  turnoff                           // turn off this instrument immediately
  endif                             // end of this conditional branch
  if MIDIflag == 1 then             // if this is a MIDI activated note...
  fund:k = cps * semitone(bend)     // map MIDI note value to WGUIDE1 frequency
  amp:k = gamp * vel
  else                              // otherwise...
  fund = portk(gfund, porttime)     // smooth variable changes with portk
  amp = portk(gamp, porttime)       // apply portamento smoothing
  endif                             // end of this conditional branch
  // amplitude envelope (with MIDI release segment)
  env:a = linsegr:a(0, i(gampatt), i(gampattlev), i(gampdec), i(gampdeclev), i(gampdec2), i(gampslev), i(gamprel), 0)
  // amplitude modulation (tremolo) and vibrato
  gTremPhase@global:k = 0.5         // phase of the tremolo LFO waveform (in radians) with respect to the phase of the vibrato waveform which is at zero radians (n.b. .5 radians=180 degrees)
  modenv:k = linseg:k(0, i(gmoddel), 0, i(gmodrise), 1, (1), 1) // envelope which allows the modulation functions to rise gradually after the note has begun
  vib:k = oscili:k(gvibdep * modenv, gmodrate, gsine) // vibrato LFO
  vib = vib + 1                     // vibrato function oscillates about 1
  trem:k = oscili:k(gtremdep * modenv, gmodrate, gsine, i(gTremPhase)) // tremolo LFO
  trem = 1 - (trem + gtremdep)      // tremolo oscillates down from a maximum value of 1
  fund = fund * vib                 // apply vibrato modulation to the fundemental (which will in turn be passed on to each of the partials)
  amp = amp * trem                  // apply tremolo modulation to the amplitude variable that will be applied to each of the partials
  // separate oscillators create each of the partials
  // output  opcode amplitude     | frequency | function_table
  part1:a = oscili:a(amp * (1 - gPartAmp1), fund, gsine)
  part2:a = oscili:a(amp * (1 - gPartAmp2), fund + (fund), gsine)
  part3:a = oscili:a(amp * (1 - gPartAmp3), fund + (fund * 2), gsine)
  part4:a = oscili:a(amp * (1 - gPartAmp4), fund + (fund * 3), gsine)
  part5:a = oscili:a(amp * (1 - gPartAmp5), fund + (fund * 4), gsine)
  part6:a = oscili:a(amp * (1 - gPartAmp6), fund + (fund * 5), gsine)
  part7:a = oscili:a(amp * (1 - gPartAmp7), fund + (fund * 6), gsine)
  part8:a = oscili:a(amp * (1 - gPartAmp8), fund + (fund * 7), gsine)
  part9:a = oscili:a(amp * (1 - gPartAmp9), fund + (fund * 8), gsine)
  part10:a = oscili:a(amp * (1 - gPartAmp10), fund + (fund * 9), gsine)
  part11:a = oscili:a(amp * (1 - gPartAmp11), fund + (fund * 10), gsine)
  part12:a = oscili:a(amp * (1 - gPartAmp12), fund + (fund * 11), gsine)
  part13:a = oscili:a(amp * (1 - gPartAmp13), fund + (fund * 12), gsine)
  part14:a = oscili:a(amp * (1 - gPartAmp14), fund + (fund * 13), gsine)
  part15:a = oscili:a(amp * (1 - gPartAmp15), fund + (fund * 14), gsine)
  part16:a = oscili:a(amp * (1 - gPartAmp16), fund + (fund * 15), gsine)
  part17:a = oscili:a(amp * (1 - gPartAmp17), fund + (fund * 16), gsine)
  part18:a = oscili:a(amp * (1 - gPartAmp18), fund + (fund * 17), gsine)
  part19:a = oscili:a(amp * (1 - gPartAmp19), fund + (fund * 18), gsine)
  part20:a = oscili:a(amp * (1 - gPartAmp20), fund + (fund * 19), gsine)
  part21:a = oscili:a(amp * (1 - gPartAmp21), fund + (fund * 20), gsine)
  part22:a = oscili:a(amp * (1 - gPartAmp22), fund + (fund * 21), gsine)
  part23:a = oscili:a(amp * (1 - gPartAmp23), fund + (fund * 22), gsine)
  part24:a = oscili:a(amp * (1 - gPartAmp24), fund + (fund * 23), gsine)
  part25:a = oscili:a(amp * (1 - gPartAmp25), fund + (fund * 24), gsine)
  part26:a = oscili:a(amp * (1 - gPartAmp26), fund + (fund * 25), gsine)
  part27:a = oscili:a(amp * (1 - gPartAmp27), fund + (fund * 26), gsine)
  part28:a = oscili:a(amp * (1 - gPartAmp28), fund + (fund * 27), gsine)
  part29:a = oscili:a(amp * (1 - gPartAmp29), fund + (fund * 28), gsine)
  part30:a = oscili:a(amp * (1 - gPartAmp30), fund + (fund * 29), gsine)
  // sum the 30 oscillators:
  mix:a = sum:a(part1, part2, part3, part4, part5, part6, part7, part8, part9, part10, part11, part12, part13, part14, part15, part16, part17, part18, part19, part20, part21, part22, part23, part24, part25, part26, part27, part28, part29, part30)
  outs (mix * env) * 2.7, (mix * env) * 2.7 // send mixed signal toathe outputs and apply the amplitude envelope
endin

instr 3                             // presets
  // opcode  trigger | value | destination_handle

endin
</CsInstruments>
<CsScore>
// a MIDI keyboard can play instrument 1: p4 = MIDI key, p5 = velocity
i 1 0 14 0 0
</CsScore>
</CsoundSynthesizer>
