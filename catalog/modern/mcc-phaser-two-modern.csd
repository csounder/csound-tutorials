<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// mcc-phaser-two-modern.csd: phaser2
// Iain McCurdy. From The Csound Catalog: Iain McCurdy Collection. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// fltk interface code
// label       | width | height | x | y
// switches      on | off | type | width | height | x | y | opcode | ins | starttim | dur
gOnOff@global:k init 1                    // On/Off(MIDI)
gq2one@global:k init 0                    // To '1'
gsep2one@global:k init 0                  // To '1'
gbal@global:k init 0                      // Balance

// general_text_settings   size | font |  align | red | green | blue

// button banks     type | numx | numy | width | height | x | y | opcode | ins | starttim | dur
ginput@global:k init 0
// general_text_settings   size | font |  align | red | green | blue

// text boxes      type | font | size | width | height | x |  y

// value_display_boxes  width | height | x | y

// sliders       min  |   max   | exp | type |   disp     | width | height | x |  y
gfreq@global:k init 1174                  // Frequency, 20 to 20000
gkq@global:k init 1                       // Q, 0.001 to 400
gsep@global:k init 1                      // Separation, 0 to 2
gfeedback@global:k init 0.87              // Feedback, -0.999 to 0.999
gampscale@global:k init 1                 // Amplitude, 0.001 to 2
gingain@global:k init 0                   // Live Input Gain, 0 to 1
// counters     min |  max | STEP1 | STEP2 | type | width | height | x | y | opcode
gord@global:k init 8                      // No. of Ordinates, 1 to 2499
gmode@global:k init 2                     // Mode, 1 to 2

// instructions and info panel

// text boxes            type | font | size | width | height | x | y

// end of fltk interface code
instr 3                                   // generates input audio
  if ginput == 0 then                     // IF INPUT 'Seashore' IS SELECTED...
  gsigL@global:a, gsigR@global:a diskin2 "Seashore.wav", 1, 0, 1 // generate 2 audio signals from a stereo sound file (note the use of global variables)
  elseif ginput == 1 then                 // IF INPUT 'Live' IS SELECTED...
  sigL:a = diskin2:a("fox.wav", 1, 0, 1)  // the live input
  sigR:a = sigL
  gsigL = sigL * gingain                  // SCALE USING 'Input Gain' SLIDER
  gsigR = sigR * gingain                  // SCALE USING 'Input Gain' SLIDER ;END OF CONDITIONAL BRANCHING
  else                                    // otherwise...
  kint:k = rspline:k(0.01, 0.2, 0.1, 0.5) // interval between impulses is randomised slightly
  sig:a = mpulse(4, kint)                 // generate impulses
  cfoct:k = randomi:k(6, 12, 2)           // generate random values for filter cutoff frequency (oct format)
  sig = butlp(sig, cpsoct(cfoct))         // lowpass filter stream of clicks
  kpan:k = rspline:k(0, 1, 0.1, 0.3)      // random auto-panning value
  gsigL, gsigR pan2 sig, kpan             // create stereo panned version
  endif
endin

instr 1                                   // FLTK or MIDI
  porttime:k = linseg:k(0, 0.01, 0.01)    // create a variable that will be used for portamento time
  MIDIActiveValue:i = 1                   // if MIDI activated
  iMIDIflag:i = (p4 > 0 ? 1 : 0)          // if fltk activated

  cps:i = (p4 > 0 ? cpsmidinn(p4) : 220)  // read MIDI pitch values - this value can be mapped to grain density and/or pitch depending on the setting of the MIDI mapping switches
  kMIDIflag:k init iMIDIflag
  if gOnOff=0 && kMIDIflag=0 then         // sense fltk on/off switch & whether this is a MIDI note its status will be ignored
  turnoff                                 // turnoff this instrument immediately
  endif                                   // end of this conditional branch
  if kMIDIflag=1 then                     // if this is a MIDI activated note...
  freq:k = cps                            // map MIDI note value to frequency
  else                                    // otherwise...
  freq = portk(gfreq, porttime, i(gfreq)) // smooth movement of slider variable to create frequency
  endif                                   // end of this conditional branch
  if kMIDIflag=1 && ginput == 2 then      // if this is a MIDI activated note and impulses is chosen as the input sound
  kint:k = rspline:k(0.01, 0.2, 0.1, 0.5) // interval between impulses is randomised slightly
  sig:a = mpulse(4, kint)                 // generate impulses
  cfoct:k = randomi:k(6, 12, 2)           // generate random values for filter cutoff frequency (oct format)
  sig = butlp(sig, cpsoct(cfoct))         // lowpass filter stream of clicks
  kpan:k = rspline:k(0, 1, 0.1, 0.3)      // random auto-panning value
  sigL:a, sigR:a pan2 sig, kpan           // create stereo panned version
  else                                    // otherwise use audio from instr 3
  sigL = gsigL
  sigR = gsigR
  endif
  kSwitch:k = changed(gord, gmode)        // GENERATE A MOMENTARY '1' PULSE IN OUTPUT 'kSwitch' IF ANY OF THE SCANNED INPUT VARIABLES CHANGE. (OUTPUT 'kSwitch' IS NORMALLY ZERO)
  if kSwitch=1 then                       // if i-rate variable change trigger is '1'...
  reinit UPDATE                           // begin a reinitialisation pass from label 'update'
  endif
UPDATE:
  phaserl:a = phaser2(sigL, freq, gkq, gord, gmode, gsep, gfeedback) // PHASER2 is applied to the left channel
  phaserr:a = phaser2(sigR, freq, gkq, gord, gmode, gsep, gfeedback) // PHASER1 is applied to the right channel
  rireturn                                // return from reinitialisation pass to performance time passes
  if gbal == 1 then
  phaserl = balance(phaserl, sigL)
  phaserr = balance(phaserr, sigR)
  endif
  outs (phaserl * gampscale) * 0.5, (phaserr * gampscale) * 0.5
endin

instr 98
endin

instr 99
endin
</CsInstruments>
<CsScore>
i 3 0 36  // INSTRUMENT 1 PLAYS A LONG NOTE
// a MIDI keyboard can play instrument 1: p4 = MIDI key, p5 = velocity
i 1 0 14 0 0
</CsScore>
</CsoundSynthesizer>
