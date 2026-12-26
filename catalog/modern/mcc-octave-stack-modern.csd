<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// mcc-octave-stack-modern.csd: A Stack of Octaves
// Iain McCurdy. From The Csound Catalog: Iain McCurdy Collection. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

gwfn@global:i = ftgen(0, 0, 131072, 10, 1)                // a sine wave
goctfn@global:i = ftgen(0, 0, 1024, -19, 1, 0.5, 270, 0.5) // a hanning-type window

instr 10                                                  // gui
  trig:k = metro(10)
  if (trig == 1) then
  goctcnt@global:k init 10                                // Blending range octaves, 2 to 10
  gShepFreq@global:k init 0.1                             // Shepard glissando rate, -1 to 1
  gamp@global:k init 0.342                                // Amplitude, 0 to 1
  gtone@global:k init 0.0700227                           // Tone, 0 to 1
  gbrite@global:k init 0                                  // Brightness, -7 to 7
  gbasfreq@global:k init 146.828                          // Base frequency, 20 to 2000
  gphs@global:k init 0                                    // Initial phase, -1 to 1
  gMIDI@global:k init 0                                   // MIDI
  endif
endin

instr 1                                                   // MIDI activated hsboscil instrument
  if gMIDI != 1 then                                      // if switch bank is *not* 1 then...
  turnoff                                                 // turn this instrument off
  endif                                                   // end of conditional branching

  iporttime:i = 0.1                                       // portamento time (constant)
  kporttime:k = linseg:k(0, 0.001, iporttime, 1, iporttime) // portamento time (an envelope function that ramps up from zero)
  amp:k = portk(gamp, kporttime)                          // apply portamento
  brite:k = portk(gbrite, kporttime)                      // apply portamento
  ktone:k = portk(gtone, kporttime)                       // apply portamento
  basfreq:i = cpsmidinn(p4)                               // read MIDI note values (in hertz/cps) from MIDI input

  kSwitch:k = changed(goctcnt, gphs)                      // GENERATE A MOMENTARY '1' PULSE IN OUTPUT 'kSwitch' IF ANY OF THE SCANNED INPUT VARIABLES CHANGE. (OUTPUT 'kSwitch' IS NORMALLY ZERO)
  if kSwitch=1 then
  reinit START
  endif
START:
  res:a = hsboscil(amp, ktone, brite, basfreq, gwfn, goctfn, i(goctcnt), i(gphs)) // CREATE AN hsboscil TONE
  rireturn
  env:a = linsegr:a(0, 0.01, 1, 3600, 1, 0.01, 0)         // create a basic envelope to prevent clicks at the start and ends of notes
  outs (res * env) * 2.4, (res * env) * 2.4               // send audio to outputs, apply envelope
endin

instr 3                                                   // hsboscil instrument - slider controls base frequency
  iporttime:i = 0.1                                       // portamento time (constant)
  kporttime:k = linseg:k(0, 0.001, iporttime, 1, iporttime) // portamento time (an envelope function that ramps up from zero)
  amp:k = portk(gamp, kporttime)                          // apply portamento
  brite:k = portk(gbrite, kporttime)                      // apply portamento
  ktone:k = portk(gtone, kporttime)                       // apply portamento
  env:a = linsegr:a(0, 0.001, 1, 3600, 1, 0.01, 0)        // create a basic envelope to prevent clicks at the start and ends of notes
  kSwitch:k = changed(gbasfreq, goctcnt, gphs)            // GENERATE A MOMENTARY '1' PULSE IN OUTPUT 'kSwitch' IF ANY OF THE SCANNED INPUT VARIABLES CHANGE. (OUTPUT 'kSwitch' IS NORMALLY ZERO)

  if kSwitch=1 then
  reinit START
  endif
START:
  res:a = hsboscil(amp, ktone, brite, i(gbasfreq), gwfn, goctfn, i(goctcnt), i(gphs)) // CREATE AN hsboscil TONE
  rireturn
  outs (res * env) * 2.4, (res * env) * 2.4               // send audio to outputs, apply envelope
endin

instr 4                                                   // hsboscil instrument - shepard glissando
  iporttime:i = 0.1                                       // portamento time (constant)
  kporttime:k = linseg:k(0, 0.001, iporttime, 1, iporttime) // portamento time (an envelope function that ramps up from zero)
  amp:k = portk(gamp, kporttime)                          // apply portamento
  brite:k = portk(gbrite, kporttime)                      // apply portamento
  ktone:k = phasor:k(gShepFreq)                           // create a moving phase value that will be used to modulate 'tone' parameter

  ktrigger:k = metro(10)                                  // create a metronic pulse of '1' values. 50 per second
  if ktrigger == 1 then

  endif

  env:a = linsegr:a(0, 0.001, 1, 3600, 1, 0.01, 0)        // create a basic envelope to prevent clicks at the start and ends of notes
  kSwitch:k = changed(gbasfreq, goctcnt, gphs)            // GENERATE A MOMENTARY '1' PULSE IN OUTPUT 'kSwitch' IF ANY OF THE SCANNED INPUT VARIABLES CHANGE. (OUTPUT 'kSwitch' IS NORMALLY ZERO)
  if kSwitch=1 then
  reinit START
  endif
START:
  res:a = hsboscil(amp, ktone, brite, i(gbasfreq), gwfn, goctfn, i(goctcnt), i(gphs)) // CREATE AN hsboscil TONE
  rireturn
  outs (res * env) * 2.4, (res * env) * 2.4               // send audio to outputs, apply envelope
endin
</CsInstruments>
<CsScore>
// INSTR | START | DURATION
i 10 0.0 14  // GUI
// a phrase for the keyboard: p4 = MIDI key, p5 = velocity
i 1 0   0.57 48 100
i 1 0.6 0.57 55 80
i 1 1.2 0.57 60 90
i 1 1.8 0.57 63 85
i 1 2.4 0.57 67 95
i 1 3   0.57 72 110
i 1 3.6 0.57 70 90
i 1 4.2 1.14 67 80

i 4 0 12
i 3 0 12
</CsScore>
</CsoundSynthesizer>
