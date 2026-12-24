<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// mcc-pareq-bands-modern.csd: pareq: Peak or Shelf
// Iain McCurdy. From The Csound Catalog: Iain McCurdy Collection. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// fltk interface code

// label   | width | height | x | y

// switches                          on | off | type | width | height | x | y | opcode | ins | starttim | idur
gOnOff@global:k init 1                              // On/Off

// value display boxes   label  | width | height | x | y

// counters          min | max | STEP1 | STEP2 | type | width | height | x |  y  | opcode
gskip@global:k init 0                               // Initialisation 0-On 1-Off, 0 to 1
gmode@global:k init 0                               // 0-Peaking 1-Low_Shelving 2-High_Shelving, 0 to 2

// sliders                   min | max | exp | type | disp | width | height | x | y
gkc@global:k init 3000                              // Cutoff Frequency, 20 to 20000
gkv@global:k init 3                                 // Parametric Gain, 0 to 20
gkq@global:k init 0.707                             // Q, .707 to 20
gamp@global:k init 0.7                              // Output Amplitude, 0 to 4

// set initial values of fltk valuators
// value | handle

// instructions and info panel

// text boxes            type | font | size | width | height | x | y

// end of fltk interface code

instr 1
  if gOnOff=0 then                                  // IF On/Off SWITCH IS SET TO 'OFF'...
  turnoff                                           // turn this instrument off
  endif                                             // end of conditional branching
  porttime:k = linseg:k(0, 0.001, 0.005, 1, 0.005)  // create a variable function that rapidly ramps up to a set value
  kc:k = portk(gkc, porttime)                       // smooth movement of slider variable
  // outputs opcode file           | speed | inskip | looping (0=off 1=on)
  sigL:a, sigR:a diskin2 "Seashore.wav", 1, 0, 1    // generate 2 audio signals from a stereo sound file (note the use of global variables)
  kSwitch:k = changed(gmode, gskip)                 // GENERATE A MOMENTARY '1' PULSE IN OUTPUT 'kSwitch' IF ANY OF THE SCANNED INPUT VARIABLES CHANGE. (OUTPUT 'kSwitch' IS NORMALLY ZERO)
  if kSwitch=1 then                                 // if i-rate variable change trigger is '1'...
  reinit START                                      // begin a reinitialisation pass from label 'start'
  endif
START:
  resL:a = pareq(sigL, kc, gkv, gkq, i(gmode), i(gskip)) // filter each channel separately
  resR:a = pareq(sigR, kc, gkv, gkq, i(gmode), i(gskip)) // filter each channel separately
  rireturn                                          // return from reinitialisation pass to performance time passes
  outs (resL * gamp) * 0.7, (resR * gamp) * 0.7     // send filter output to the audio outputs
endin
</CsInstruments>
<CsScore>
i 1 0 14
</CsScore>
</CsoundSynthesizer>
