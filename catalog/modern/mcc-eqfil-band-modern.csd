<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// mcc-eqfil-band-modern.csd: eqfil: One Equalizer Band
// Iain McCurdy. From The Csound Catalog: Iain McCurdy Collection. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// fltk interface code

// label   | width | height | x | y

// switches                           on | off | type | width | height | x | y | opcode | ins | starttim | idur
gOnOff@global:k init 1                    // On/Off
gstor@global:k init 0                     // Store Internal Space

// value display boxes   label  | width | height | x | y

// sliders                   min    |  max  | exp | type | disp | width | height | x | y
gkcf@global:k init 800                    // Cutoff Frequency, 20 to 20000
gkbw@global:k init 200                    // Bandwidth, 1 to 10000
ggain@global:k init 4                     // Gain, 0.001 to 8
gamp@global:k init 0.5                    // Output Amplitude, 0 to 1

// set initial values of fltk valuators
// value | handle

// instructions and info panel

// text boxes            type | font | size | width | height | x | y

// end of fltk interface code

instr 1
  if gOnOff=0 then                        // IF On/Off SWITCH IS SET TO 'OFF'...
  turnoff                                 // turn this instrument off
  endif                                   // end of conditional branching
  porttime:k = linseg:k(0, 0.001, 0.005)  // create a variable function that rapidly ramps up to a set value
  kcf:k = portk(gkcf, porttime)           // smooth movement of slider variable
  // outputs opcode file           | speed | inskip | looping (0=off 1=on)
  sigL:a, sigR:a diskin2 "Seashore.wav", 1, 0, 1 // generate 2 audio signals from a stereo sound file (note the use of global variables)
  trig:k = changed(gstor)
  if trig=1 then
  reinit UPDATE
  endif
UPDATE:
  resL:a = eqfil(sigL, kcf, gkbw, ggain, i(gstor))
  resR:a = eqfil(sigR, kcf, gkbw, ggain, i(gstor))
  rireturn
  outs resL * gamp, resR * gamp           // send filter output to the audio outputs
endin
</CsInstruments>
<CsScore>
i 1 0 14
</CsScore>
</CsoundSynthesizer>
