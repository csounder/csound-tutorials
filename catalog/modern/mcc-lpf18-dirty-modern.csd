<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// mcc-lpf18-dirty-modern.csd: lpf18: Three Poles and Distortion
// Iain McCurdy. From The Csound Catalog: Iain McCurdy Collection. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// fltk interface code
// label   | width | height | x | y

// switches                          on | off | type | width | height | x | y | opcode | ins | starttim | idur
gOnOff@global:k init 1              // On/Off

// value display boxes   label  | width | height | x | y

// sliders                    min | max | exp | type |  disp | width | height | x  | y
gfco@global:k init 900              // Filter Cutoff, 20 to 19000
gres@global:k init 0.6              // Resonance, 0 to 1
gdist@global:k init 1.5             // Distortion, 0 to 11
gfrq@global:k init 100              // Oscillator Frequency, 20 to 20000
ggain@global:k init 0.5             // Output Amplitude Scaling, 0 to 1
// set initial values of fltk valuators  value | handle

// instructions and info panel
// text boxes            type | font | size | width | height | x | y

// end of fltk interface code
gsine@global:i = ftgen(0, 0, 131072, 10, 1) // sine wave function table
instr 1
  if gOnOff=0 then                  // IF On/Off SWITCH IS SET TO 'OFF'...
  turnoff                           // turn this instrument off
  endif                             // end of conditional branching
  porttime:k = linseg:k(0, 0.001, 0.005, 1, 0.005) // create a variable function that rapidly ramps up to a set value
  frq:k = portk(gfrq, porttime)     // smooth movement of slider variable
  fco:k = portk(gfco, porttime)     // smooth movement of slider variable
  sig:a = vco(1, frq, 1, 0, gsine)  // GENERATE A TRIANGLE WAVE AUDIO SIGNAL (NOTE THAT lpf18 EXPECTS A SIGNAL WITHIN THE RANGE -1 TO 1)
  res:a = lpf18(sig, fco, gres, gdist)
  outs res * ggain, res * ggain     // FILTER OUTPUT IS SENT TO THE AUDIO OUTPUTS AND RESCALED USING gkgain SLIDER VARIABLE
endin
</CsInstruments>
<CsScore>
i 1 0 14
</CsScore>
</CsoundSynthesizer>
