<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// mcc-tuning-compare-modern.csd: Equal, Just, Pythagorean
// Iain McCurdy. From The Csound Catalog: Iain McCurdy Collection. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// fltk interface code

// label | width | height | x | y

// text boxes      type | font | size | width | height | x |  y

// FLlabel isize, ifont, ialign, ired, igreen, iblue

width:i = 80
height:i = 50
type:i = 22
ix:i = 50
iy:i = 0
dur:i = 3600

// switches                                 on | off | type  |  width | height | x |    y          | opcode | ins | starttim | dur   |  p4

// FLlabel isize, ifont, ialign, ired, igreen, iblue

gk1@global:k init 0                             // Partial strengths: C
gk2@global:k init 0                             // Partial strengths: C 2
gk3@global:k init 0                             // C
ix = ix + width

// FLlabel isize, ifont, ialign, ired, igreen, iblue

gk4@global:k init 0
gk5@global:k init 0
gk6@global:k init 0

// FLlabel isize, ifont, ialign, ired, igreen, iblue

ix = ix + width
gk7@global:k init 0                             // Partial strengths: D
gk8@global:k init 0                             // Partial strengths: D 9/8
gk9@global:k init 0                             // D 9/8
ix = ix + width

// FLlabel isize, ifont, ialign, ired, igreen, iblue

gk10@global:k init 0
gk11@global:k init 0
gk12@global:k init 0
ix = ix + width

// FLlabel isize, ifont, ialign, ired, igreen, iblue

gk13@global:k init 0                            // Partial strengths: E
gk14@global:k init 0                            // Partial strengths: E 5/4
gk15@global:k init 0                            // E 81/64
ix = ix + width
gk16@global:k init 0                            // Partial strengths: F
gk17@global:k init 0                            // Partial strengths: F 4/3
gk18@global:k init 0                            // F 4/3
ix = ix + width

// FLlabel isize, ifont, ialign, ired, igreen, iblue

gk19@global:k init 0
gk20@global:k init 0
gk21@global:k init 0
ix = ix + width

// FLlabel isize, ifont, ialign, ired, igreen, iblue

gk22@global:k init 0                            // Partial strengths: G
gk23@global:k init 0                            // Partial strengths: G 3/2
gk24@global:k init 0                            // G 3/2
ix = ix + width

// FLlabel isize, ifont, ialign, ired, igreen, iblue

gk25@global:k init 0
gk26@global:k init 0
gk27@global:k init 0
ix = ix + width

// FLlabel isize, ifont, ialign, ired, igreen, iblue

gk28@global:k init 0                            // Partial strengths: A
gk29@global:k init 0                            // Partial strengths: A 5/3
gk30@global:k init 0                            // A 27/16
ix = ix + width

// FLlabel isize, ifont, ialign, ired, igreen, iblue

gk31@global:k init 0
gk32@global:k init 0
gk33@global:k init 0
ix = ix + width

// FLlabel isize, ifont, ialign, ired, igreen, iblue

gk34@global:k init 0                            // Partial strengths: B
gk35@global:k init 0                            // Partial strengths: B 15/8
gk36@global:k init 0                            // B 243/128
ix = ix + width
gk37@global:k init 0                            // Partial strengths: C 3
gk38@global:k init 0                            // Partial strengths: C 4
gk39@global:k init 0                            // C 2

// borders    itype, ifont, isize, iwidth, iheight, ix, iy

// general_text_settings   size | font |  align | red | green | blue

// button banks    type | numx | numy | width | height | x | y | opcode | ins | starttim | dur
gmode@global:k init 0

// general_text_settings   size | font |  align | red | green | blue

// text boxes      type | font | size | width | height | x |  y

// partial strength sliders

// borders    itype, ifont, isize, iwidth, iheight, ix, iy

// text boxes      type | font | size | width | height | x |  y

height = 60
width = 25
ix = 200
iy = 185
type = 24

gamp1@global:k init 1 / 1

ix = ix + width
gamp2@global:k init 1 / 2

ix = ix + width
gamp3@global:k init 1 / 3

ix = ix + width
gamp4@global:k init 1 / 4

ix = ix + width
gamp5@global:k init 1 / 5

ix = ix + width
gamp6@global:k init 1 / 6

ix = ix + width
gamp7@global:k init 1 / 7

ix = ix + width
gamp8@global:k init 1 / 8

ix = ix + width
gamp9@global:k init 1 / 9

ix = ix + width
gamp10@global:k init 1 / 10

ix = ix + width
gamp11@global:k init 1 / 11

ix = ix + width
gamp12@global:k init 1 / 12

ix = ix + width
gamp13@global:k init 1 / 13

ix = ix + width
gamp14@global:k init 1 / 14

ix = ix + width
gamp15@global:k init 1 / 15

ix = ix + width
gamp16@global:k init 1 / 16

ix = ix + width

// sliders       min  |   max | exp | type | disp | width | height | x | y
gGlobAmp@global:k init 0.7                      // Global amplitude, 0 to 1

// instructions and info panel

// text boxes                                                                            type | font | size | width | height | x | y

// ih    FLbox   "",  1,      5,     14,   1100,    20,     5,  40

// end of fltk interface code

gsine@global:i = ftgen(0, 0, 4096, 10, 1)       // a sine wave
// fn_num | init_time | size | gen_routine | num_grades | repeat | base_freq | base_key_midi | tuning_ratios:-0-|----1----|---2----|----3----|----4----|----5----|----6----|----7----|----8----|----9----|----10----|---11----|-12-|
gjust@global:i = ftgen(0, 0, 64, -2, 12, 2, 261.626, 60, 1, 16 / 15, 9 / 8, 6 / 5, 5 / 4, 4 / 3, 45 / 32, 3 / 2, 8 / 5, 5 / 3, 9 / 5, 15 / 8, 2) // ratios for just intonation
gpyth@global:i = ftgen(0, 0, 64, -2, 12, 2, 261.626, 60, 1, 256 / 243, 9 / 8, 32 / 27, 81 / 64, 4 / 3, 729 / 512, 3 / 2, 128 / 81, 27 / 16, 16 / 9, 243 / 128, 2) // ratios for pythagorean tuning

instr 1                                         // MIDI activated instrument
  cpsET:i = cpsmidinn(p4)                       // note pitch in cycles per second (equally tempered)
  cpsJI:i = cpstuni(p4, gjust)                  // note pitch in cycles per second (just intonation)
  cpsPy:i = cpstuni(p4, gpyth)                  // note pitch in cycles per second (pythagorean)
  if gmode == 0 then                            // if 'equal temperament' MIDI mode has been chosed...
  cps:k = cpsET                                 // kcps TAKES EQUALLY TEMPERED PITCH VALUE
  elseif gmode == 1 then                        // if 'just intonation' MIDI mode has been chosed...
  cps = cpsJI                                   // kcps TAKES JUST INTONATION PITCH VALUE
  elseif gmode == 2 then                        // if 'pythagorean' MIDI mode has been chosed...
  cps = cpsPy                                   // kcps TAKES PYTHAGOREAN PITCH VALUE
  endif                                         // end of conditional branching
  iporttime:i = 0.01                            // portamento time
  kporttime:k = linseg:k(0, iporttime, 1, 1, 1) // create a ramping up function for portamento time
  amp1:k = portk(gamp1, kporttime)              // apply portamento smoothing to slider variable
  amp2:k = portk(gamp2, kporttime)              // apply portamento smoothing to slider variable
  amp3:k = portk(gamp3, kporttime)              // apply portamento smoothing to slider variable
  amp4:k = portk(gamp4, kporttime)              // apply portamento smoothing to slider variable
  amp5:k = portk(gamp5, kporttime)              // apply portamento smoothing to slider variable
  amp6:k = portk(gamp6, kporttime)              // apply portamento smoothing to slider variable
  amp7:k = portk(gamp7, kporttime)              // apply portamento smoothing to slider variable
  amp8:k = portk(gamp8, kporttime)              // apply portamento smoothing to slider variable
  amp9:k = portk(gamp9, kporttime)              // apply portamento smoothing to slider variable
  amp10:k = portk(gamp10, kporttime)            // apply portamento smoothing to slider variable
  amp11:k = portk(gamp11, kporttime)            // apply portamento smoothing to slider variable
  amp12:k = portk(gamp12, kporttime)            // apply portamento smoothing to slider variable
  amp13:k = portk(gamp13, kporttime)            // apply portamento smoothing to slider variable
  amp14:k = portk(gamp14, kporttime)            // apply portamento smoothing to slider variable
  amp15:k = portk(gamp15, kporttime)            // apply portamento smoothing to slider variable
  amp16:k = portk(gamp16, kporttime)            // apply portamento smoothing to slider variable

  a1:a = oscili:a(1 - amp1, cps, gsine)         // create oscillator for partial of additive synthesis tone
  a2:a = oscili:a(1 - amp2, cps * 2, gsine)     // create oscillator for partial of additive synthesis tone
  a3:a = oscili:a(1 - amp3, cps * 3, gsine)     // create oscillator for partial of additive synthesis tone
  a4:a = oscili:a(1 - amp4, cps * 4, gsine)     // create oscillator for partial of additive synthesis tone
  a5:a = oscili:a(1 - amp5, cps * 5, gsine)     // create oscillator for partial of additive synthesis tone
  a6:a = oscili:a(1 - amp6, cps * 6, gsine)     // create oscillator for partial of additive synthesis tone
  a7:a = oscili:a(1 - amp7, cps * 7, gsine)     // create oscillator for partial of additive synthesis tone
  a8:a = oscili:a(1 - amp8, cps * 8, gsine)     // create oscillator for partial of additive synthesis tone
  a9:a = oscili:a(1 - amp9, cps * 9, gsine)     // create oscillator for partial of additive synthesis tone
  a10:a = oscili:a(1 - amp10, cps * 10, gsine)  // create oscillator for partial of additive synthesis tone
  a11:a = oscili:a(1 - amp11, cps * 11, gsine)  // create oscillator for partial of additive synthesis tone
  a12:a = oscili:a(1 - amp12, cps * 12, gsine)  // create oscillator for partial of additive synthesis tone
  a13:a = oscili:a(1 - amp13, cps * 13, gsine)  // create oscillator for partial of additive synthesis tone
  a14:a = oscili:a(1 - amp14, cps * 14, gsine)  // create oscillator for partial of additive synthesis tone
  a15:a = oscili:a(1 - amp15, cps * 15, gsine)  // create oscillator for partial of additive synthesis tone
  a16:a = oscili:a(1 - amp16, cps * 16, gsine)  // create oscillator for partial of additive synthesis tone
  sig:a = sum:a(a1, a2, a3, a4, a5, a6, a7, a8, a9, a10, a11, a12, a13, a14, a15, a16) // sum (mix) all partials
  env:a = expsegr:a(0.01, 0.001, 1, 0.05, 0.001) // create an amplitude envelope with a release segment
  sig = (sig * env * gGlobAmp) / 16             // scale audio signal using global amplitude slider variable, amplitude envelope and according to the number of partials present

  outs sig, sig                                 // send audio to outputs
endin

// create a macro for fltk instrument to reduce code repetition
// this macro will take two input arguments for instrument number and a counter that will relate to the names of the variables output by fltk buttons

// execute macro for each fltk button
instr 101
  if gk1=0 then
  turnoff
  endif
  cps:i = cpsoct(8) * p4

  iporttime:i = 0.01
  kporttime:k = linseg:k(0, iporttime, iporttime, 1, iporttime)
  amp1:k = portk(gamp1, kporttime)
  amp2:k = portk(gamp2, kporttime)
  amp3:k = portk(gamp3, kporttime)
  amp4:k = portk(gamp4, kporttime)
  amp5:k = portk(gamp5, kporttime)
  amp6:k = portk(gamp6, kporttime)
  amp7:k = portk(gamp7, kporttime)
  amp8:k = portk(gamp8, kporttime)
  amp9:k = portk(gamp9, kporttime)
  amp10:k = portk(gamp10, kporttime)
  amp11:k = portk(gamp11, kporttime)
  amp12:k = portk(gamp12, kporttime)
  amp13:k = portk(gamp13, kporttime)
  amp14:k = portk(gamp14, kporttime)
  amp15:k = portk(gamp15, kporttime)
  amp16:k = portk(gamp16, kporttime)

  a1:a = oscili:a(1 - amp1, cps, gsine)
  a2:a = oscili:a(1 - amp2, cps * 2, gsine)
  a3:a = oscili:a(1 - amp3, cps * 3, gsine)
  a4:a = oscili:a(1 - amp4, cps * 4, gsine)
  a5:a = oscili:a(1 - amp5, cps * 5, gsine)
  a6:a = oscili:a(1 - amp6, cps * 6, gsine)
  a7:a = oscili:a(1 - amp7, cps * 7, gsine)
  a8:a = oscili:a(1 - amp8, cps * 8, gsine)
  a9:a = oscili:a(1 - amp9, cps * 9, gsine)
  a10:a = oscili:a(1 - amp10, cps * 10, gsine)
  a11:a = oscili:a(1 - amp11, cps * 11, gsine)
  a12:a = oscili:a(1 - amp12, cps * 12, gsine)
  a13:a = oscili:a(1 - amp13, cps * 13, gsine)
  a14:a = oscili:a(1 - amp14, cps * 14, gsine)
  a15:a = oscili:a(1 - amp15, cps * 15, gsine)
  a16:a = oscili:a(1 - amp16, cps * 16, gsine)
  sig:a = sum:a(a1, a2, a3, a4, a5, a6, a7, a8, a9, a10, a11, a12, a13, a14, a15, a16)
  env:a = expsegr:a(0.01, 0.001, 1, 0.05, 0.001)
  sig = (sig * env * gGlobAmp) / 16

  outs sig, sig
endin

instr 102
  if gk2=0 then
  turnoff
  endif
  cps:i = cpsoct(8) * p4

  iporttime:i = 0.01
  kporttime:k = linseg:k(0, iporttime, iporttime, 1, iporttime)
  amp1:k = portk(gamp1, kporttime)
  amp2:k = portk(gamp2, kporttime)
  amp3:k = portk(gamp3, kporttime)
  amp4:k = portk(gamp4, kporttime)
  amp5:k = portk(gamp5, kporttime)
  amp6:k = portk(gamp6, kporttime)
  amp7:k = portk(gamp7, kporttime)
  amp8:k = portk(gamp8, kporttime)
  amp9:k = portk(gamp9, kporttime)
  amp10:k = portk(gamp10, kporttime)
  amp11:k = portk(gamp11, kporttime)
  amp12:k = portk(gamp12, kporttime)
  amp13:k = portk(gamp13, kporttime)
  amp14:k = portk(gamp14, kporttime)
  amp15:k = portk(gamp15, kporttime)
  amp16:k = portk(gamp16, kporttime)

  a1:a = oscili:a(1 - amp1, cps, gsine)
  a2:a = oscili:a(1 - amp2, cps * 2, gsine)
  a3:a = oscili:a(1 - amp3, cps * 3, gsine)
  a4:a = oscili:a(1 - amp4, cps * 4, gsine)
  a5:a = oscili:a(1 - amp5, cps * 5, gsine)
  a6:a = oscili:a(1 - amp6, cps * 6, gsine)
  a7:a = oscili:a(1 - amp7, cps * 7, gsine)
  a8:a = oscili:a(1 - amp8, cps * 8, gsine)
  a9:a = oscili:a(1 - amp9, cps * 9, gsine)
  a10:a = oscili:a(1 - amp10, cps * 10, gsine)
  a11:a = oscili:a(1 - amp11, cps * 11, gsine)
  a12:a = oscili:a(1 - amp12, cps * 12, gsine)
  a13:a = oscili:a(1 - amp13, cps * 13, gsine)
  a14:a = oscili:a(1 - amp14, cps * 14, gsine)
  a15:a = oscili:a(1 - amp15, cps * 15, gsine)
  a16:a = oscili:a(1 - amp16, cps * 16, gsine)
  sig:a = sum:a(a1, a2, a3, a4, a5, a6, a7, a8, a9, a10, a11, a12, a13, a14, a15, a16)
  env:a = expsegr:a(0.01, 0.001, 1, 0.05, 0.001)
  sig = (sig * env * gGlobAmp) / 16

  outs sig, sig
endin

instr 103
  if gk3=0 then
  turnoff
  endif
  cps:i = cpsoct(8) * p4

  iporttime:i = 0.01
  kporttime:k = linseg:k(0, iporttime, iporttime, 1, iporttime)
  amp1:k = portk(gamp1, kporttime)
  amp2:k = portk(gamp2, kporttime)
  amp3:k = portk(gamp3, kporttime)
  amp4:k = portk(gamp4, kporttime)
  amp5:k = portk(gamp5, kporttime)
  amp6:k = portk(gamp6, kporttime)
  amp7:k = portk(gamp7, kporttime)
  amp8:k = portk(gamp8, kporttime)
  amp9:k = portk(gamp9, kporttime)
  amp10:k = portk(gamp10, kporttime)
  amp11:k = portk(gamp11, kporttime)
  amp12:k = portk(gamp12, kporttime)
  amp13:k = portk(gamp13, kporttime)
  amp14:k = portk(gamp14, kporttime)
  amp15:k = portk(gamp15, kporttime)
  amp16:k = portk(gamp16, kporttime)

  a1:a = oscili:a(1 - amp1, cps, gsine)
  a2:a = oscili:a(1 - amp2, cps * 2, gsine)
  a3:a = oscili:a(1 - amp3, cps * 3, gsine)
  a4:a = oscili:a(1 - amp4, cps * 4, gsine)
  a5:a = oscili:a(1 - amp5, cps * 5, gsine)
  a6:a = oscili:a(1 - amp6, cps * 6, gsine)
  a7:a = oscili:a(1 - amp7, cps * 7, gsine)
  a8:a = oscili:a(1 - amp8, cps * 8, gsine)
  a9:a = oscili:a(1 - amp9, cps * 9, gsine)
  a10:a = oscili:a(1 - amp10, cps * 10, gsine)
  a11:a = oscili:a(1 - amp11, cps * 11, gsine)
  a12:a = oscili:a(1 - amp12, cps * 12, gsine)
  a13:a = oscili:a(1 - amp13, cps * 13, gsine)
  a14:a = oscili:a(1 - amp14, cps * 14, gsine)
  a15:a = oscili:a(1 - amp15, cps * 15, gsine)
  a16:a = oscili:a(1 - amp16, cps * 16, gsine)
  sig:a = sum:a(a1, a2, a3, a4, a5, a6, a7, a8, a9, a10, a11, a12, a13, a14, a15, a16)
  env:a = expsegr:a(0.01, 0.001, 1, 0.05, 0.001)
  sig = (sig * env * gGlobAmp) / 16

  outs sig, sig
endin

instr 104
  if gk4=0 then
  turnoff
  endif
  cps:i = cpsoct(8) * p4

  iporttime:i = 0.01
  kporttime:k = linseg:k(0, iporttime, iporttime, 1, iporttime)
  amp1:k = portk(gamp1, kporttime)
  amp2:k = portk(gamp2, kporttime)
  amp3:k = portk(gamp3, kporttime)
  amp4:k = portk(gamp4, kporttime)
  amp5:k = portk(gamp5, kporttime)
  amp6:k = portk(gamp6, kporttime)
  amp7:k = portk(gamp7, kporttime)
  amp8:k = portk(gamp8, kporttime)
  amp9:k = portk(gamp9, kporttime)
  amp10:k = portk(gamp10, kporttime)
  amp11:k = portk(gamp11, kporttime)
  amp12:k = portk(gamp12, kporttime)
  amp13:k = portk(gamp13, kporttime)
  amp14:k = portk(gamp14, kporttime)
  amp15:k = portk(gamp15, kporttime)
  amp16:k = portk(gamp16, kporttime)

  a1:a = oscili:a(1 - amp1, cps, gsine)
  a2:a = oscili:a(1 - amp2, cps * 2, gsine)
  a3:a = oscili:a(1 - amp3, cps * 3, gsine)
  a4:a = oscili:a(1 - amp4, cps * 4, gsine)
  a5:a = oscili:a(1 - amp5, cps * 5, gsine)
  a6:a = oscili:a(1 - amp6, cps * 6, gsine)
  a7:a = oscili:a(1 - amp7, cps * 7, gsine)
  a8:a = oscili:a(1 - amp8, cps * 8, gsine)
  a9:a = oscili:a(1 - amp9, cps * 9, gsine)
  a10:a = oscili:a(1 - amp10, cps * 10, gsine)
  a11:a = oscili:a(1 - amp11, cps * 11, gsine)
  a12:a = oscili:a(1 - amp12, cps * 12, gsine)
  a13:a = oscili:a(1 - amp13, cps * 13, gsine)
  a14:a = oscili:a(1 - amp14, cps * 14, gsine)
  a15:a = oscili:a(1 - amp15, cps * 15, gsine)
  a16:a = oscili:a(1 - amp16, cps * 16, gsine)
  sig:a = sum:a(a1, a2, a3, a4, a5, a6, a7, a8, a9, a10, a11, a12, a13, a14, a15, a16)
  env:a = expsegr:a(0.01, 0.001, 1, 0.05, 0.001)
  sig = (sig * env * gGlobAmp) / 16

  outs sig, sig
endin

instr 105
  if gk5=0 then
  turnoff
  endif
  cps:i = cpsoct(8) * p4

  iporttime:i = 0.01
  kporttime:k = linseg:k(0, iporttime, iporttime, 1, iporttime)
  amp1:k = portk(gamp1, kporttime)
  amp2:k = portk(gamp2, kporttime)
  amp3:k = portk(gamp3, kporttime)
  amp4:k = portk(gamp4, kporttime)
  amp5:k = portk(gamp5, kporttime)
  amp6:k = portk(gamp6, kporttime)
  amp7:k = portk(gamp7, kporttime)
  amp8:k = portk(gamp8, kporttime)
  amp9:k = portk(gamp9, kporttime)
  amp10:k = portk(gamp10, kporttime)
  amp11:k = portk(gamp11, kporttime)
  amp12:k = portk(gamp12, kporttime)
  amp13:k = portk(gamp13, kporttime)
  amp14:k = portk(gamp14, kporttime)
  amp15:k = portk(gamp15, kporttime)
  amp16:k = portk(gamp16, kporttime)

  a1:a = oscili:a(1 - amp1, cps, gsine)
  a2:a = oscili:a(1 - amp2, cps * 2, gsine)
  a3:a = oscili:a(1 - amp3, cps * 3, gsine)
  a4:a = oscili:a(1 - amp4, cps * 4, gsine)
  a5:a = oscili:a(1 - amp5, cps * 5, gsine)
  a6:a = oscili:a(1 - amp6, cps * 6, gsine)
  a7:a = oscili:a(1 - amp7, cps * 7, gsine)
  a8:a = oscili:a(1 - amp8, cps * 8, gsine)
  a9:a = oscili:a(1 - amp9, cps * 9, gsine)
  a10:a = oscili:a(1 - amp10, cps * 10, gsine)
  a11:a = oscili:a(1 - amp11, cps * 11, gsine)
  a12:a = oscili:a(1 - amp12, cps * 12, gsine)
  a13:a = oscili:a(1 - amp13, cps * 13, gsine)
  a14:a = oscili:a(1 - amp14, cps * 14, gsine)
  a15:a = oscili:a(1 - amp15, cps * 15, gsine)
  a16:a = oscili:a(1 - amp16, cps * 16, gsine)
  sig:a = sum:a(a1, a2, a3, a4, a5, a6, a7, a8, a9, a10, a11, a12, a13, a14, a15, a16)
  env:a = expsegr:a(0.01, 0.001, 1, 0.05, 0.001)
  sig = (sig * env * gGlobAmp) / 16

  outs sig, sig
endin

instr 106
  if gk6=0 then
  turnoff
  endif
  cps:i = cpsoct(8) * p4

  iporttime:i = 0.01
  kporttime:k = linseg:k(0, iporttime, iporttime, 1, iporttime)
  amp1:k = portk(gamp1, kporttime)
  amp2:k = portk(gamp2, kporttime)
  amp3:k = portk(gamp3, kporttime)
  amp4:k = portk(gamp4, kporttime)
  amp5:k = portk(gamp5, kporttime)
  amp6:k = portk(gamp6, kporttime)
  amp7:k = portk(gamp7, kporttime)
  amp8:k = portk(gamp8, kporttime)
  amp9:k = portk(gamp9, kporttime)
  amp10:k = portk(gamp10, kporttime)
  amp11:k = portk(gamp11, kporttime)
  amp12:k = portk(gamp12, kporttime)
  amp13:k = portk(gamp13, kporttime)
  amp14:k = portk(gamp14, kporttime)
  amp15:k = portk(gamp15, kporttime)
  amp16:k = portk(gamp16, kporttime)

  a1:a = oscili:a(1 - amp1, cps, gsine)
  a2:a = oscili:a(1 - amp2, cps * 2, gsine)
  a3:a = oscili:a(1 - amp3, cps * 3, gsine)
  a4:a = oscili:a(1 - amp4, cps * 4, gsine)
  a5:a = oscili:a(1 - amp5, cps * 5, gsine)
  a6:a = oscili:a(1 - amp6, cps * 6, gsine)
  a7:a = oscili:a(1 - amp7, cps * 7, gsine)
  a8:a = oscili:a(1 - amp8, cps * 8, gsine)
  a9:a = oscili:a(1 - amp9, cps * 9, gsine)
  a10:a = oscili:a(1 - amp10, cps * 10, gsine)
  a11:a = oscili:a(1 - amp11, cps * 11, gsine)
  a12:a = oscili:a(1 - amp12, cps * 12, gsine)
  a13:a = oscili:a(1 - amp13, cps * 13, gsine)
  a14:a = oscili:a(1 - amp14, cps * 14, gsine)
  a15:a = oscili:a(1 - amp15, cps * 15, gsine)
  a16:a = oscili:a(1 - amp16, cps * 16, gsine)
  sig:a = sum:a(a1, a2, a3, a4, a5, a6, a7, a8, a9, a10, a11, a12, a13, a14, a15, a16)
  env:a = expsegr:a(0.01, 0.001, 1, 0.05, 0.001)
  sig = (sig * env * gGlobAmp) / 16

  outs sig, sig
endin

instr 107
  if gk7=0 then
  turnoff
  endif
  cps:i = cpsoct(8) * p4

  iporttime:i = 0.01
  kporttime:k = linseg:k(0, iporttime, iporttime, 1, iporttime)
  amp1:k = portk(gamp1, kporttime)
  amp2:k = portk(gamp2, kporttime)
  amp3:k = portk(gamp3, kporttime)
  amp4:k = portk(gamp4, kporttime)
  amp5:k = portk(gamp5, kporttime)
  amp6:k = portk(gamp6, kporttime)
  amp7:k = portk(gamp7, kporttime)
  amp8:k = portk(gamp8, kporttime)
  amp9:k = portk(gamp9, kporttime)
  amp10:k = portk(gamp10, kporttime)
  amp11:k = portk(gamp11, kporttime)
  amp12:k = portk(gamp12, kporttime)
  amp13:k = portk(gamp13, kporttime)
  amp14:k = portk(gamp14, kporttime)
  amp15:k = portk(gamp15, kporttime)
  amp16:k = portk(gamp16, kporttime)

  a1:a = oscili:a(1 - amp1, cps, gsine)
  a2:a = oscili:a(1 - amp2, cps * 2, gsine)
  a3:a = oscili:a(1 - amp3, cps * 3, gsine)
  a4:a = oscili:a(1 - amp4, cps * 4, gsine)
  a5:a = oscili:a(1 - amp5, cps * 5, gsine)
  a6:a = oscili:a(1 - amp6, cps * 6, gsine)
  a7:a = oscili:a(1 - amp7, cps * 7, gsine)
  a8:a = oscili:a(1 - amp8, cps * 8, gsine)
  a9:a = oscili:a(1 - amp9, cps * 9, gsine)
  a10:a = oscili:a(1 - amp10, cps * 10, gsine)
  a11:a = oscili:a(1 - amp11, cps * 11, gsine)
  a12:a = oscili:a(1 - amp12, cps * 12, gsine)
  a13:a = oscili:a(1 - amp13, cps * 13, gsine)
  a14:a = oscili:a(1 - amp14, cps * 14, gsine)
  a15:a = oscili:a(1 - amp15, cps * 15, gsine)
  a16:a = oscili:a(1 - amp16, cps * 16, gsine)
  sig:a = sum:a(a1, a2, a3, a4, a5, a6, a7, a8, a9, a10, a11, a12, a13, a14, a15, a16)
  env:a = expsegr:a(0.01, 0.001, 1, 0.05, 0.001)
  sig = (sig * env * gGlobAmp) / 16

  outs sig, sig
endin

instr 108
  if gk8=0 then
  turnoff
  endif
  cps:i = cpsoct(8) * p4

  iporttime:i = 0.01
  kporttime:k = linseg:k(0, iporttime, iporttime, 1, iporttime)
  amp1:k = portk(gamp1, kporttime)
  amp2:k = portk(gamp2, kporttime)
  amp3:k = portk(gamp3, kporttime)
  amp4:k = portk(gamp4, kporttime)
  amp5:k = portk(gamp5, kporttime)
  amp6:k = portk(gamp6, kporttime)
  amp7:k = portk(gamp7, kporttime)
  amp8:k = portk(gamp8, kporttime)
  amp9:k = portk(gamp9, kporttime)
  amp10:k = portk(gamp10, kporttime)
  amp11:k = portk(gamp11, kporttime)
  amp12:k = portk(gamp12, kporttime)
  amp13:k = portk(gamp13, kporttime)
  amp14:k = portk(gamp14, kporttime)
  amp15:k = portk(gamp15, kporttime)
  amp16:k = portk(gamp16, kporttime)

  a1:a = oscili:a(1 - amp1, cps, gsine)
  a2:a = oscili:a(1 - amp2, cps * 2, gsine)
  a3:a = oscili:a(1 - amp3, cps * 3, gsine)
  a4:a = oscili:a(1 - amp4, cps * 4, gsine)
  a5:a = oscili:a(1 - amp5, cps * 5, gsine)
  a6:a = oscili:a(1 - amp6, cps * 6, gsine)
  a7:a = oscili:a(1 - amp7, cps * 7, gsine)
  a8:a = oscili:a(1 - amp8, cps * 8, gsine)
  a9:a = oscili:a(1 - amp9, cps * 9, gsine)
  a10:a = oscili:a(1 - amp10, cps * 10, gsine)
  a11:a = oscili:a(1 - amp11, cps * 11, gsine)
  a12:a = oscili:a(1 - amp12, cps * 12, gsine)
  a13:a = oscili:a(1 - amp13, cps * 13, gsine)
  a14:a = oscili:a(1 - amp14, cps * 14, gsine)
  a15:a = oscili:a(1 - amp15, cps * 15, gsine)
  a16:a = oscili:a(1 - amp16, cps * 16, gsine)
  sig:a = sum:a(a1, a2, a3, a4, a5, a6, a7, a8, a9, a10, a11, a12, a13, a14, a15, a16)
  env:a = expsegr:a(0.01, 0.001, 1, 0.05, 0.001)
  sig = (sig * env * gGlobAmp) / 16

  outs sig, sig
endin

instr 109
  if gk9=0 then
  turnoff
  endif
  cps:i = cpsoct(8) * p4

  iporttime:i = 0.01
  kporttime:k = linseg:k(0, iporttime, iporttime, 1, iporttime)
  amp1:k = portk(gamp1, kporttime)
  amp2:k = portk(gamp2, kporttime)
  amp3:k = portk(gamp3, kporttime)
  amp4:k = portk(gamp4, kporttime)
  amp5:k = portk(gamp5, kporttime)
  amp6:k = portk(gamp6, kporttime)
  amp7:k = portk(gamp7, kporttime)
  amp8:k = portk(gamp8, kporttime)
  amp9:k = portk(gamp9, kporttime)
  amp10:k = portk(gamp10, kporttime)
  amp11:k = portk(gamp11, kporttime)
  amp12:k = portk(gamp12, kporttime)
  amp13:k = portk(gamp13, kporttime)
  amp14:k = portk(gamp14, kporttime)
  amp15:k = portk(gamp15, kporttime)
  amp16:k = portk(gamp16, kporttime)

  a1:a = oscili:a(1 - amp1, cps, gsine)
  a2:a = oscili:a(1 - amp2, cps * 2, gsine)
  a3:a = oscili:a(1 - amp3, cps * 3, gsine)
  a4:a = oscili:a(1 - amp4, cps * 4, gsine)
  a5:a = oscili:a(1 - amp5, cps * 5, gsine)
  a6:a = oscili:a(1 - amp6, cps * 6, gsine)
  a7:a = oscili:a(1 - amp7, cps * 7, gsine)
  a8:a = oscili:a(1 - amp8, cps * 8, gsine)
  a9:a = oscili:a(1 - amp9, cps * 9, gsine)
  a10:a = oscili:a(1 - amp10, cps * 10, gsine)
  a11:a = oscili:a(1 - amp11, cps * 11, gsine)
  a12:a = oscili:a(1 - amp12, cps * 12, gsine)
  a13:a = oscili:a(1 - amp13, cps * 13, gsine)
  a14:a = oscili:a(1 - amp14, cps * 14, gsine)
  a15:a = oscili:a(1 - amp15, cps * 15, gsine)
  a16:a = oscili:a(1 - amp16, cps * 16, gsine)
  sig:a = sum:a(a1, a2, a3, a4, a5, a6, a7, a8, a9, a10, a11, a12, a13, a14, a15, a16)
  env:a = expsegr:a(0.01, 0.001, 1, 0.05, 0.001)
  sig = (sig * env * gGlobAmp) / 16

  outs sig, sig
endin

instr 110
  if gk10=0 then
  turnoff
  endif
  cps:i = cpsoct(8) * p4

  iporttime:i = 0.01
  kporttime:k = linseg:k(0, iporttime, iporttime, 1, iporttime)
  amp1:k = portk(gamp1, kporttime)
  amp2:k = portk(gamp2, kporttime)
  amp3:k = portk(gamp3, kporttime)
  amp4:k = portk(gamp4, kporttime)
  amp5:k = portk(gamp5, kporttime)
  amp6:k = portk(gamp6, kporttime)
  amp7:k = portk(gamp7, kporttime)
  amp8:k = portk(gamp8, kporttime)
  amp9:k = portk(gamp9, kporttime)
  amp10:k = portk(gamp10, kporttime)
  amp11:k = portk(gamp11, kporttime)
  amp12:k = portk(gamp12, kporttime)
  amp13:k = portk(gamp13, kporttime)
  amp14:k = portk(gamp14, kporttime)
  amp15:k = portk(gamp15, kporttime)
  amp16:k = portk(gamp16, kporttime)

  a1:a = oscili:a(1 - amp1, cps, gsine)
  a2:a = oscili:a(1 - amp2, cps * 2, gsine)
  a3:a = oscili:a(1 - amp3, cps * 3, gsine)
  a4:a = oscili:a(1 - amp4, cps * 4, gsine)
  a5:a = oscili:a(1 - amp5, cps * 5, gsine)
  a6:a = oscili:a(1 - amp6, cps * 6, gsine)
  a7:a = oscili:a(1 - amp7, cps * 7, gsine)
  a8:a = oscili:a(1 - amp8, cps * 8, gsine)
  a9:a = oscili:a(1 - amp9, cps * 9, gsine)
  a10:a = oscili:a(1 - amp10, cps * 10, gsine)
  a11:a = oscili:a(1 - amp11, cps * 11, gsine)
  a12:a = oscili:a(1 - amp12, cps * 12, gsine)
  a13:a = oscili:a(1 - amp13, cps * 13, gsine)
  a14:a = oscili:a(1 - amp14, cps * 14, gsine)
  a15:a = oscili:a(1 - amp15, cps * 15, gsine)
  a16:a = oscili:a(1 - amp16, cps * 16, gsine)
  sig:a = sum:a(a1, a2, a3, a4, a5, a6, a7, a8, a9, a10, a11, a12, a13, a14, a15, a16)
  env:a = expsegr:a(0.01, 0.001, 1, 0.05, 0.001)
  sig = (sig * env * gGlobAmp) / 16

  outs sig, sig
endin

instr 111
  if gk11=0 then
  turnoff
  endif
  cps:i = cpsoct(8) * p4

  iporttime:i = 0.01
  kporttime:k = linseg:k(0, iporttime, iporttime, 1, iporttime)
  amp1:k = portk(gamp1, kporttime)
  amp2:k = portk(gamp2, kporttime)
  amp3:k = portk(gamp3, kporttime)
  amp4:k = portk(gamp4, kporttime)
  amp5:k = portk(gamp5, kporttime)
  amp6:k = portk(gamp6, kporttime)
  amp7:k = portk(gamp7, kporttime)
  amp8:k = portk(gamp8, kporttime)
  amp9:k = portk(gamp9, kporttime)
  amp10:k = portk(gamp10, kporttime)
  amp11:k = portk(gamp11, kporttime)
  amp12:k = portk(gamp12, kporttime)
  amp13:k = portk(gamp13, kporttime)
  amp14:k = portk(gamp14, kporttime)
  amp15:k = portk(gamp15, kporttime)
  amp16:k = portk(gamp16, kporttime)

  a1:a = oscili:a(1 - amp1, cps, gsine)
  a2:a = oscili:a(1 - amp2, cps * 2, gsine)
  a3:a = oscili:a(1 - amp3, cps * 3, gsine)
  a4:a = oscili:a(1 - amp4, cps * 4, gsine)
  a5:a = oscili:a(1 - amp5, cps * 5, gsine)
  a6:a = oscili:a(1 - amp6, cps * 6, gsine)
  a7:a = oscili:a(1 - amp7, cps * 7, gsine)
  a8:a = oscili:a(1 - amp8, cps * 8, gsine)
  a9:a = oscili:a(1 - amp9, cps * 9, gsine)
  a10:a = oscili:a(1 - amp10, cps * 10, gsine)
  a11:a = oscili:a(1 - amp11, cps * 11, gsine)
  a12:a = oscili:a(1 - amp12, cps * 12, gsine)
  a13:a = oscili:a(1 - amp13, cps * 13, gsine)
  a14:a = oscili:a(1 - amp14, cps * 14, gsine)
  a15:a = oscili:a(1 - amp15, cps * 15, gsine)
  a16:a = oscili:a(1 - amp16, cps * 16, gsine)
  sig:a = sum:a(a1, a2, a3, a4, a5, a6, a7, a8, a9, a10, a11, a12, a13, a14, a15, a16)
  env:a = expsegr:a(0.01, 0.001, 1, 0.05, 0.001)
  sig = (sig * env * gGlobAmp) / 16

  outs sig, sig
endin

instr 112
  if gk12=0 then
  turnoff
  endif
  cps:i = cpsoct(8) * p4

  iporttime:i = 0.01
  kporttime:k = linseg:k(0, iporttime, iporttime, 1, iporttime)
  amp1:k = portk(gamp1, kporttime)
  amp2:k = portk(gamp2, kporttime)
  amp3:k = portk(gamp3, kporttime)
  amp4:k = portk(gamp4, kporttime)
  amp5:k = portk(gamp5, kporttime)
  amp6:k = portk(gamp6, kporttime)
  amp7:k = portk(gamp7, kporttime)
  amp8:k = portk(gamp8, kporttime)
  amp9:k = portk(gamp9, kporttime)
  amp10:k = portk(gamp10, kporttime)
  amp11:k = portk(gamp11, kporttime)
  amp12:k = portk(gamp12, kporttime)
  amp13:k = portk(gamp13, kporttime)
  amp14:k = portk(gamp14, kporttime)
  amp15:k = portk(gamp15, kporttime)
  amp16:k = portk(gamp16, kporttime)

  a1:a = oscili:a(1 - amp1, cps, gsine)
  a2:a = oscili:a(1 - amp2, cps * 2, gsine)
  a3:a = oscili:a(1 - amp3, cps * 3, gsine)
  a4:a = oscili:a(1 - amp4, cps * 4, gsine)
  a5:a = oscili:a(1 - amp5, cps * 5, gsine)
  a6:a = oscili:a(1 - amp6, cps * 6, gsine)
  a7:a = oscili:a(1 - amp7, cps * 7, gsine)
  a8:a = oscili:a(1 - amp8, cps * 8, gsine)
  a9:a = oscili:a(1 - amp9, cps * 9, gsine)
  a10:a = oscili:a(1 - amp10, cps * 10, gsine)
  a11:a = oscili:a(1 - amp11, cps * 11, gsine)
  a12:a = oscili:a(1 - amp12, cps * 12, gsine)
  a13:a = oscili:a(1 - amp13, cps * 13, gsine)
  a14:a = oscili:a(1 - amp14, cps * 14, gsine)
  a15:a = oscili:a(1 - amp15, cps * 15, gsine)
  a16:a = oscili:a(1 - amp16, cps * 16, gsine)
  sig:a = sum:a(a1, a2, a3, a4, a5, a6, a7, a8, a9, a10, a11, a12, a13, a14, a15, a16)
  env:a = expsegr:a(0.01, 0.001, 1, 0.05, 0.001)
  sig = (sig * env * gGlobAmp) / 16

  outs sig, sig
endin

instr 113
  if gk13=0 then
  turnoff
  endif
  cps:i = cpsoct(8) * p4

  iporttime:i = 0.01
  kporttime:k = linseg:k(0, iporttime, iporttime, 1, iporttime)
  amp1:k = portk(gamp1, kporttime)
  amp2:k = portk(gamp2, kporttime)
  amp3:k = portk(gamp3, kporttime)
  amp4:k = portk(gamp4, kporttime)
  amp5:k = portk(gamp5, kporttime)
  amp6:k = portk(gamp6, kporttime)
  amp7:k = portk(gamp7, kporttime)
  amp8:k = portk(gamp8, kporttime)
  amp9:k = portk(gamp9, kporttime)
  amp10:k = portk(gamp10, kporttime)
  amp11:k = portk(gamp11, kporttime)
  amp12:k = portk(gamp12, kporttime)
  amp13:k = portk(gamp13, kporttime)
  amp14:k = portk(gamp14, kporttime)
  amp15:k = portk(gamp15, kporttime)
  amp16:k = portk(gamp16, kporttime)

  a1:a = oscili:a(1 - amp1, cps, gsine)
  a2:a = oscili:a(1 - amp2, cps * 2, gsine)
  a3:a = oscili:a(1 - amp3, cps * 3, gsine)
  a4:a = oscili:a(1 - amp4, cps * 4, gsine)
  a5:a = oscili:a(1 - amp5, cps * 5, gsine)
  a6:a = oscili:a(1 - amp6, cps * 6, gsine)
  a7:a = oscili:a(1 - amp7, cps * 7, gsine)
  a8:a = oscili:a(1 - amp8, cps * 8, gsine)
  a9:a = oscili:a(1 - amp9, cps * 9, gsine)
  a10:a = oscili:a(1 - amp10, cps * 10, gsine)
  a11:a = oscili:a(1 - amp11, cps * 11, gsine)
  a12:a = oscili:a(1 - amp12, cps * 12, gsine)
  a13:a = oscili:a(1 - amp13, cps * 13, gsine)
  a14:a = oscili:a(1 - amp14, cps * 14, gsine)
  a15:a = oscili:a(1 - amp15, cps * 15, gsine)
  a16:a = oscili:a(1 - amp16, cps * 16, gsine)
  sig:a = sum:a(a1, a2, a3, a4, a5, a6, a7, a8, a9, a10, a11, a12, a13, a14, a15, a16)
  env:a = expsegr:a(0.01, 0.001, 1, 0.05, 0.001)
  sig = (sig * env * gGlobAmp) / 16

  outs sig, sig
endin

instr 114
  if gk14=0 then
  turnoff
  endif
  cps:i = cpsoct(8) * p4

  iporttime:i = 0.01
  kporttime:k = linseg:k(0, iporttime, iporttime, 1, iporttime)
  amp1:k = portk(gamp1, kporttime)
  amp2:k = portk(gamp2, kporttime)
  amp3:k = portk(gamp3, kporttime)
  amp4:k = portk(gamp4, kporttime)
  amp5:k = portk(gamp5, kporttime)
  amp6:k = portk(gamp6, kporttime)
  amp7:k = portk(gamp7, kporttime)
  amp8:k = portk(gamp8, kporttime)
  amp9:k = portk(gamp9, kporttime)
  amp10:k = portk(gamp10, kporttime)
  amp11:k = portk(gamp11, kporttime)
  amp12:k = portk(gamp12, kporttime)
  amp13:k = portk(gamp13, kporttime)
  amp14:k = portk(gamp14, kporttime)
  amp15:k = portk(gamp15, kporttime)
  amp16:k = portk(gamp16, kporttime)

  a1:a = oscili:a(1 - amp1, cps, gsine)
  a2:a = oscili:a(1 - amp2, cps * 2, gsine)
  a3:a = oscili:a(1 - amp3, cps * 3, gsine)
  a4:a = oscili:a(1 - amp4, cps * 4, gsine)
  a5:a = oscili:a(1 - amp5, cps * 5, gsine)
  a6:a = oscili:a(1 - amp6, cps * 6, gsine)
  a7:a = oscili:a(1 - amp7, cps * 7, gsine)
  a8:a = oscili:a(1 - amp8, cps * 8, gsine)
  a9:a = oscili:a(1 - amp9, cps * 9, gsine)
  a10:a = oscili:a(1 - amp10, cps * 10, gsine)
  a11:a = oscili:a(1 - amp11, cps * 11, gsine)
  a12:a = oscili:a(1 - amp12, cps * 12, gsine)
  a13:a = oscili:a(1 - amp13, cps * 13, gsine)
  a14:a = oscili:a(1 - amp14, cps * 14, gsine)
  a15:a = oscili:a(1 - amp15, cps * 15, gsine)
  a16:a = oscili:a(1 - amp16, cps * 16, gsine)
  sig:a = sum:a(a1, a2, a3, a4, a5, a6, a7, a8, a9, a10, a11, a12, a13, a14, a15, a16)
  env:a = expsegr:a(0.01, 0.001, 1, 0.05, 0.001)
  sig = (sig * env * gGlobAmp) / 16

  outs sig, sig
endin

instr 115
  if gk15=0 then
  turnoff
  endif
  cps:i = cpsoct(8) * p4

  iporttime:i = 0.01
  kporttime:k = linseg:k(0, iporttime, iporttime, 1, iporttime)
  amp1:k = portk(gamp1, kporttime)
  amp2:k = portk(gamp2, kporttime)
  amp3:k = portk(gamp3, kporttime)
  amp4:k = portk(gamp4, kporttime)
  amp5:k = portk(gamp5, kporttime)
  amp6:k = portk(gamp6, kporttime)
  amp7:k = portk(gamp7, kporttime)
  amp8:k = portk(gamp8, kporttime)
  amp9:k = portk(gamp9, kporttime)
  amp10:k = portk(gamp10, kporttime)
  amp11:k = portk(gamp11, kporttime)
  amp12:k = portk(gamp12, kporttime)
  amp13:k = portk(gamp13, kporttime)
  amp14:k = portk(gamp14, kporttime)
  amp15:k = portk(gamp15, kporttime)
  amp16:k = portk(gamp16, kporttime)

  a1:a = oscili:a(1 - amp1, cps, gsine)
  a2:a = oscili:a(1 - amp2, cps * 2, gsine)
  a3:a = oscili:a(1 - amp3, cps * 3, gsine)
  a4:a = oscili:a(1 - amp4, cps * 4, gsine)
  a5:a = oscili:a(1 - amp5, cps * 5, gsine)
  a6:a = oscili:a(1 - amp6, cps * 6, gsine)
  a7:a = oscili:a(1 - amp7, cps * 7, gsine)
  a8:a = oscili:a(1 - amp8, cps * 8, gsine)
  a9:a = oscili:a(1 - amp9, cps * 9, gsine)
  a10:a = oscili:a(1 - amp10, cps * 10, gsine)
  a11:a = oscili:a(1 - amp11, cps * 11, gsine)
  a12:a = oscili:a(1 - amp12, cps * 12, gsine)
  a13:a = oscili:a(1 - amp13, cps * 13, gsine)
  a14:a = oscili:a(1 - amp14, cps * 14, gsine)
  a15:a = oscili:a(1 - amp15, cps * 15, gsine)
  a16:a = oscili:a(1 - amp16, cps * 16, gsine)
  sig:a = sum:a(a1, a2, a3, a4, a5, a6, a7, a8, a9, a10, a11, a12, a13, a14, a15, a16)
  env:a = expsegr:a(0.01, 0.001, 1, 0.05, 0.001)
  sig = (sig * env * gGlobAmp) / 16

  outs sig, sig
endin

instr 116
  if gk16=0 then
  turnoff
  endif
  cps:i = cpsoct(8) * p4

  iporttime:i = 0.01
  kporttime:k = linseg:k(0, iporttime, iporttime, 1, iporttime)
  amp1:k = portk(gamp1, kporttime)
  amp2:k = portk(gamp2, kporttime)
  amp3:k = portk(gamp3, kporttime)
  amp4:k = portk(gamp4, kporttime)
  amp5:k = portk(gamp5, kporttime)
  amp6:k = portk(gamp6, kporttime)
  amp7:k = portk(gamp7, kporttime)
  amp8:k = portk(gamp8, kporttime)
  amp9:k = portk(gamp9, kporttime)
  amp10:k = portk(gamp10, kporttime)
  amp11:k = portk(gamp11, kporttime)
  amp12:k = portk(gamp12, kporttime)
  amp13:k = portk(gamp13, kporttime)
  amp14:k = portk(gamp14, kporttime)
  amp15:k = portk(gamp15, kporttime)
  amp16:k = portk(gamp16, kporttime)

  a1:a = oscili:a(1 - amp1, cps, gsine)
  a2:a = oscili:a(1 - amp2, cps * 2, gsine)
  a3:a = oscili:a(1 - amp3, cps * 3, gsine)
  a4:a = oscili:a(1 - amp4, cps * 4, gsine)
  a5:a = oscili:a(1 - amp5, cps * 5, gsine)
  a6:a = oscili:a(1 - amp6, cps * 6, gsine)
  a7:a = oscili:a(1 - amp7, cps * 7, gsine)
  a8:a = oscili:a(1 - amp8, cps * 8, gsine)
  a9:a = oscili:a(1 - amp9, cps * 9, gsine)
  a10:a = oscili:a(1 - amp10, cps * 10, gsine)
  a11:a = oscili:a(1 - amp11, cps * 11, gsine)
  a12:a = oscili:a(1 - amp12, cps * 12, gsine)
  a13:a = oscili:a(1 - amp13, cps * 13, gsine)
  a14:a = oscili:a(1 - amp14, cps * 14, gsine)
  a15:a = oscili:a(1 - amp15, cps * 15, gsine)
  a16:a = oscili:a(1 - amp16, cps * 16, gsine)
  sig:a = sum:a(a1, a2, a3, a4, a5, a6, a7, a8, a9, a10, a11, a12, a13, a14, a15, a16)
  env:a = expsegr:a(0.01, 0.001, 1, 0.05, 0.001)
  sig = (sig * env * gGlobAmp) / 16

  outs sig, sig
endin

instr 117
  if gk17=0 then
  turnoff
  endif
  cps:i = cpsoct(8) * p4

  iporttime:i = 0.01
  kporttime:k = linseg:k(0, iporttime, iporttime, 1, iporttime)
  amp1:k = portk(gamp1, kporttime)
  amp2:k = portk(gamp2, kporttime)
  amp3:k = portk(gamp3, kporttime)
  amp4:k = portk(gamp4, kporttime)
  amp5:k = portk(gamp5, kporttime)
  amp6:k = portk(gamp6, kporttime)
  amp7:k = portk(gamp7, kporttime)
  amp8:k = portk(gamp8, kporttime)
  amp9:k = portk(gamp9, kporttime)
  amp10:k = portk(gamp10, kporttime)
  amp11:k = portk(gamp11, kporttime)
  amp12:k = portk(gamp12, kporttime)
  amp13:k = portk(gamp13, kporttime)
  amp14:k = portk(gamp14, kporttime)
  amp15:k = portk(gamp15, kporttime)
  amp16:k = portk(gamp16, kporttime)

  a1:a = oscili:a(1 - amp1, cps, gsine)
  a2:a = oscili:a(1 - amp2, cps * 2, gsine)
  a3:a = oscili:a(1 - amp3, cps * 3, gsine)
  a4:a = oscili:a(1 - amp4, cps * 4, gsine)
  a5:a = oscili:a(1 - amp5, cps * 5, gsine)
  a6:a = oscili:a(1 - amp6, cps * 6, gsine)
  a7:a = oscili:a(1 - amp7, cps * 7, gsine)
  a8:a = oscili:a(1 - amp8, cps * 8, gsine)
  a9:a = oscili:a(1 - amp9, cps * 9, gsine)
  a10:a = oscili:a(1 - amp10, cps * 10, gsine)
  a11:a = oscili:a(1 - amp11, cps * 11, gsine)
  a12:a = oscili:a(1 - amp12, cps * 12, gsine)
  a13:a = oscili:a(1 - amp13, cps * 13, gsine)
  a14:a = oscili:a(1 - amp14, cps * 14, gsine)
  a15:a = oscili:a(1 - amp15, cps * 15, gsine)
  a16:a = oscili:a(1 - amp16, cps * 16, gsine)
  sig:a = sum:a(a1, a2, a3, a4, a5, a6, a7, a8, a9, a10, a11, a12, a13, a14, a15, a16)
  env:a = expsegr:a(0.01, 0.001, 1, 0.05, 0.001)
  sig = (sig * env * gGlobAmp) / 16

  outs sig, sig
endin

instr 118
  if gk18=0 then
  turnoff
  endif
  cps:i = cpsoct(8) * p4

  iporttime:i = 0.01
  kporttime:k = linseg:k(0, iporttime, iporttime, 1, iporttime)
  amp1:k = portk(gamp1, kporttime)
  amp2:k = portk(gamp2, kporttime)
  amp3:k = portk(gamp3, kporttime)
  amp4:k = portk(gamp4, kporttime)
  amp5:k = portk(gamp5, kporttime)
  amp6:k = portk(gamp6, kporttime)
  amp7:k = portk(gamp7, kporttime)
  amp8:k = portk(gamp8, kporttime)
  amp9:k = portk(gamp9, kporttime)
  amp10:k = portk(gamp10, kporttime)
  amp11:k = portk(gamp11, kporttime)
  amp12:k = portk(gamp12, kporttime)
  amp13:k = portk(gamp13, kporttime)
  amp14:k = portk(gamp14, kporttime)
  amp15:k = portk(gamp15, kporttime)
  amp16:k = portk(gamp16, kporttime)

  a1:a = oscili:a(1 - amp1, cps, gsine)
  a2:a = oscili:a(1 - amp2, cps * 2, gsine)
  a3:a = oscili:a(1 - amp3, cps * 3, gsine)
  a4:a = oscili:a(1 - amp4, cps * 4, gsine)
  a5:a = oscili:a(1 - amp5, cps * 5, gsine)
  a6:a = oscili:a(1 - amp6, cps * 6, gsine)
  a7:a = oscili:a(1 - amp7, cps * 7, gsine)
  a8:a = oscili:a(1 - amp8, cps * 8, gsine)
  a9:a = oscili:a(1 - amp9, cps * 9, gsine)
  a10:a = oscili:a(1 - amp10, cps * 10, gsine)
  a11:a = oscili:a(1 - amp11, cps * 11, gsine)
  a12:a = oscili:a(1 - amp12, cps * 12, gsine)
  a13:a = oscili:a(1 - amp13, cps * 13, gsine)
  a14:a = oscili:a(1 - amp14, cps * 14, gsine)
  a15:a = oscili:a(1 - amp15, cps * 15, gsine)
  a16:a = oscili:a(1 - amp16, cps * 16, gsine)
  sig:a = sum:a(a1, a2, a3, a4, a5, a6, a7, a8, a9, a10, a11, a12, a13, a14, a15, a16)
  env:a = expsegr:a(0.01, 0.001, 1, 0.05, 0.001)
  sig = (sig * env * gGlobAmp) / 16

  outs sig, sig
endin

instr 119
  if gk19=0 then
  turnoff
  endif
  cps:i = cpsoct(8) * p4

  iporttime:i = 0.01
  kporttime:k = linseg:k(0, iporttime, iporttime, 1, iporttime)
  amp1:k = portk(gamp1, kporttime)
  amp2:k = portk(gamp2, kporttime)
  amp3:k = portk(gamp3, kporttime)
  amp4:k = portk(gamp4, kporttime)
  amp5:k = portk(gamp5, kporttime)
  amp6:k = portk(gamp6, kporttime)
  amp7:k = portk(gamp7, kporttime)
  amp8:k = portk(gamp8, kporttime)
  amp9:k = portk(gamp9, kporttime)
  amp10:k = portk(gamp10, kporttime)
  amp11:k = portk(gamp11, kporttime)
  amp12:k = portk(gamp12, kporttime)
  amp13:k = portk(gamp13, kporttime)
  amp14:k = portk(gamp14, kporttime)
  amp15:k = portk(gamp15, kporttime)
  amp16:k = portk(gamp16, kporttime)

  a1:a = oscili:a(1 - amp1, cps, gsine)
  a2:a = oscili:a(1 - amp2, cps * 2, gsine)
  a3:a = oscili:a(1 - amp3, cps * 3, gsine)
  a4:a = oscili:a(1 - amp4, cps * 4, gsine)
  a5:a = oscili:a(1 - amp5, cps * 5, gsine)
  a6:a = oscili:a(1 - amp6, cps * 6, gsine)
  a7:a = oscili:a(1 - amp7, cps * 7, gsine)
  a8:a = oscili:a(1 - amp8, cps * 8, gsine)
  a9:a = oscili:a(1 - amp9, cps * 9, gsine)
  a10:a = oscili:a(1 - amp10, cps * 10, gsine)
  a11:a = oscili:a(1 - amp11, cps * 11, gsine)
  a12:a = oscili:a(1 - amp12, cps * 12, gsine)
  a13:a = oscili:a(1 - amp13, cps * 13, gsine)
  a14:a = oscili:a(1 - amp14, cps * 14, gsine)
  a15:a = oscili:a(1 - amp15, cps * 15, gsine)
  a16:a = oscili:a(1 - amp16, cps * 16, gsine)
  sig:a = sum:a(a1, a2, a3, a4, a5, a6, a7, a8, a9, a10, a11, a12, a13, a14, a15, a16)
  env:a = expsegr:a(0.01, 0.001, 1, 0.05, 0.001)
  sig = (sig * env * gGlobAmp) / 16

  outs sig, sig
endin

instr 120
  if gk20=0 then
  turnoff
  endif
  cps:i = cpsoct(8) * p4

  iporttime:i = 0.01
  kporttime:k = linseg:k(0, iporttime, iporttime, 1, iporttime)
  amp1:k = portk(gamp1, kporttime)
  amp2:k = portk(gamp2, kporttime)
  amp3:k = portk(gamp3, kporttime)
  amp4:k = portk(gamp4, kporttime)
  amp5:k = portk(gamp5, kporttime)
  amp6:k = portk(gamp6, kporttime)
  amp7:k = portk(gamp7, kporttime)
  amp8:k = portk(gamp8, kporttime)
  amp9:k = portk(gamp9, kporttime)
  amp10:k = portk(gamp10, kporttime)
  amp11:k = portk(gamp11, kporttime)
  amp12:k = portk(gamp12, kporttime)
  amp13:k = portk(gamp13, kporttime)
  amp14:k = portk(gamp14, kporttime)
  amp15:k = portk(gamp15, kporttime)
  amp16:k = portk(gamp16, kporttime)

  a1:a = oscili:a(1 - amp1, cps, gsine)
  a2:a = oscili:a(1 - amp2, cps * 2, gsine)
  a3:a = oscili:a(1 - amp3, cps * 3, gsine)
  a4:a = oscili:a(1 - amp4, cps * 4, gsine)
  a5:a = oscili:a(1 - amp5, cps * 5, gsine)
  a6:a = oscili:a(1 - amp6, cps * 6, gsine)
  a7:a = oscili:a(1 - amp7, cps * 7, gsine)
  a8:a = oscili:a(1 - amp8, cps * 8, gsine)
  a9:a = oscili:a(1 - amp9, cps * 9, gsine)
  a10:a = oscili:a(1 - amp10, cps * 10, gsine)
  a11:a = oscili:a(1 - amp11, cps * 11, gsine)
  a12:a = oscili:a(1 - amp12, cps * 12, gsine)
  a13:a = oscili:a(1 - amp13, cps * 13, gsine)
  a14:a = oscili:a(1 - amp14, cps * 14, gsine)
  a15:a = oscili:a(1 - amp15, cps * 15, gsine)
  a16:a = oscili:a(1 - amp16, cps * 16, gsine)
  sig:a = sum:a(a1, a2, a3, a4, a5, a6, a7, a8, a9, a10, a11, a12, a13, a14, a15, a16)
  env:a = expsegr:a(0.01, 0.001, 1, 0.05, 0.001)
  sig = (sig * env * gGlobAmp) / 16

  outs sig, sig
endin

instr 121
  if gk21=0 then
  turnoff
  endif
  cps:i = cpsoct(8) * p4

  iporttime:i = 0.01
  kporttime:k = linseg:k(0, iporttime, iporttime, 1, iporttime)
  amp1:k = portk(gamp1, kporttime)
  amp2:k = portk(gamp2, kporttime)
  amp3:k = portk(gamp3, kporttime)
  amp4:k = portk(gamp4, kporttime)
  amp5:k = portk(gamp5, kporttime)
  amp6:k = portk(gamp6, kporttime)
  amp7:k = portk(gamp7, kporttime)
  amp8:k = portk(gamp8, kporttime)
  amp9:k = portk(gamp9, kporttime)
  amp10:k = portk(gamp10, kporttime)
  amp11:k = portk(gamp11, kporttime)
  amp12:k = portk(gamp12, kporttime)
  amp13:k = portk(gamp13, kporttime)
  amp14:k = portk(gamp14, kporttime)
  amp15:k = portk(gamp15, kporttime)
  amp16:k = portk(gamp16, kporttime)

  a1:a = oscili:a(1 - amp1, cps, gsine)
  a2:a = oscili:a(1 - amp2, cps * 2, gsine)
  a3:a = oscili:a(1 - amp3, cps * 3, gsine)
  a4:a = oscili:a(1 - amp4, cps * 4, gsine)
  a5:a = oscili:a(1 - amp5, cps * 5, gsine)
  a6:a = oscili:a(1 - amp6, cps * 6, gsine)
  a7:a = oscili:a(1 - amp7, cps * 7, gsine)
  a8:a = oscili:a(1 - amp8, cps * 8, gsine)
  a9:a = oscili:a(1 - amp9, cps * 9, gsine)
  a10:a = oscili:a(1 - amp10, cps * 10, gsine)
  a11:a = oscili:a(1 - amp11, cps * 11, gsine)
  a12:a = oscili:a(1 - amp12, cps * 12, gsine)
  a13:a = oscili:a(1 - amp13, cps * 13, gsine)
  a14:a = oscili:a(1 - amp14, cps * 14, gsine)
  a15:a = oscili:a(1 - amp15, cps * 15, gsine)
  a16:a = oscili:a(1 - amp16, cps * 16, gsine)
  sig:a = sum:a(a1, a2, a3, a4, a5, a6, a7, a8, a9, a10, a11, a12, a13, a14, a15, a16)
  env:a = expsegr:a(0.01, 0.001, 1, 0.05, 0.001)
  sig = (sig * env * gGlobAmp) / 16

  outs sig, sig
endin

instr 122
  if gk22=0 then
  turnoff
  endif
  cps:i = cpsoct(8) * p4

  iporttime:i = 0.01
  kporttime:k = linseg:k(0, iporttime, iporttime, 1, iporttime)
  amp1:k = portk(gamp1, kporttime)
  amp2:k = portk(gamp2, kporttime)
  amp3:k = portk(gamp3, kporttime)
  amp4:k = portk(gamp4, kporttime)
  amp5:k = portk(gamp5, kporttime)
  amp6:k = portk(gamp6, kporttime)
  amp7:k = portk(gamp7, kporttime)
  amp8:k = portk(gamp8, kporttime)
  amp9:k = portk(gamp9, kporttime)
  amp10:k = portk(gamp10, kporttime)
  amp11:k = portk(gamp11, kporttime)
  amp12:k = portk(gamp12, kporttime)
  amp13:k = portk(gamp13, kporttime)
  amp14:k = portk(gamp14, kporttime)
  amp15:k = portk(gamp15, kporttime)
  amp16:k = portk(gamp16, kporttime)

  a1:a = oscili:a(1 - amp1, cps, gsine)
  a2:a = oscili:a(1 - amp2, cps * 2, gsine)
  a3:a = oscili:a(1 - amp3, cps * 3, gsine)
  a4:a = oscili:a(1 - amp4, cps * 4, gsine)
  a5:a = oscili:a(1 - amp5, cps * 5, gsine)
  a6:a = oscili:a(1 - amp6, cps * 6, gsine)
  a7:a = oscili:a(1 - amp7, cps * 7, gsine)
  a8:a = oscili:a(1 - amp8, cps * 8, gsine)
  a9:a = oscili:a(1 - amp9, cps * 9, gsine)
  a10:a = oscili:a(1 - amp10, cps * 10, gsine)
  a11:a = oscili:a(1 - amp11, cps * 11, gsine)
  a12:a = oscili:a(1 - amp12, cps * 12, gsine)
  a13:a = oscili:a(1 - amp13, cps * 13, gsine)
  a14:a = oscili:a(1 - amp14, cps * 14, gsine)
  a15:a = oscili:a(1 - amp15, cps * 15, gsine)
  a16:a = oscili:a(1 - amp16, cps * 16, gsine)
  sig:a = sum:a(a1, a2, a3, a4, a5, a6, a7, a8, a9, a10, a11, a12, a13, a14, a15, a16)
  env:a = expsegr:a(0.01, 0.001, 1, 0.05, 0.001)
  sig = (sig * env * gGlobAmp) / 16

  outs sig, sig
endin

instr 123
  if gk23=0 then
  turnoff
  endif
  cps:i = cpsoct(8) * p4

  iporttime:i = 0.01
  kporttime:k = linseg:k(0, iporttime, iporttime, 1, iporttime)
  amp1:k = portk(gamp1, kporttime)
  amp2:k = portk(gamp2, kporttime)
  amp3:k = portk(gamp3, kporttime)
  amp4:k = portk(gamp4, kporttime)
  amp5:k = portk(gamp5, kporttime)
  amp6:k = portk(gamp6, kporttime)
  amp7:k = portk(gamp7, kporttime)
  amp8:k = portk(gamp8, kporttime)
  amp9:k = portk(gamp9, kporttime)
  amp10:k = portk(gamp10, kporttime)
  amp11:k = portk(gamp11, kporttime)
  amp12:k = portk(gamp12, kporttime)
  amp13:k = portk(gamp13, kporttime)
  amp14:k = portk(gamp14, kporttime)
  amp15:k = portk(gamp15, kporttime)
  amp16:k = portk(gamp16, kporttime)

  a1:a = oscili:a(1 - amp1, cps, gsine)
  a2:a = oscili:a(1 - amp2, cps * 2, gsine)
  a3:a = oscili:a(1 - amp3, cps * 3, gsine)
  a4:a = oscili:a(1 - amp4, cps * 4, gsine)
  a5:a = oscili:a(1 - amp5, cps * 5, gsine)
  a6:a = oscili:a(1 - amp6, cps * 6, gsine)
  a7:a = oscili:a(1 - amp7, cps * 7, gsine)
  a8:a = oscili:a(1 - amp8, cps * 8, gsine)
  a9:a = oscili:a(1 - amp9, cps * 9, gsine)
  a10:a = oscili:a(1 - amp10, cps * 10, gsine)
  a11:a = oscili:a(1 - amp11, cps * 11, gsine)
  a12:a = oscili:a(1 - amp12, cps * 12, gsine)
  a13:a = oscili:a(1 - amp13, cps * 13, gsine)
  a14:a = oscili:a(1 - amp14, cps * 14, gsine)
  a15:a = oscili:a(1 - amp15, cps * 15, gsine)
  a16:a = oscili:a(1 - amp16, cps * 16, gsine)
  sig:a = sum:a(a1, a2, a3, a4, a5, a6, a7, a8, a9, a10, a11, a12, a13, a14, a15, a16)
  env:a = expsegr:a(0.01, 0.001, 1, 0.05, 0.001)
  sig = (sig * env * gGlobAmp) / 16

  outs sig, sig
endin

instr 124
  if gk24=0 then
  turnoff
  endif
  cps:i = cpsoct(8) * p4

  iporttime:i = 0.01
  kporttime:k = linseg:k(0, iporttime, iporttime, 1, iporttime)
  amp1:k = portk(gamp1, kporttime)
  amp2:k = portk(gamp2, kporttime)
  amp3:k = portk(gamp3, kporttime)
  amp4:k = portk(gamp4, kporttime)
  amp5:k = portk(gamp5, kporttime)
  amp6:k = portk(gamp6, kporttime)
  amp7:k = portk(gamp7, kporttime)
  amp8:k = portk(gamp8, kporttime)
  amp9:k = portk(gamp9, kporttime)
  amp10:k = portk(gamp10, kporttime)
  amp11:k = portk(gamp11, kporttime)
  amp12:k = portk(gamp12, kporttime)
  amp13:k = portk(gamp13, kporttime)
  amp14:k = portk(gamp14, kporttime)
  amp15:k = portk(gamp15, kporttime)
  amp16:k = portk(gamp16, kporttime)

  a1:a = oscili:a(1 - amp1, cps, gsine)
  a2:a = oscili:a(1 - amp2, cps * 2, gsine)
  a3:a = oscili:a(1 - amp3, cps * 3, gsine)
  a4:a = oscili:a(1 - amp4, cps * 4, gsine)
  a5:a = oscili:a(1 - amp5, cps * 5, gsine)
  a6:a = oscili:a(1 - amp6, cps * 6, gsine)
  a7:a = oscili:a(1 - amp7, cps * 7, gsine)
  a8:a = oscili:a(1 - amp8, cps * 8, gsine)
  a9:a = oscili:a(1 - amp9, cps * 9, gsine)
  a10:a = oscili:a(1 - amp10, cps * 10, gsine)
  a11:a = oscili:a(1 - amp11, cps * 11, gsine)
  a12:a = oscili:a(1 - amp12, cps * 12, gsine)
  a13:a = oscili:a(1 - amp13, cps * 13, gsine)
  a14:a = oscili:a(1 - amp14, cps * 14, gsine)
  a15:a = oscili:a(1 - amp15, cps * 15, gsine)
  a16:a = oscili:a(1 - amp16, cps * 16, gsine)
  sig:a = sum:a(a1, a2, a3, a4, a5, a6, a7, a8, a9, a10, a11, a12, a13, a14, a15, a16)
  env:a = expsegr:a(0.01, 0.001, 1, 0.05, 0.001)
  sig = (sig * env * gGlobAmp) / 16

  outs sig, sig
endin

instr 125
  if gk25=0 then
  turnoff
  endif
  cps:i = cpsoct(8) * p4

  iporttime:i = 0.01
  kporttime:k = linseg:k(0, iporttime, iporttime, 1, iporttime)
  amp1:k = portk(gamp1, kporttime)
  amp2:k = portk(gamp2, kporttime)
  amp3:k = portk(gamp3, kporttime)
  amp4:k = portk(gamp4, kporttime)
  amp5:k = portk(gamp5, kporttime)
  amp6:k = portk(gamp6, kporttime)
  amp7:k = portk(gamp7, kporttime)
  amp8:k = portk(gamp8, kporttime)
  amp9:k = portk(gamp9, kporttime)
  amp10:k = portk(gamp10, kporttime)
  amp11:k = portk(gamp11, kporttime)
  amp12:k = portk(gamp12, kporttime)
  amp13:k = portk(gamp13, kporttime)
  amp14:k = portk(gamp14, kporttime)
  amp15:k = portk(gamp15, kporttime)
  amp16:k = portk(gamp16, kporttime)

  a1:a = oscili:a(1 - amp1, cps, gsine)
  a2:a = oscili:a(1 - amp2, cps * 2, gsine)
  a3:a = oscili:a(1 - amp3, cps * 3, gsine)
  a4:a = oscili:a(1 - amp4, cps * 4, gsine)
  a5:a = oscili:a(1 - amp5, cps * 5, gsine)
  a6:a = oscili:a(1 - amp6, cps * 6, gsine)
  a7:a = oscili:a(1 - amp7, cps * 7, gsine)
  a8:a = oscili:a(1 - amp8, cps * 8, gsine)
  a9:a = oscili:a(1 - amp9, cps * 9, gsine)
  a10:a = oscili:a(1 - amp10, cps * 10, gsine)
  a11:a = oscili:a(1 - amp11, cps * 11, gsine)
  a12:a = oscili:a(1 - amp12, cps * 12, gsine)
  a13:a = oscili:a(1 - amp13, cps * 13, gsine)
  a14:a = oscili:a(1 - amp14, cps * 14, gsine)
  a15:a = oscili:a(1 - amp15, cps * 15, gsine)
  a16:a = oscili:a(1 - amp16, cps * 16, gsine)
  sig:a = sum:a(a1, a2, a3, a4, a5, a6, a7, a8, a9, a10, a11, a12, a13, a14, a15, a16)
  env:a = expsegr:a(0.01, 0.001, 1, 0.05, 0.001)
  sig = (sig * env * gGlobAmp) / 16

  outs sig, sig
endin

instr 126
  if gk26=0 then
  turnoff
  endif
  cps:i = cpsoct(8) * p4

  iporttime:i = 0.01
  kporttime:k = linseg:k(0, iporttime, iporttime, 1, iporttime)
  amp1:k = portk(gamp1, kporttime)
  amp2:k = portk(gamp2, kporttime)
  amp3:k = portk(gamp3, kporttime)
  amp4:k = portk(gamp4, kporttime)
  amp5:k = portk(gamp5, kporttime)
  amp6:k = portk(gamp6, kporttime)
  amp7:k = portk(gamp7, kporttime)
  amp8:k = portk(gamp8, kporttime)
  amp9:k = portk(gamp9, kporttime)
  amp10:k = portk(gamp10, kporttime)
  amp11:k = portk(gamp11, kporttime)
  amp12:k = portk(gamp12, kporttime)
  amp13:k = portk(gamp13, kporttime)
  amp14:k = portk(gamp14, kporttime)
  amp15:k = portk(gamp15, kporttime)
  amp16:k = portk(gamp16, kporttime)

  a1:a = oscili:a(1 - amp1, cps, gsine)
  a2:a = oscili:a(1 - amp2, cps * 2, gsine)
  a3:a = oscili:a(1 - amp3, cps * 3, gsine)
  a4:a = oscili:a(1 - amp4, cps * 4, gsine)
  a5:a = oscili:a(1 - amp5, cps * 5, gsine)
  a6:a = oscili:a(1 - amp6, cps * 6, gsine)
  a7:a = oscili:a(1 - amp7, cps * 7, gsine)
  a8:a = oscili:a(1 - amp8, cps * 8, gsine)
  a9:a = oscili:a(1 - amp9, cps * 9, gsine)
  a10:a = oscili:a(1 - amp10, cps * 10, gsine)
  a11:a = oscili:a(1 - amp11, cps * 11, gsine)
  a12:a = oscili:a(1 - amp12, cps * 12, gsine)
  a13:a = oscili:a(1 - amp13, cps * 13, gsine)
  a14:a = oscili:a(1 - amp14, cps * 14, gsine)
  a15:a = oscili:a(1 - amp15, cps * 15, gsine)
  a16:a = oscili:a(1 - amp16, cps * 16, gsine)
  sig:a = sum:a(a1, a2, a3, a4, a5, a6, a7, a8, a9, a10, a11, a12, a13, a14, a15, a16)
  env:a = expsegr:a(0.01, 0.001, 1, 0.05, 0.001)
  sig = (sig * env * gGlobAmp) / 16

  outs sig, sig
endin

instr 127
  if gk27=0 then
  turnoff
  endif
  cps:i = cpsoct(8) * p4

  iporttime:i = 0.01
  kporttime:k = linseg:k(0, iporttime, iporttime, 1, iporttime)
  amp1:k = portk(gamp1, kporttime)
  amp2:k = portk(gamp2, kporttime)
  amp3:k = portk(gamp3, kporttime)
  amp4:k = portk(gamp4, kporttime)
  amp5:k = portk(gamp5, kporttime)
  amp6:k = portk(gamp6, kporttime)
  amp7:k = portk(gamp7, kporttime)
  amp8:k = portk(gamp8, kporttime)
  amp9:k = portk(gamp9, kporttime)
  amp10:k = portk(gamp10, kporttime)
  amp11:k = portk(gamp11, kporttime)
  amp12:k = portk(gamp12, kporttime)
  amp13:k = portk(gamp13, kporttime)
  amp14:k = portk(gamp14, kporttime)
  amp15:k = portk(gamp15, kporttime)
  amp16:k = portk(gamp16, kporttime)

  a1:a = oscili:a(1 - amp1, cps, gsine)
  a2:a = oscili:a(1 - amp2, cps * 2, gsine)
  a3:a = oscili:a(1 - amp3, cps * 3, gsine)
  a4:a = oscili:a(1 - amp4, cps * 4, gsine)
  a5:a = oscili:a(1 - amp5, cps * 5, gsine)
  a6:a = oscili:a(1 - amp6, cps * 6, gsine)
  a7:a = oscili:a(1 - amp7, cps * 7, gsine)
  a8:a = oscili:a(1 - amp8, cps * 8, gsine)
  a9:a = oscili:a(1 - amp9, cps * 9, gsine)
  a10:a = oscili:a(1 - amp10, cps * 10, gsine)
  a11:a = oscili:a(1 - amp11, cps * 11, gsine)
  a12:a = oscili:a(1 - amp12, cps * 12, gsine)
  a13:a = oscili:a(1 - amp13, cps * 13, gsine)
  a14:a = oscili:a(1 - amp14, cps * 14, gsine)
  a15:a = oscili:a(1 - amp15, cps * 15, gsine)
  a16:a = oscili:a(1 - amp16, cps * 16, gsine)
  sig:a = sum:a(a1, a2, a3, a4, a5, a6, a7, a8, a9, a10, a11, a12, a13, a14, a15, a16)
  env:a = expsegr:a(0.01, 0.001, 1, 0.05, 0.001)
  sig = (sig * env * gGlobAmp) / 16

  outs sig, sig
endin

instr 128
  if gk28=0 then
  turnoff
  endif
  cps:i = cpsoct(8) * p4

  iporttime:i = 0.01
  kporttime:k = linseg:k(0, iporttime, iporttime, 1, iporttime)
  amp1:k = portk(gamp1, kporttime)
  amp2:k = portk(gamp2, kporttime)
  amp3:k = portk(gamp3, kporttime)
  amp4:k = portk(gamp4, kporttime)
  amp5:k = portk(gamp5, kporttime)
  amp6:k = portk(gamp6, kporttime)
  amp7:k = portk(gamp7, kporttime)
  amp8:k = portk(gamp8, kporttime)
  amp9:k = portk(gamp9, kporttime)
  amp10:k = portk(gamp10, kporttime)
  amp11:k = portk(gamp11, kporttime)
  amp12:k = portk(gamp12, kporttime)
  amp13:k = portk(gamp13, kporttime)
  amp14:k = portk(gamp14, kporttime)
  amp15:k = portk(gamp15, kporttime)
  amp16:k = portk(gamp16, kporttime)

  a1:a = oscili:a(1 - amp1, cps, gsine)
  a2:a = oscili:a(1 - amp2, cps * 2, gsine)
  a3:a = oscili:a(1 - amp3, cps * 3, gsine)
  a4:a = oscili:a(1 - amp4, cps * 4, gsine)
  a5:a = oscili:a(1 - amp5, cps * 5, gsine)
  a6:a = oscili:a(1 - amp6, cps * 6, gsine)
  a7:a = oscili:a(1 - amp7, cps * 7, gsine)
  a8:a = oscili:a(1 - amp8, cps * 8, gsine)
  a9:a = oscili:a(1 - amp9, cps * 9, gsine)
  a10:a = oscili:a(1 - amp10, cps * 10, gsine)
  a11:a = oscili:a(1 - amp11, cps * 11, gsine)
  a12:a = oscili:a(1 - amp12, cps * 12, gsine)
  a13:a = oscili:a(1 - amp13, cps * 13, gsine)
  a14:a = oscili:a(1 - amp14, cps * 14, gsine)
  a15:a = oscili:a(1 - amp15, cps * 15, gsine)
  a16:a = oscili:a(1 - amp16, cps * 16, gsine)
  sig:a = sum:a(a1, a2, a3, a4, a5, a6, a7, a8, a9, a10, a11, a12, a13, a14, a15, a16)
  env:a = expsegr:a(0.01, 0.001, 1, 0.05, 0.001)
  sig = (sig * env * gGlobAmp) / 16

  outs sig, sig
endin

instr 129
  if gk29=0 then
  turnoff
  endif
  cps:i = cpsoct(8) * p4

  iporttime:i = 0.01
  kporttime:k = linseg:k(0, iporttime, iporttime, 1, iporttime)
  amp1:k = portk(gamp1, kporttime)
  amp2:k = portk(gamp2, kporttime)
  amp3:k = portk(gamp3, kporttime)
  amp4:k = portk(gamp4, kporttime)
  amp5:k = portk(gamp5, kporttime)
  amp6:k = portk(gamp6, kporttime)
  amp7:k = portk(gamp7, kporttime)
  amp8:k = portk(gamp8, kporttime)
  amp9:k = portk(gamp9, kporttime)
  amp10:k = portk(gamp10, kporttime)
  amp11:k = portk(gamp11, kporttime)
  amp12:k = portk(gamp12, kporttime)
  amp13:k = portk(gamp13, kporttime)
  amp14:k = portk(gamp14, kporttime)
  amp15:k = portk(gamp15, kporttime)
  amp16:k = portk(gamp16, kporttime)

  a1:a = oscili:a(1 - amp1, cps, gsine)
  a2:a = oscili:a(1 - amp2, cps * 2, gsine)
  a3:a = oscili:a(1 - amp3, cps * 3, gsine)
  a4:a = oscili:a(1 - amp4, cps * 4, gsine)
  a5:a = oscili:a(1 - amp5, cps * 5, gsine)
  a6:a = oscili:a(1 - amp6, cps * 6, gsine)
  a7:a = oscili:a(1 - amp7, cps * 7, gsine)
  a8:a = oscili:a(1 - amp8, cps * 8, gsine)
  a9:a = oscili:a(1 - amp9, cps * 9, gsine)
  a10:a = oscili:a(1 - amp10, cps * 10, gsine)
  a11:a = oscili:a(1 - amp11, cps * 11, gsine)
  a12:a = oscili:a(1 - amp12, cps * 12, gsine)
  a13:a = oscili:a(1 - amp13, cps * 13, gsine)
  a14:a = oscili:a(1 - amp14, cps * 14, gsine)
  a15:a = oscili:a(1 - amp15, cps * 15, gsine)
  a16:a = oscili:a(1 - amp16, cps * 16, gsine)
  sig:a = sum:a(a1, a2, a3, a4, a5, a6, a7, a8, a9, a10, a11, a12, a13, a14, a15, a16)
  env:a = expsegr:a(0.01, 0.001, 1, 0.05, 0.001)
  sig = (sig * env * gGlobAmp) / 16

  outs sig, sig
endin

instr 130
  if gk30=0 then
  turnoff
  endif
  cps:i = cpsoct(8) * p4

  iporttime:i = 0.01
  kporttime:k = linseg:k(0, iporttime, iporttime, 1, iporttime)
  amp1:k = portk(gamp1, kporttime)
  amp2:k = portk(gamp2, kporttime)
  amp3:k = portk(gamp3, kporttime)
  amp4:k = portk(gamp4, kporttime)
  amp5:k = portk(gamp5, kporttime)
  amp6:k = portk(gamp6, kporttime)
  amp7:k = portk(gamp7, kporttime)
  amp8:k = portk(gamp8, kporttime)
  amp9:k = portk(gamp9, kporttime)
  amp10:k = portk(gamp10, kporttime)
  amp11:k = portk(gamp11, kporttime)
  amp12:k = portk(gamp12, kporttime)
  amp13:k = portk(gamp13, kporttime)
  amp14:k = portk(gamp14, kporttime)
  amp15:k = portk(gamp15, kporttime)
  amp16:k = portk(gamp16, kporttime)

  a1:a = oscili:a(1 - amp1, cps, gsine)
  a2:a = oscili:a(1 - amp2, cps * 2, gsine)
  a3:a = oscili:a(1 - amp3, cps * 3, gsine)
  a4:a = oscili:a(1 - amp4, cps * 4, gsine)
  a5:a = oscili:a(1 - amp5, cps * 5, gsine)
  a6:a = oscili:a(1 - amp6, cps * 6, gsine)
  a7:a = oscili:a(1 - amp7, cps * 7, gsine)
  a8:a = oscili:a(1 - amp8, cps * 8, gsine)
  a9:a = oscili:a(1 - amp9, cps * 9, gsine)
  a10:a = oscili:a(1 - amp10, cps * 10, gsine)
  a11:a = oscili:a(1 - amp11, cps * 11, gsine)
  a12:a = oscili:a(1 - amp12, cps * 12, gsine)
  a13:a = oscili:a(1 - amp13, cps * 13, gsine)
  a14:a = oscili:a(1 - amp14, cps * 14, gsine)
  a15:a = oscili:a(1 - amp15, cps * 15, gsine)
  a16:a = oscili:a(1 - amp16, cps * 16, gsine)
  sig:a = sum:a(a1, a2, a3, a4, a5, a6, a7, a8, a9, a10, a11, a12, a13, a14, a15, a16)
  env:a = expsegr:a(0.01, 0.001, 1, 0.05, 0.001)
  sig = (sig * env * gGlobAmp) / 16

  outs sig, sig
endin

instr 131
  if gk31=0 then
  turnoff
  endif
  cps:i = cpsoct(8) * p4

  iporttime:i = 0.01
  kporttime:k = linseg:k(0, iporttime, iporttime, 1, iporttime)
  amp1:k = portk(gamp1, kporttime)
  amp2:k = portk(gamp2, kporttime)
  amp3:k = portk(gamp3, kporttime)
  amp4:k = portk(gamp4, kporttime)
  amp5:k = portk(gamp5, kporttime)
  amp6:k = portk(gamp6, kporttime)
  amp7:k = portk(gamp7, kporttime)
  amp8:k = portk(gamp8, kporttime)
  amp9:k = portk(gamp9, kporttime)
  amp10:k = portk(gamp10, kporttime)
  amp11:k = portk(gamp11, kporttime)
  amp12:k = portk(gamp12, kporttime)
  amp13:k = portk(gamp13, kporttime)
  amp14:k = portk(gamp14, kporttime)
  amp15:k = portk(gamp15, kporttime)
  amp16:k = portk(gamp16, kporttime)

  a1:a = oscili:a(1 - amp1, cps, gsine)
  a2:a = oscili:a(1 - amp2, cps * 2, gsine)
  a3:a = oscili:a(1 - amp3, cps * 3, gsine)
  a4:a = oscili:a(1 - amp4, cps * 4, gsine)
  a5:a = oscili:a(1 - amp5, cps * 5, gsine)
  a6:a = oscili:a(1 - amp6, cps * 6, gsine)
  a7:a = oscili:a(1 - amp7, cps * 7, gsine)
  a8:a = oscili:a(1 - amp8, cps * 8, gsine)
  a9:a = oscili:a(1 - amp9, cps * 9, gsine)
  a10:a = oscili:a(1 - amp10, cps * 10, gsine)
  a11:a = oscili:a(1 - amp11, cps * 11, gsine)
  a12:a = oscili:a(1 - amp12, cps * 12, gsine)
  a13:a = oscili:a(1 - amp13, cps * 13, gsine)
  a14:a = oscili:a(1 - amp14, cps * 14, gsine)
  a15:a = oscili:a(1 - amp15, cps * 15, gsine)
  a16:a = oscili:a(1 - amp16, cps * 16, gsine)
  sig:a = sum:a(a1, a2, a3, a4, a5, a6, a7, a8, a9, a10, a11, a12, a13, a14, a15, a16)
  env:a = expsegr:a(0.01, 0.001, 1, 0.05, 0.001)
  sig = (sig * env * gGlobAmp) / 16

  outs sig, sig
endin

instr 132
  if gk32=0 then
  turnoff
  endif
  cps:i = cpsoct(8) * p4

  iporttime:i = 0.01
  kporttime:k = linseg:k(0, iporttime, iporttime, 1, iporttime)
  amp1:k = portk(gamp1, kporttime)
  amp2:k = portk(gamp2, kporttime)
  amp3:k = portk(gamp3, kporttime)
  amp4:k = portk(gamp4, kporttime)
  amp5:k = portk(gamp5, kporttime)
  amp6:k = portk(gamp6, kporttime)
  amp7:k = portk(gamp7, kporttime)
  amp8:k = portk(gamp8, kporttime)
  amp9:k = portk(gamp9, kporttime)
  amp10:k = portk(gamp10, kporttime)
  amp11:k = portk(gamp11, kporttime)
  amp12:k = portk(gamp12, kporttime)
  amp13:k = portk(gamp13, kporttime)
  amp14:k = portk(gamp14, kporttime)
  amp15:k = portk(gamp15, kporttime)
  amp16:k = portk(gamp16, kporttime)

  a1:a = oscili:a(1 - amp1, cps, gsine)
  a2:a = oscili:a(1 - amp2, cps * 2, gsine)
  a3:a = oscili:a(1 - amp3, cps * 3, gsine)
  a4:a = oscili:a(1 - amp4, cps * 4, gsine)
  a5:a = oscili:a(1 - amp5, cps * 5, gsine)
  a6:a = oscili:a(1 - amp6, cps * 6, gsine)
  a7:a = oscili:a(1 - amp7, cps * 7, gsine)
  a8:a = oscili:a(1 - amp8, cps * 8, gsine)
  a9:a = oscili:a(1 - amp9, cps * 9, gsine)
  a10:a = oscili:a(1 - amp10, cps * 10, gsine)
  a11:a = oscili:a(1 - amp11, cps * 11, gsine)
  a12:a = oscili:a(1 - amp12, cps * 12, gsine)
  a13:a = oscili:a(1 - amp13, cps * 13, gsine)
  a14:a = oscili:a(1 - amp14, cps * 14, gsine)
  a15:a = oscili:a(1 - amp15, cps * 15, gsine)
  a16:a = oscili:a(1 - amp16, cps * 16, gsine)
  sig:a = sum:a(a1, a2, a3, a4, a5, a6, a7, a8, a9, a10, a11, a12, a13, a14, a15, a16)
  env:a = expsegr:a(0.01, 0.001, 1, 0.05, 0.001)
  sig = (sig * env * gGlobAmp) / 16

  outs sig, sig
endin

instr 133
  if gk33=0 then
  turnoff
  endif
  cps:i = cpsoct(8) * p4

  iporttime:i = 0.01
  kporttime:k = linseg:k(0, iporttime, iporttime, 1, iporttime)
  amp1:k = portk(gamp1, kporttime)
  amp2:k = portk(gamp2, kporttime)
  amp3:k = portk(gamp3, kporttime)
  amp4:k = portk(gamp4, kporttime)
  amp5:k = portk(gamp5, kporttime)
  amp6:k = portk(gamp6, kporttime)
  amp7:k = portk(gamp7, kporttime)
  amp8:k = portk(gamp8, kporttime)
  amp9:k = portk(gamp9, kporttime)
  amp10:k = portk(gamp10, kporttime)
  amp11:k = portk(gamp11, kporttime)
  amp12:k = portk(gamp12, kporttime)
  amp13:k = portk(gamp13, kporttime)
  amp14:k = portk(gamp14, kporttime)
  amp15:k = portk(gamp15, kporttime)
  amp16:k = portk(gamp16, kporttime)

  a1:a = oscili:a(1 - amp1, cps, gsine)
  a2:a = oscili:a(1 - amp2, cps * 2, gsine)
  a3:a = oscili:a(1 - amp3, cps * 3, gsine)
  a4:a = oscili:a(1 - amp4, cps * 4, gsine)
  a5:a = oscili:a(1 - amp5, cps * 5, gsine)
  a6:a = oscili:a(1 - amp6, cps * 6, gsine)
  a7:a = oscili:a(1 - amp7, cps * 7, gsine)
  a8:a = oscili:a(1 - amp8, cps * 8, gsine)
  a9:a = oscili:a(1 - amp9, cps * 9, gsine)
  a10:a = oscili:a(1 - amp10, cps * 10, gsine)
  a11:a = oscili:a(1 - amp11, cps * 11, gsine)
  a12:a = oscili:a(1 - amp12, cps * 12, gsine)
  a13:a = oscili:a(1 - amp13, cps * 13, gsine)
  a14:a = oscili:a(1 - amp14, cps * 14, gsine)
  a15:a = oscili:a(1 - amp15, cps * 15, gsine)
  a16:a = oscili:a(1 - amp16, cps * 16, gsine)
  sig:a = sum:a(a1, a2, a3, a4, a5, a6, a7, a8, a9, a10, a11, a12, a13, a14, a15, a16)
  env:a = expsegr:a(0.01, 0.001, 1, 0.05, 0.001)
  sig = (sig * env * gGlobAmp) / 16

  outs sig, sig
endin

instr 134
  if gk34=0 then
  turnoff
  endif
  cps:i = cpsoct(8) * p4

  iporttime:i = 0.01
  kporttime:k = linseg:k(0, iporttime, iporttime, 1, iporttime)
  amp1:k = portk(gamp1, kporttime)
  amp2:k = portk(gamp2, kporttime)
  amp3:k = portk(gamp3, kporttime)
  amp4:k = portk(gamp4, kporttime)
  amp5:k = portk(gamp5, kporttime)
  amp6:k = portk(gamp6, kporttime)
  amp7:k = portk(gamp7, kporttime)
  amp8:k = portk(gamp8, kporttime)
  amp9:k = portk(gamp9, kporttime)
  amp10:k = portk(gamp10, kporttime)
  amp11:k = portk(gamp11, kporttime)
  amp12:k = portk(gamp12, kporttime)
  amp13:k = portk(gamp13, kporttime)
  amp14:k = portk(gamp14, kporttime)
  amp15:k = portk(gamp15, kporttime)
  amp16:k = portk(gamp16, kporttime)

  a1:a = oscili:a(1 - amp1, cps, gsine)
  a2:a = oscili:a(1 - amp2, cps * 2, gsine)
  a3:a = oscili:a(1 - amp3, cps * 3, gsine)
  a4:a = oscili:a(1 - amp4, cps * 4, gsine)
  a5:a = oscili:a(1 - amp5, cps * 5, gsine)
  a6:a = oscili:a(1 - amp6, cps * 6, gsine)
  a7:a = oscili:a(1 - amp7, cps * 7, gsine)
  a8:a = oscili:a(1 - amp8, cps * 8, gsine)
  a9:a = oscili:a(1 - amp9, cps * 9, gsine)
  a10:a = oscili:a(1 - amp10, cps * 10, gsine)
  a11:a = oscili:a(1 - amp11, cps * 11, gsine)
  a12:a = oscili:a(1 - amp12, cps * 12, gsine)
  a13:a = oscili:a(1 - amp13, cps * 13, gsine)
  a14:a = oscili:a(1 - amp14, cps * 14, gsine)
  a15:a = oscili:a(1 - amp15, cps * 15, gsine)
  a16:a = oscili:a(1 - amp16, cps * 16, gsine)
  sig:a = sum:a(a1, a2, a3, a4, a5, a6, a7, a8, a9, a10, a11, a12, a13, a14, a15, a16)
  env:a = expsegr:a(0.01, 0.001, 1, 0.05, 0.001)
  sig = (sig * env * gGlobAmp) / 16

  outs sig, sig
endin

instr 135
  if gk35=0 then
  turnoff
  endif
  cps:i = cpsoct(8) * p4

  iporttime:i = 0.01
  kporttime:k = linseg:k(0, iporttime, iporttime, 1, iporttime)
  amp1:k = portk(gamp1, kporttime)
  amp2:k = portk(gamp2, kporttime)
  amp3:k = portk(gamp3, kporttime)
  amp4:k = portk(gamp4, kporttime)
  amp5:k = portk(gamp5, kporttime)
  amp6:k = portk(gamp6, kporttime)
  amp7:k = portk(gamp7, kporttime)
  amp8:k = portk(gamp8, kporttime)
  amp9:k = portk(gamp9, kporttime)
  amp10:k = portk(gamp10, kporttime)
  amp11:k = portk(gamp11, kporttime)
  amp12:k = portk(gamp12, kporttime)
  amp13:k = portk(gamp13, kporttime)
  amp14:k = portk(gamp14, kporttime)
  amp15:k = portk(gamp15, kporttime)
  amp16:k = portk(gamp16, kporttime)

  a1:a = oscili:a(1 - amp1, cps, gsine)
  a2:a = oscili:a(1 - amp2, cps * 2, gsine)
  a3:a = oscili:a(1 - amp3, cps * 3, gsine)
  a4:a = oscili:a(1 - amp4, cps * 4, gsine)
  a5:a = oscili:a(1 - amp5, cps * 5, gsine)
  a6:a = oscili:a(1 - amp6, cps * 6, gsine)
  a7:a = oscili:a(1 - amp7, cps * 7, gsine)
  a8:a = oscili:a(1 - amp8, cps * 8, gsine)
  a9:a = oscili:a(1 - amp9, cps * 9, gsine)
  a10:a = oscili:a(1 - amp10, cps * 10, gsine)
  a11:a = oscili:a(1 - amp11, cps * 11, gsine)
  a12:a = oscili:a(1 - amp12, cps * 12, gsine)
  a13:a = oscili:a(1 - amp13, cps * 13, gsine)
  a14:a = oscili:a(1 - amp14, cps * 14, gsine)
  a15:a = oscili:a(1 - amp15, cps * 15, gsine)
  a16:a = oscili:a(1 - amp16, cps * 16, gsine)
  sig:a = sum:a(a1, a2, a3, a4, a5, a6, a7, a8, a9, a10, a11, a12, a13, a14, a15, a16)
  env:a = expsegr:a(0.01, 0.001, 1, 0.05, 0.001)
  sig = (sig * env * gGlobAmp) / 16

  outs sig, sig
endin

instr 136
  if gk36=0 then
  turnoff
  endif
  cps:i = cpsoct(8) * p4

  iporttime:i = 0.01
  kporttime:k = linseg:k(0, iporttime, iporttime, 1, iporttime)
  amp1:k = portk(gamp1, kporttime)
  amp2:k = portk(gamp2, kporttime)
  amp3:k = portk(gamp3, kporttime)
  amp4:k = portk(gamp4, kporttime)
  amp5:k = portk(gamp5, kporttime)
  amp6:k = portk(gamp6, kporttime)
  amp7:k = portk(gamp7, kporttime)
  amp8:k = portk(gamp8, kporttime)
  amp9:k = portk(gamp9, kporttime)
  amp10:k = portk(gamp10, kporttime)
  amp11:k = portk(gamp11, kporttime)
  amp12:k = portk(gamp12, kporttime)
  amp13:k = portk(gamp13, kporttime)
  amp14:k = portk(gamp14, kporttime)
  amp15:k = portk(gamp15, kporttime)
  amp16:k = portk(gamp16, kporttime)

  a1:a = oscili:a(1 - amp1, cps, gsine)
  a2:a = oscili:a(1 - amp2, cps * 2, gsine)
  a3:a = oscili:a(1 - amp3, cps * 3, gsine)
  a4:a = oscili:a(1 - amp4, cps * 4, gsine)
  a5:a = oscili:a(1 - amp5, cps * 5, gsine)
  a6:a = oscili:a(1 - amp6, cps * 6, gsine)
  a7:a = oscili:a(1 - amp7, cps * 7, gsine)
  a8:a = oscili:a(1 - amp8, cps * 8, gsine)
  a9:a = oscili:a(1 - amp9, cps * 9, gsine)
  a10:a = oscili:a(1 - amp10, cps * 10, gsine)
  a11:a = oscili:a(1 - amp11, cps * 11, gsine)
  a12:a = oscili:a(1 - amp12, cps * 12, gsine)
  a13:a = oscili:a(1 - amp13, cps * 13, gsine)
  a14:a = oscili:a(1 - amp14, cps * 14, gsine)
  a15:a = oscili:a(1 - amp15, cps * 15, gsine)
  a16:a = oscili:a(1 - amp16, cps * 16, gsine)
  sig:a = sum:a(a1, a2, a3, a4, a5, a6, a7, a8, a9, a10, a11, a12, a13, a14, a15, a16)
  env:a = expsegr:a(0.01, 0.001, 1, 0.05, 0.001)
  sig = (sig * env * gGlobAmp) / 16

  outs sig, sig
endin

instr 137
  if gk37=0 then
  turnoff
  endif
  cps:i = cpsoct(8) * p4

  iporttime:i = 0.01
  kporttime:k = linseg:k(0, iporttime, iporttime, 1, iporttime)
  amp1:k = portk(gamp1, kporttime)
  amp2:k = portk(gamp2, kporttime)
  amp3:k = portk(gamp3, kporttime)
  amp4:k = portk(gamp4, kporttime)
  amp5:k = portk(gamp5, kporttime)
  amp6:k = portk(gamp6, kporttime)
  amp7:k = portk(gamp7, kporttime)
  amp8:k = portk(gamp8, kporttime)
  amp9:k = portk(gamp9, kporttime)
  amp10:k = portk(gamp10, kporttime)
  amp11:k = portk(gamp11, kporttime)
  amp12:k = portk(gamp12, kporttime)
  amp13:k = portk(gamp13, kporttime)
  amp14:k = portk(gamp14, kporttime)
  amp15:k = portk(gamp15, kporttime)
  amp16:k = portk(gamp16, kporttime)

  a1:a = oscili:a(1 - amp1, cps, gsine)
  a2:a = oscili:a(1 - amp2, cps * 2, gsine)
  a3:a = oscili:a(1 - amp3, cps * 3, gsine)
  a4:a = oscili:a(1 - amp4, cps * 4, gsine)
  a5:a = oscili:a(1 - amp5, cps * 5, gsine)
  a6:a = oscili:a(1 - amp6, cps * 6, gsine)
  a7:a = oscili:a(1 - amp7, cps * 7, gsine)
  a8:a = oscili:a(1 - amp8, cps * 8, gsine)
  a9:a = oscili:a(1 - amp9, cps * 9, gsine)
  a10:a = oscili:a(1 - amp10, cps * 10, gsine)
  a11:a = oscili:a(1 - amp11, cps * 11, gsine)
  a12:a = oscili:a(1 - amp12, cps * 12, gsine)
  a13:a = oscili:a(1 - amp13, cps * 13, gsine)
  a14:a = oscili:a(1 - amp14, cps * 14, gsine)
  a15:a = oscili:a(1 - amp15, cps * 15, gsine)
  a16:a = oscili:a(1 - amp16, cps * 16, gsine)
  sig:a = sum:a(a1, a2, a3, a4, a5, a6, a7, a8, a9, a10, a11, a12, a13, a14, a15, a16)
  env:a = expsegr:a(0.01, 0.001, 1, 0.05, 0.001)
  sig = (sig * env * gGlobAmp) / 16

  outs sig, sig
endin

instr 138
  if gk38=0 then
  turnoff
  endif
  cps:i = cpsoct(8) * p4

  iporttime:i = 0.01
  kporttime:k = linseg:k(0, iporttime, iporttime, 1, iporttime)
  amp1:k = portk(gamp1, kporttime)
  amp2:k = portk(gamp2, kporttime)
  amp3:k = portk(gamp3, kporttime)
  amp4:k = portk(gamp4, kporttime)
  amp5:k = portk(gamp5, kporttime)
  amp6:k = portk(gamp6, kporttime)
  amp7:k = portk(gamp7, kporttime)
  amp8:k = portk(gamp8, kporttime)
  amp9:k = portk(gamp9, kporttime)
  amp10:k = portk(gamp10, kporttime)
  amp11:k = portk(gamp11, kporttime)
  amp12:k = portk(gamp12, kporttime)
  amp13:k = portk(gamp13, kporttime)
  amp14:k = portk(gamp14, kporttime)
  amp15:k = portk(gamp15, kporttime)
  amp16:k = portk(gamp16, kporttime)

  a1:a = oscili:a(1 - amp1, cps, gsine)
  a2:a = oscili:a(1 - amp2, cps * 2, gsine)
  a3:a = oscili:a(1 - amp3, cps * 3, gsine)
  a4:a = oscili:a(1 - amp4, cps * 4, gsine)
  a5:a = oscili:a(1 - amp5, cps * 5, gsine)
  a6:a = oscili:a(1 - amp6, cps * 6, gsine)
  a7:a = oscili:a(1 - amp7, cps * 7, gsine)
  a8:a = oscili:a(1 - amp8, cps * 8, gsine)
  a9:a = oscili:a(1 - amp9, cps * 9, gsine)
  a10:a = oscili:a(1 - amp10, cps * 10, gsine)
  a11:a = oscili:a(1 - amp11, cps * 11, gsine)
  a12:a = oscili:a(1 - amp12, cps * 12, gsine)
  a13:a = oscili:a(1 - amp13, cps * 13, gsine)
  a14:a = oscili:a(1 - amp14, cps * 14, gsine)
  a15:a = oscili:a(1 - amp15, cps * 15, gsine)
  a16:a = oscili:a(1 - amp16, cps * 16, gsine)
  sig:a = sum:a(a1, a2, a3, a4, a5, a6, a7, a8, a9, a10, a11, a12, a13, a14, a15, a16)
  env:a = expsegr:a(0.01, 0.001, 1, 0.05, 0.001)
  sig = (sig * env * gGlobAmp) / 16

  outs sig, sig
endin

instr 139
  if gk39=0 then
  turnoff
  endif
  cps:i = cpsoct(8) * p4

  iporttime:i = 0.01
  kporttime:k = linseg:k(0, iporttime, iporttime, 1, iporttime)
  amp1:k = portk(gamp1, kporttime)
  amp2:k = portk(gamp2, kporttime)
  amp3:k = portk(gamp3, kporttime)
  amp4:k = portk(gamp4, kporttime)
  amp5:k = portk(gamp5, kporttime)
  amp6:k = portk(gamp6, kporttime)
  amp7:k = portk(gamp7, kporttime)
  amp8:k = portk(gamp8, kporttime)
  amp9:k = portk(gamp9, kporttime)
  amp10:k = portk(gamp10, kporttime)
  amp11:k = portk(gamp11, kporttime)
  amp12:k = portk(gamp12, kporttime)
  amp13:k = portk(gamp13, kporttime)
  amp14:k = portk(gamp14, kporttime)
  amp15:k = portk(gamp15, kporttime)
  amp16:k = portk(gamp16, kporttime)

  a1:a = oscili:a(1 - amp1, cps, gsine)
  a2:a = oscili:a(1 - amp2, cps * 2, gsine)
  a3:a = oscili:a(1 - amp3, cps * 3, gsine)
  a4:a = oscili:a(1 - amp4, cps * 4, gsine)
  a5:a = oscili:a(1 - amp5, cps * 5, gsine)
  a6:a = oscili:a(1 - amp6, cps * 6, gsine)
  a7:a = oscili:a(1 - amp7, cps * 7, gsine)
  a8:a = oscili:a(1 - amp8, cps * 8, gsine)
  a9:a = oscili:a(1 - amp9, cps * 9, gsine)
  a10:a = oscili:a(1 - amp10, cps * 10, gsine)
  a11:a = oscili:a(1 - amp11, cps * 11, gsine)
  a12:a = oscili:a(1 - amp12, cps * 12, gsine)
  a13:a = oscili:a(1 - amp13, cps * 13, gsine)
  a14:a = oscili:a(1 - amp14, cps * 14, gsine)
  a15:a = oscili:a(1 - amp15, cps * 15, gsine)
  a16:a = oscili:a(1 - amp16, cps * 16, gsine)
  sig:a = sum:a(a1, a2, a3, a4, a5, a6, a7, a8, a9, a10, a11, a12, a13, a14, a15, a16)
  env:a = expsegr:a(0.01, 0.001, 1, 0.05, 0.001)
  sig = (sig * env * gGlobAmp) / 16

  outs sig, sig
endin
</CsInstruments>
<CsScore>
// a phrase for the keyboard: p4 = MIDI key, p5 = velocity
i 1 0   0.57 48 100
i 1 0.6 0.57 55 80
i 1 1.2 0.57 60 90
i 1 1.8 0.57 63 85
i 1 2.4 0.57 67 95
i 1 3   0.57 72 110
i 1 3.6 0.57 70 90
i 1 4.2 1.14 67 80
</CsScore>
</CsoundSynthesizer>
