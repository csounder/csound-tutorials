<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// mcc-clfilt-types-modern.csd: clfilt: Four Filter Designs
// Iain McCurdy. From The Csound Catalog: Iain McCurdy Collection. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// fltk interface code
// label   | width | height | x | y

// ////sound generator section////
// borders    type | font | size | width | height | x | y
// switches                          on | off | type | width | height | x | y | opcode | ins | starttim | idur
gOnOff@global:k init 1                    // On/Off
// general_text_settings   size | font |  align | red | green | blue
// button banks    type | numx | numy | width | height | x | y | opcode | ins | starttim | dur
ginput@global:k init 0
// general_text_settings   size | font |  align | red | green | blue
// value display boxes   label  | width | height | x | y
// sliders                   min | max | exp | type |     disp   | width | height | x   | y
gOscFrq@global:k init 200                 // Oscillator Frequency, 1 to 5000
// text boxes      type | font | size | width | height | x |  y

// ////filter section////

// value display boxes   label  | width | height | x | y

// counters        min | max | STEP1 | STEP2 | type | width | height | x  | y | opcode
gtype@global:k init 0                     // Type, 0 to 1
gnpol@global:k init 6                     // Number of Poles, 2 to 80
gkind@global:k init 0                     // Filter Design, 0 to 3
gskip@global:k init 0                     // Initialisation 0-On 1-Off, 0 to 1
// sliders                        min | max | exp | type |     disp   | width | height | x   | y
gfreq@global:k init 900                   // Filter Cutoff, 20 to 20000
gamp@global:k init 1                      // Output Amplitude Rescaling, 0 to 10
gpbr@global:k init 1                      // Pass Band Ripple (Chebyshev Type I and Elliptical), 0.1 to 50
gsba@global:k init -60                    // Stop Band Attenuation (Chebyshev Type II and Elliptical), -120 to -1
// set initial values of fltk valuators  value | handle

// text boxes        type | font | size | width | height | x  | y

// instructions and info panel
// text boxes            type | font | size | width | height | x | y

// end of fltk interface code
instr 1
  if gOnOff=0 then                        // IF On/Off SWITCH IS SET TO 'OFF'...
  turnoff                                 // turn this instrument off
  endif                                   // end of conditional branching
  porttime:k = linseg:k(0, 0.001, 0.005)  // create a variable function that rapidly ramps up to a set value
  freq:k = portk(gfreq, porttime)         // smooth movement of slider variable
  OscFrq:k = portk(gOscFrq, porttime)     // smooth movement of slider variable
  if ginput=0 then                        // if first input options has been chosen...
  // outputs opcode file           | speed | inskip | looping (0=off 1=on)
  sigL:a, sigR:a diskin2 "Seashore.wav", 1, 0, 1 // generate 2 audio signals from a stereo sound file (note the use of global variables)
  else                                    // otherwise...
  sigL = vco2(0.2, gOscFrq)               // generate a sawtooth waveform
  sigR = sigL                             // copy the sawtooth into the right channel
  endif                                   // end of this conditional branch
  kSwitch:k = changed(gtype, gnpol, gkind, gpbr, gsba, gskip) // GENERATE A MOMENTARY '1' PULSE IN OUTPUT 'kSwitch' IF ANY OF THE SCANNED INPUT VARIABLES CHANGE. (OUTPUT 'kSwitch' IS NORMALLY ZERO)
  if kSwitch=1 then                       // if i-rate variable change trigger is '1'...
  reinit START                            // begin a reinitialisation pass from label 'start'
  endif
START:
  resL:a = clfilt(sigL, freq, i(gtype), i(gnpol), i(gkind), i(gpbr), i(gsba), i(gskip)) // filter each channel separately
  resR:a = clfilt(sigR, freq, i(gtype), i(gnpol), i(gkind), i(gpbr), i(gsba), i(gskip)) // filter each channel separately
  rireturn                                // return from reinitialisation pass to performance time passes
  outs resL * gamp, resR * gamp           // SEND FILTER OUTPUT TO THE AUDIO OUTPUTS AND SCALE USING THE FLTK SLIDER VARIABLE gkamp
endin
</CsInstruments>
<CsScore>
i 1 0 14
</CsScore>
</CsoundSynthesizer>
