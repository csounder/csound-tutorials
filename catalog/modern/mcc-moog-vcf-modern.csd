<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// mcc-moog-vcf-modern.csd: moogvcf
// Iain McCurdy. From The Csound Catalog: Iain McCurdy Collection. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// fltk interface code
// label     | width | height | x | y

// switches                          on | off | type | width | height | x | y | opcode | ins | starttim | idur
gOnOff@global:k init 1                     // On/Off

// value display boxes   label  | width | height | x | y

// sliders                    min | max | exp | type |  disp   | width | height | x   | y
gfco@global:k init 1200                    // Filter Cutoff, 20 to 20000
gres@global:k init 0.6                     // Resonance, 0 to 1
gfrq@global:k init 100                     // Oscillator Frequency, 20 to 20000
ggain@global:k init 0.5                    // Output Amplitude Scaling, 0 to 1
// counters        min | max | STEP1 | STEP2 | type | width | height | x | y | opcode
gskip@global:k init 0                      // Initialisation 0-On 1-Off, 0 to 1
// set initial values of fltk valuators  value | handle

// instructions and info panel
// text boxes            type | font | size | width | height | x | y

// end of fltk interface code
gir@global:i = ftgen(1, 0, 131072, 10, 1)  // sine wave function table
instr 1
  if gOnOff=0 then                         // IF On/Off SWITCH IS SET TO 'OFF'...
  turnoff                                  // turn this instrument off
  endif                                    // end of conditional branching
  porttime:k = linseg:k(0, 0.001, 0.005, 1, 0.005) // create a variable function that rapidly ramps up to a set value
  frq:k = portk(gfrq, porttime)            // smooth movement of slider variable
  fco:k = portk(gfco, porttime)            // smooth movement of slider variable
  sig:a = vco(1, frq, 1, 0)                // GENERATE A TRIANGLE WAVE AUDIO SIGNAL (NOTE THAT lpf18 EXPECTS A SIGNAL WITHIN THE RANGE -1 TO 1)
  kSwitch:k = changed(gskip)
  if kSwitch=1 then                        // if i-rate variable change trigger is '1'...
  reinit START                             // begin a reinitialisation pass from label 'start'
  endif
START:
  sig = vco(1, frq, 1, 0)                  // GENERATE A TRIANGLE WAVE AUDIO SIGNAL (NOTE THAT lpf18 EXPECTS A SIGNAL WITHIN THE RANGE -1 TO 1)
  iscale:i = 1
  res:a = moogvcf(sig, fco, gres, iscale, i(gskip))
  rireturn                                 // return from reinitialisation pass to performance time passes
  outs (res * ggain) * 3.6, (res * ggain) * 3.6 // FILTER OUTPUT IS SENT TO THE AUDIO OUTPUTS AND RESCALED USING gkgain SLIDER VARIABLE
endin
</CsInstruments>
<CsScore>
i 1 0 14
</CsScore>
</CsoundSynthesizer>
