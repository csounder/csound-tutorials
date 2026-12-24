<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// mcc-bqrez-modes-modern.csd: bqrez: Five Filters in One
// Iain McCurdy. From The Csound Catalog: Iain McCurdy Collection. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// fltk interface code

// label  | width | height | x | y

// ////sound generator section////
// borders    type | font | size | width | height | x | y

// switches                          on | off | type | width | height | x | y | opcode | ins | starttim | idur
gOnOff@global:k init 1                 // On/Off

// general_text_settings   size | font |  align | red | green | blue

// button banks    type | numx | numy | width | height | x | y | opcode | ins | starttim | dur
ginput@global:k init 0
// general_text_settings   size | font |  align | red | green | blue

// value display boxes   label  | width | height | x | y

// sliders                   min | max | exp | type |     disp   | width | height | x   | y
gOscFrq@global:k init 200              // Oscillator Frequency, 1 to 5000
// text boxes      type | font | size | width | height | x |  y

// set initial values of fltk valuators  value | handle

// ///filter section///
// value display boxes   label  | width | height | x | y

// counters        min | max | STEP1 | STEP2 | type | width | height | x | y | opcode
gmode@global:k init 0                  // Type, 0 to 4
gskip@global:k init 0                  // Initialisation 0-On 1-Off, 0 to 1

// sliders                    min | max | exp | type | disp | width | height | x | y
gfco@global:k init 1200                // Filter Cutoff, 20 to 20000
gres@global:k init 12                  // Resonance, 1 to 100
gamp@global:k init 0.5                 // Output Amplitude Scaling, 0 to 1

// set initial values of fltk valuators
// value | handle

// text boxes            itype, ifont, isize, iwidth, iheight, ix, iy

// instructions and info panel

// text boxes            type | font | size | width | height | x | y

// end of fltk interface code

instr 1
  if gOnOff=0 then                     // IF On/Off SWITCH IS SET TO 'OFF'...
  turnoff                              // turn this instrument off
  endif                                // end of conditional branching
  porttime:k = linseg:k(0, 0.001, 0.005, 1, 0.005) // create a variable function that rapidly ramps up to a set value
  fco:k = portk(gfco, porttime)        // smooth movement of slider variable
  OscFrq:k = portk(gOscFrq, porttime)  // smooth movement of slider variable

  if ginput=0 then                     // if first input options has been chosen...
  // outputs opcode file           | speed | inskip | looping (0=off 1=on)
  sigL:a, sigR:a diskin2 "Seashore.wav", 1, 0, 1 // generate 2 audio signals from a stereo sound file (note the use of global variables)
  else                                 // otherwise...
  sigL = vco2(0.2, gOscFrq)            // generate a sawtooth waveform
  sigR = sigL                          // copy the sawtooth into the right channel
  endif                                // end of this conditional branch
  // outputs opcode file           | speed | inskip | looping (0=off 1=on)

  kSwitch:k = changed(gmode, gskip)    // GENERATE A MOMENTARY '1' PULSE IN OUTPUT 'kSwitch' IF ANY OF THE SCANNED INPUT VARIABLES CHANGE. (OUTPUT 'kSwitch' IS NORMALLY ZERO)
  if kSwitch=1 then                    // if i-rate variable change trigger is '1'...
  reinit START                         // begin a reinitialisation pass from label 'start'
  endif
START:
  resL:a = bqrez(sigL, fco, gres, i(gmode), i(gskip))
  resR:a = bqrez(sigR, fco, gres, i(gmode), i(gskip))
  rireturn                             // return from reinitialisation pass to performance time passes
  outs (resL * gamp) * 0.38, (resR * gamp) * 0.38 // SEND FILTER OUTPUT TO THE AUDIO OUTPUTS AND SCALE USING THE FLTK SLIDER DERIVED VARIABLE gkamp
endin
</CsInstruments>
<CsScore>
i 1 0 14
</CsScore>
</CsoundSynthesizer>
