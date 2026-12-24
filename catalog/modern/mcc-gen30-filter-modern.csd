<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// mcc-gen30-filter-modern.csd: GEN30: A Table without the Top
// Iain McCurdy. From The Csound Catalog: Iain McCurdy Collection. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// fltk interface code
// label  | width | height | x | y

// switches                          on | off | type | width | height | x | y | opcode | ins | starttim | idur
gOnOff@global:k init 1              // Play Tone
ginterp@global:k init 0             // Interpolate
gnorm@global:k init -1              // Normalise

// value display boxes  label  | width | height | x  | y

// sliders       min  |  max | exp | type |  disp  | width | height | x   | y
gfrq@global:k init 440              // Frequency, 1 to 5000
gminh@global:k init 1               // Lowest Harmonic, 1 to 80
gmaxh@global:k init 10              // Highest Harmonic, 1 to 80
// text boxes     type | font | size | width | height | x | y

// counters           min | max | STEP1 | STEP2 | type | width | height | x | y | opcode
gsrc@global:k init 1                // , 1 to 3
// set initial values of fltk valuators  value | handle

// instructions and info panel
// text boxes            type | font | size | width | height | x | y

// end of fltk interface code
gsaw@global:i = ftgen(0, 0, 4096, 7, 1, 4096, -1)
gisq@global:i = ftgen(0, 0, 4096, 7, 1, 2048, 1, 0, -1, 2048, -1)
gtri@global:i = ftgen(0, 0, 4096, 7, 0, 1024, 1, 2048, -1, 1024, 0)
instr 1
  trig:k = changed(gminh, gmaxh, gsrc, ginterp, gnorm) // If any of the input arguments are changed generate a trigger (momentary '1').
  if trig == 1 then                 // If a trigger has been generated...
  reinit REBUILD_WAVEFORM           // ...reinitialise from label
  endif
REBUILD_WAVEFORM:
  ifn:i = ftgen(1000, 0, 4096, 30 * i(gnorm), gsaw + i(gsrc) - 1, i(gminh), i(gmaxh), sr, i(ginterp)) // generate a waveform based on chosen source waveform with user-set modifications
  rireturn
  if gOnOff == 1 then               // if 'Play Tone' is activated
  sig:a = oscili:a(0.1, gfrq, ifn)  // audio oscillator using GEN30 waveform
  outs sig * 7.8, sig * 7.8
  endif

  trig = changed(gsrc)              // If 'Source' waveform counter is changed generate a trigger
  if trig == 1 then                 // If a trigger has been generated...
  reinit UPDATE_LABEL               // Reinitialise from label.
  endif
UPDATE_LABEL:
  if i(gsrc) == 1 then              // if 'Source' counter is '1'...
  elseif i(gsrc) == 2 then          // and so on...
  elseif i(gsrc) == 3 then
  endif
  rireturn
endin
</CsInstruments>
<CsScore>
i 1 0 36  // INSTRUMENT 1 PLAYS A NOTE FOR 1 HOUR (AND KEEPS PERFORMANCE GOING)
</CsScore>
</CsoundSynthesizer>
