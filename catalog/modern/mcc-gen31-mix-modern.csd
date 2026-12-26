<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// mcc-gen31-mix-modern.csd: GEN31: Mix Spectra from Another Table
// Iain McCurdy. From The Csound Catalog: Iain McCurdy Collection. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// fltk interface code
// label  | width | height | x | y

// switches                          on | off | type | width | height | x | y | opcode | ins | starttim | idur
gOnOff@global:k init 1    // Play tone
gSclFrq@global:k init 0   // Rescale frequency

// value display boxes  label  | width | height | x | y

// sliders      min  |  max | exp | type |  disp  | width | height | x   | y
gfrq@global:k init 50     // Frequency, 0.1 to 5000
gamp@global:k init 0.3    // Global amplitude, 0 to 1
// value input boxes      min | max | step | type | width | height | x  | y
gpna@global:k init 1      // Partial nr: A, 0 to 200
gstra@global:k init 1     // Strength: A, 0 to 1
gphsa@global:k init 0     // Phase: A, 0 to 360
gpnb@global:k init 2      // Partial nr: B, 0 to 200
gstrb@global:k init 0.5   // Strength: B, 0 to 1
gphsb@global:k init 0     // Phase: B, 0 to 360
gpnc@global:k init 3      // Partial nr: C, 0 to 200
gstrc@global:k init 0.6   // Strength: C, 0 to 1
gphsc@global:k init 0     // Phase: C, 0 to 360
gpnd@global:k init 4      // Partial nr: D, 0 to 200
gstrd@global:k init 0.4   // Strength: D, 0 to 1
gphsd@global:k init 0     // Phase: D, 0 to 360
gpne@global:k init 5      // Partial nr: E, 0 to 200
gstre@global:k init 0.18  // Strength: E, 0 to 1
gphse@global:k init 0     // Phase: E, 0 to 360
gpnf@global:k init 6      // Partial nr: F, 0 to 200
gstrf@global:k init 0.15  // Strength: F, 0 to 1
gphsf@global:k init 0     // Phase: F, 0 to 360
gpng@global:k init 7      // Partial nr: G, 0 to 200
gstrg@global:k init 0.14  // Strength: G, 0 to 1
gphsg@global:k init 0     // Phase: G, 0 to 360
gpnh@global:k init 8      // Partial nr: H, 0 to 200
gstrh@global:k init 0.13  // Strength: H, 0 to 1
gphsh@global:k init 0     // Phase: H, 0 to 360
gpni@global:k init 9      // Partial nr: I, 0 to 200
gstri@global:k init 0.12  // Strength: I, 0 to 1
gphsi@global:k init 0     // Phase: I, 0 to 360
gpnj@global:k init 10     // Partial nr: J, 0 to 200
gstrj@global:k init 0.1   // Strength: J, 0 to 1
gphsj@global:k init 0     // Phase: J, 0 to 360

// borders    type | font | size | width | height | x | y

// text boxes      type | font | size | width | height | x |  y

// counters           min | max | STEP1 | STEP2 | type | width | height | x | y | opcode
gknh@global:k init 60     // Number of harmonics, 1 to 80
gklh@global:k init 1      // Lowest harmonic, 1 to 80
// value display boxes  label  | width | height | x  | y

// sliders      min  |  max | exp | type |  disp  | width | height | x   | y
gkr@global:k init 0.5     // Power, 0 to 2
// set initial values of fltk valuators  value | handle

// instructions and info panel
// text boxes            type | font | size | width | height | x | y

// end of fltk interface code
instr 1                   // updates function table
  trig:k = changed(gpna, gstra, gphsa, gpnb, gstrb, gphsb, gpnc, gstrc, gphsc, gpnd, gstrd, gphsd, gpne, gstre, gphse, gpnf, gstrf, gphsf, gpng, gstrg, gphsg, gpnh, gstrh, gphsh, gpni, gstri, gphsi, gpnj, gstrj, gphsj, gknh, gklh, gkr)
  if trig=1 then          // if a parameter for the function table has been changed...
  reinit UPDATE           // ...begin a reinitialisation pass from label 'update' in order to recreate the function table. (this cannot be done at performance time)
UPDATE:                   // a label. begin reinitialization from here.
  // create the GEN31 function table.
  // function table number is defined explicitly (i.e. not zero) so that the old table will be over-written each time a change is made
  src:i = ftgen(2, 0, 4096, 11, i(gknh), i(gklh), i(gkr))
  wave:i = ftgen(1, 0, 4096, -31, src, i(gpna), i(gstra), i(gphsa), i(gpnb), i(gstrb), i(gphsb), i(gpnc), i(gstrc), i(gphsc), i(gpnd), i(gstrd), i(gphsd), i(gpne), i(gstre), i(gphse), i(gpnf), i(gstrf), i(gphsf), i(gpng), i(gstrg), i(gphsg), i(gpnh), i(gstrh), i(gphsh), i(gpni), i(gstri), i(gphsi), i(gpnj), i(gstrj), i(gphsj))
  endif                   // end of this conditional branch
  if gOnOff=1 then        // if on/off button is on...
  porttime:k = linseg:k(0, 0.001, 0.01) // create a function that rises quickly to a held value that will be used for portamento time
  frq:k = portk(gfrq, porttime) // apply portamento smoothing to the fltk slider variable
  amp:k = portk(gamp, porttime) // apply portamento smoothing to the fltk slider variable
  if gSclFrq == 1 then    // if rescaling frequency button is activated...
  frq = frq / gpna        // divide base frequency by the partial number of the first partial
  endif                   // end of this conditional branch
  a1:a = oscili:a(amp, frq, wave) // create an audio oscillator that will use the GEN31 designed waveform
  outall a1 * 0.85        // send the audio to the output. apply the amplitude envelope
  endif
endin
</CsInstruments>
<CsScore>
i 1 0 36  // INSTRUMENT 1 PLAYS A NOTE FOR 1 HOUR (AND KEEPS PERFORMANCE GOING)
</CsScore>
</CsoundSynthesizer>
