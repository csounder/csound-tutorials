<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// mcc-lowresx-layers-modern.csd: lowresx: Resonance in Layers
// Iain McCurdy. From The Csound Catalog: Iain McCurdy Collection. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// fltk interface code
// label      | width | height | x | y

// switches                          on | off | type | width | height | x | y | opcode | ins | starttim | idur
gOnOff@global:k init 1                                 // On/Off

// value display boxes   label  | width | height | x | y

// counters        min | max | STEP1 | STEP2 | type | width | height | x | y | opcode
gnumlayer@global:k init 3                              // Number of Layers, 1 to 10
gskip@global:k init 0                                  // Initialisation 0-On 1-Off, 0 to 1
// sliders                    min | max | exp | type |     disp   | width | height | x  | y
gcutoff@global:k init 1500                             // Filter Cutoff (Not in Hertz!), 1 to 5000
gresonance@global:k init 6                             // Resonance, .001 to 500
gamp@global:k init 0.5                                 // Output Amplitude Scaling, .001 to 1
// set initial values of fltk valuators  value | handle

// instructions and info panel
// text boxes            type | font | size | width | height | x | y

// end of fltk interface code
instr 1
  if gOnOff=0 then                                     // IF On/Off SWITCH IS SET TO 'OFF'...
  turnoff                                              // turn this instrument off
  endif                                                // end of conditional branching
  porttime:k = linseg:k(0, 0.001, 0.005, 1, 0.005)     // create a variable function that rapidly ramps up to a set value
  cutoff:k = portk(gcutoff, porttime)                  // smooth movement of slider variable
  // outputs opcode file           | speed | inskip | looping (0=off 1=on)
  sigL:a, sigR:a diskin2 "Seashore.wav", 1, 0, 1       // generate 2 audio signals from a stereo sound file (note the use of global variables)
  kSwitch:k = changed(gskip, gnumlayer)                // GENERATE A MOMENTARY '1' PULSE IN OUTPUT 'kSwitch' IF ANY OF THE SCANNED INPUT VARIABLES CHANGE. (OUTPUT 'kSwitch' IS NORMALLY ZERO)
  if kSwitch=1 then                                    // if i-rate variable change trigger is '1'...
  reinit START                                         // begin a reinitialisation pass from label 'start'
  endif
START:
  resL:a = lowresx(sigL, cutoff, gresonance, i(gnumlayer), i(gskip)) // filter each channel separately
  resR:a = lowresx(sigR, cutoff, gresonance, i(gnumlayer), i(gskip)) // filter each channel separately
  rireturn                                             // return from reinitialisation pass to performance time passes
  outs (resL * gamp) * 0.0053, (resR * gamp) * 0.0053  // SEND FILTER OUTPUT TO THE AUDIO OUTPUTS AND SCALE USING THE FLTK SLIDER VARIABLE gkamp
endin
</CsInstruments>
<CsScore>
i 1 0 14
</CsScore>
</CsoundSynthesizer>
