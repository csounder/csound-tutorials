<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// mcc-beating-modern.csd: Beating
// Iain McCurdy. From The Csound Catalog: Iain McCurdy Collection. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// fltk interface code

// switches                           on | off | type | width | height | x | y | opcode | ins | starttim | idur
gOnOff@global:k init 1                              // On/Off

// value display boxes    width | height | x |  y

// sliders       min   |   max | exp | type |    disp   | width | height | x | y
gcps@global:k init 440                              // Base Frequency (hertz), 50 to 5000
ggain@global:k init 0.5                             // Global Gain, 0 to 1
// kout, ihandle   flroller  "label",   min | max | step | exp | type | disp | width | height | x | y
gdtn@global:k init 3                                // Detune (hertz), -100 to 100
// set initial values for valuators

// partial strength sliders
// borders    itype, ifont, isize, iwidth, iheight, ix, iy

// text boxes      type | font | size | width | height | x |  y

// values used for partial strength sliders
height:i = 60
width:i = 20
ix:i = 100
iy:i = 205
type:i = 24
// macro used for partial strength slider to reduce code repetition. argument is a counter.

// execute macro multiple times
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
// set initial values for valuators

// sliders        min | max | exp | type | disp  | width | height | x | y
gTone1Amp@global:k init 1                           // Tone 1 Amplitude, 0 to 1
gTone2Amp@global:k init 1                           // Tone 2 Amplitude, 0 to 1

// borders    itype, ifont, isize, iwidth, iheight, ix, iy

// general_text_settings   size | font |  align | red | green | blue

// button banks    type | numx | numy | width | height | x | y | opcode | ins | starttim | dur
ginterval@global:k init 0
// general_text_settings   size | font |  align | red | green | blue

// text boxes      type | font | size | width | height | x |  y

// borders    itype, ifont, isize, iwidth, iheight, ix, iy

// general_text_settings   size | font |  align | red | green | blue

// button banks   type | numx | numy | width | height | x | y | opcode | ins | starttim | dur
gmode@global:k init 0
// general_text_settings   size | font |  align | red | green | blue

// text boxes      type | font | size | width | height | x |  y

// instructions and info panel

// text boxes            type | font | size | width | height | x | y

// end of fltk interface code
gsine@global:i = ftgen(0, 0, 131072, 10, 1)         // sine wave
gintervals@global:i = ftgen(0, 0, 4, -2, 1, 2, 3 / 2, 4 / 3) // table of just intonation intervals
instr 1
  if gOnOff=0 then                                  // if on/off button is off...
  turnoff                                           // turn this instrument off immediately
  endif                                             // end of conditional branching
  iporttime:i = 0.05                                // portamento time
  kporttime:k = linseg:k(0, 0.001, iporttime, 1, iporttime) // ramping up function for portamento time
  amp1:k = portk(gamp1, kporttime)                  // apply portamento to slider variable
  amp2:k = portk(gamp2, kporttime)                  // apply portamento to slider variable
  amp3:k = portk(gamp3, kporttime)                  // apply portamento to slider variable
  amp4:k = portk(gamp4, kporttime)                  // apply portamento to slider variable
  amp5:k = portk(gamp5, kporttime)                  // apply portamento to slider variable
  amp6:k = portk(gamp6, kporttime)                  // apply portamento to slider variable
  amp7:k = portk(gamp7, kporttime)                  // apply portamento to slider variable
  amp8:k = portk(gamp8, kporttime)                  // apply portamento to slider variable
  amp9:k = portk(gamp9, kporttime)                  // apply portamento to slider variable
  amp10:k = portk(gamp10, kporttime)                // apply portamento to slider variable
  amp11:k = portk(gamp11, kporttime)                // apply portamento to slider variable
  amp12:k = portk(gamp12, kporttime)                // apply portamento to slider variable
  amp13:k = portk(gamp13, kporttime)                // apply portamento to slider variable
  amp14:k = portk(gamp14, kporttime)                // apply portamento to slider variable
  amp15:k = portk(gamp15, kporttime)                // apply portamento to slider variable
  amp16:k = portk(gamp16, kporttime)                // apply portamento to slider variable
  cps:k = portk(gcps, kporttime)                    // apply portamento to slider variable
  Tone1Amp:k = portk(gTone1Amp, kporttime)          // apply portamento to slider variable
  Tone2Amp:k = portk(gTone2Amp, kporttime)          // apply portamento to slider variable
  kgain:k = portk(ggain, kporttime)                 // apply portamento to slider variable
  cps1:k = cps                                      // pitch (in cycles per second) of first tone
  interval:k = table:k(ginterval, gintervals)       // interval by which second tone will be transposed
  cps2:k = (cps * interval) + gdtn                  // pitch (in cycles per second) pf second tone
  a1_1:a = poscil3:a(1 - amp1, cps1, gsine)         // create oscillator for partial of first additive synthesis tone
  a1_2:a = poscil3:a(1 - amp2, cps1 * 2, gsine)     // create oscillator for partial of first additive synthesis tone
  a1_3:a = poscil3:a(1 - amp3, cps1 * 3, gsine)     // create oscillator for partial of first additive synthesis tone
  a1_4:a = poscil3:a(1 - amp4, cps1 * 4, gsine)     // create oscillator for partial of first additive synthesis tone
  a1_5:a = poscil3:a(1 - amp5, cps1 * 5, gsine)     // create oscillator for partial of first additive synthesis tone
  a1_6:a = poscil3:a(1 - amp6, cps1 * 6, gsine)     // create oscillator for partial of first additive synthesis tone
  a1_7:a = poscil3:a(1 - amp7, cps1 * 7, gsine)     // create oscillator for partial of first additive synthesis tone
  a1_8:a = poscil3:a(1 - amp8, cps1 * 8, gsine)     // create oscillator for partial of first additive synthesis tone
  a1_9:a = poscil3:a(1 - amp9, cps1 * 9, gsine)     // create oscillator for partial of first additive synthesis tone
  a1_10:a = poscil3:a(1 - amp10, cps1 * 10, gsine)  // create oscillator for partial of first additive synthesis tone
  a1_11:a = poscil3:a(1 - amp11, cps1 * 11, gsine)  // create oscillator for partial of first additive synthesis tone
  a1_12:a = poscil3:a(1 - amp12, cps1 * 12, gsine)  // create oscillator for partial of first additive synthesis tone
  a1_13:a = poscil3:a(1 - amp13, cps1 * 13, gsine)  // create oscillator for partial of first additive synthesis tone
  a1_14:a = poscil3:a(1 - amp14, cps1 * 14, gsine)  // create oscillator for partial of first additive synthesis tone
  a1_15:a = poscil3:a(1 - amp15, cps1 * 15, gsine)  // create oscillator for partial of first additive synthesis tone
  a1_16:a = poscil3:a(1 - amp16, cps1 * 16, gsine)  // create oscillator for partial of first additive synthesis tone
  a1:a = sum:a(a1_1, a1_2, a1_3, a1_4, a1_5, a1_6, a1_7, a1_8, a1_9, a1_10, a1_11, a1_12, a1_13, a1_14, a1_15, a1_16) // sum (mix) all partials of first tone
  a2_1:a = poscil3:a(1 - amp1, cps2, gsine)         // create oscillator for partial of second additive synthesis tone
  a2_2:a = poscil3:a(1 - amp2, cps2 * 2, gsine)     // create oscillator for partial of second additive synthesis tone
  a2_3:a = poscil3:a(1 - amp3, cps2 * 3, gsine)     // create oscillator for partial of second additive synthesis tone
  a2_4:a = poscil3:a(1 - amp4, cps2 * 4, gsine)     // create oscillator for partial of second additive synthesis tone
  a2_5:a = poscil3:a(1 - amp5, cps2 * 5, gsine)     // create oscillator for partial of second additive synthesis tone
  a2_6:a = poscil3:a(1 - amp6, cps2 * 6, gsine)     // create oscillator for partial of second additive synthesis tone
  a2_7:a = poscil3:a(1 - amp7, cps2 * 7, gsine)     // create oscillator for partial of second additive synthesis tone
  a2_8:a = poscil3:a(1 - amp8, cps2 * 8, gsine)     // create oscillator for partial of second additive synthesis tone
  a2_9:a = poscil3:a(1 - amp9, cps2 * 9, gsine)     // create oscillator for partial of second additive synthesis tone
  a2_10:a = poscil3:a(1 - amp10, cps2 * 10, gsine)  // create oscillator for partial of second additive synthesis tone
  a2_11:a = poscil3:a(1 - amp11, cps2 * 11, gsine)  // create oscillator for partial of second additive synthesis tone
  a2_12:a = poscil3:a(1 - amp12, cps2 * 12, gsine)  // create oscillator for partial of second additive synthesis tone
  a2_13:a = poscil3:a(1 - amp13, cps2 * 13, gsine)  // create oscillator for partial of second additive synthesis tone
  a2_14:a = poscil3:a(1 - amp14, cps2 * 14, gsine)  // create oscillator for partial of second additive synthesis tone
  a2_15:a = poscil3:a(1 - amp15, cps2 * 15, gsine)  // create oscillator for partial of second additive synthesis tone
  a2_16:a = poscil3:a(1 - amp16, cps2 * 16, gsine)  // create oscillator for partial of second additive synthesis tone
  a2:a = sum:a(a2_1, a2_2, a2_3, a2_4, a2_5, a2_6, a2_7, a2_8, a2_9, a2_10, a2_11, a2_12, a2_13, a2_14, a2_15, a2_16) // sum (mix) all partials of second tone
  if gmode == 0 then                                // if mono mix mode is selected...
  mix:a = sum:a(a1 * Tone1Amp, a2 * Tone2Amp)       // mix the two tones
  mix = (mix * kgain) / 16                          // RESCALE AMPLTUDE WITH 'Gain' SLIDER AND ALSO SCALE AMPLITUDE DOWN TO COMPENSATE FOR THE SUMMATION OF THE 16 PARTIALS
  outs mix, mix                                     // send mix of two tones to each speaker
  else                                              // else (binaural mode is selected)...
  a1 = (a1 * Tone1Amp * kgain) / 16                 // rescale ampltude of tone 1 with 'tone 1 amplitude' slider and also scale amplitude down to compensate for the summation of the 16 partials
  a2 = (a2 * Tone2Amp * kgain) / 16                 // rescale ampltude of tone 2 with 'tone 2 amplitude' slider and also scale amplitude down to compensate for the summation of the 16 partials
  outs a1, a2                                       // send tone 1 and tone 2 separately to the left and right speakers
  endif                                             // end of conditional branching
endin
</CsInstruments>
<CsScore>
i 1 0 14
</CsScore>
</CsoundSynthesizer>
