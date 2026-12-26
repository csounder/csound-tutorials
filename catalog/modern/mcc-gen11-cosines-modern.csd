<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// mcc-gen11-cosines-modern.csd: GEN11: Stacked Cosines
// Iain McCurdy. From The Csound Catalog: Iain McCurdy Collection. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// fltk interface code
// label  | width | height | x | y

// switches                          on | off | type | width | height | x | y | opcode | ins | starttim | idur
gOnOff@global:k init 1           // Play tone
gSclFrq@global:k init 0          // Rescale frequency

// value display boxes  label  | width | height | x | y

// sliders      min  |  max | exp | type |  disp  | width | height | x   | y
gfrq@global:k init 440           // Frequency, 1 to 5000
gamp@global:k init 0.3           // Global amplitude, 0 to 1
gkr@global:k init 1              // Amplitude power, 0 to 4
// counters           min | max | STEP1 | STEP2 | type | width | height | x | y | opcode
gknh@global:k init 8             // Number of harmonics, 1 to 500
gklh@global:k init 1             // Lowest harmonic, 1 to 500
// set initial values of fltk valuators  value | handle

// instructions and info panel
// text boxes            type | font | size | width | height | x | y

// end of fltk interface code
instr 1                          // updates function table
  trig:k = changed(gknh, gklh, gkr) // sense if one of the parameters for creating the function table has been changed, output a momentary 1 if one has
  if trig=1 then                 // if a parameter for the function table has been changed...
  reinit UPDATE                  // ...begin a reinitialisation pass from label 'update' in order to create the function table. (this cannot be done at performance time)
UPDATE:                          // a label. begin reinitialization from here.
  // create the GEN09 function table.
  // function table number is defined explicitly (i.e. not zero) so that the old table will be over-written each time a change is made
  gwave@global:i = ftgen(1, 0, 4096, 11, i(gknh), i(gklh), i(gkr))
  rireturn                       // return from reinitialization pass
  endif                          // end of this conditional branch
  if gOnOff=1 then               // if on/off button is on...
  porttime:k = linseg:k(0, 0.001, 0.01) // create a function that rises quickly to a held value that will be used for portamento time
  frq:k = portk(gfrq, porttime)  // apply portamento smoothing to the fltk slider variable
  amp:k = portk(gamp, porttime)  // apply portamento smoothing to the fltk slider variable
  if gSclFrq == 1 then           // if rescaling frequency button is activated...
  frq = frq / gklh               // divide base frequency by the partial number of the lowest partial
  endif                          // end of this conditional branch
  a1:a = oscili:a(amp, frq, gwave) // create an linearly interpolating audio oscillator that will use the GEN09 designed waveform
  outall a1 * 2.8                // send the audio to the output. apply the amplitude envelope
  endif
endin

instr 2                          // plays a tone
endin
</CsInstruments>
<CsScore>
i 1 0 36  // INSTRUMENT 1 PLAYS A NOTE FOR 1 HOUR (AND KEEPS PERFORMANCE GOING)
</CsScore>
</CsoundSynthesizer>
