<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// mcc-tb-filter-modern.csd: tbvcf: The Filter of the TB-303
// Iain McCurdy. From The Csound Catalog: Iain McCurdy Collection. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// fltk interface code
// label   | width | height | x | y

// switches                           on | off | type | width | height | x | y | opcode | ins | starttim | idur
gOnOff@global:k init 1                     // On/Off

// value display boxes   label  | width | height | x | y

// counters        min | max | STEP1 | STEP2 | type | width | height | x | y | opcode
gskip@global:k init 0                      // Initialisation 0-On 1-Off, 0 to 1
// sliders                    min | max | exp | type | disp | width | height | x  | y
gfco@global:k init 1500                    // Filter Cutoff, 20 to 20000
gres@global:k init 0.7                     // Resonance, 0 to 2
gdist@global:k init 2                      // Distortion, 0 to 2
gasym@global:k init 0.5                    // Asymmetry, 0 to 1
gfrq@global:k init 100                     // Oscillator Frequency, 20 to 20000
ggain@global:k init 0.5                    // Amplitude Rescaling, 0 to 1
// set initial values of fltk valuators
// value | handle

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
  sig:a = vco(1, frq, 1, 0)                // GENERATE A TRIANGLE WAVE AUDIO SIGNAL (NOTE THAT tbvcf EXPECTS A SIGNAL WITHIN THE RANGE -1 TO 1)
  kSwitch:k = changed(gskip)               // GENERATE A MOMENTARY '1' PULSE IN OUTPUT 'kSwitch' IF ANY OF THE SCANNED INPUT VARIABLES CHANGE. (OUTPUT 'kSwitch' IS NORMALLY ZERO)
  if kSwitch=1 then                        // if i-rate variable change trigger is '1'...
  reinit START                             // begin a reinitialisation pass from label 'start'
  endif
START:
  porttime = linseg:k(0, 0.01, 0.01, 1, 0.01) // kporttime ramps up to a held value of .01 in .01 of a second
  fco = portk(gfco, porttime)              // PORTAMENTO IS APPLIED TO THE SLIDER VARIABLE gkfco IN ORDER TO SMOOTH ITS MOVEMENT SLIGHTLY
  res:a = tbvcf(sig, fco, gres, gdist, gasym, i(gskip))
  outs (res * ggain) * 3.8, (res * ggain) * 3.8 // filter output is sent to the audio outputs and scaled up in order to be audible
endin
</CsInstruments>
<CsScore>
i 1 0 14
</CsScore>
</CsoundSynthesizer>
