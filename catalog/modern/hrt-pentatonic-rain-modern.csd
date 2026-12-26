<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// hrt-pentatonic-rain-modern.csd: Notes from a Scale
// Iain McCurdy. From The Csound Catalog: Dr.B's Models: Triggers, Toggles and Tools. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 4096, 10, 1)  // SINE WAVE
Tab2@global:i = ftgen(2, 0, 64, -2, 7, 7.03, 7.05, 7.07, 7.10, 8, 8.03, 8.05, 8.07, 8.10, 9)  // PENTATONIC SCALE - 2 OCTAVES
Tab3@global:i = ftgen(3, 0, 64, -2, 7, 7.02, 7.04, 7.06, 7.08, 7.10, 8.00, 8.02, 8.04, 8.06, 8.08, 8.10, 9.00)  // WHOLE TONE SCALE - 2 OCTAVES

instr 10                                  // gui
  trig:k = metro(10)
  if (trig == 1) then
  gTrigFreqMin@global:k init 5.008        // Trig frequency minimum, 0.01 to 20
  gTrigFreqMax@global:k init 5.008        // Trig frequency maximum, 0.01 to 20
  gscale@global:k init 0                  // Scale, 0 to 1: Pentatonic | Whole Tone
  endif
endin

instr 1                                   // THIS INSTRUMENT TRIGGERS NOTES IN INSTRUMENT 2 WITH A MINIMUM TIME GAP BETWEEN NOTES OF kmintim SECONDS
  TrigFreq:k = randomi:k(gTrigFreqMin, gTrigFreqMax, 5) // trigger frequency - defined randomly within the given range - frequency of new random number output=5Hz
  ktrigger:k = metro(TrigFreq)            // CREATE A TRIGGER SIGNAL (MOMENTARY '1' IMPULSES) ACCORDING TO THE FLUCTUATING VARIABLE 'kTrigFreq'
  // note durations will be defined randomly:
  // min | max | frequency
  dur:k = randomh:k(0.1, 2, 5)            // sample-and-hold random number generator
  // trigger | mintim | maxnum | insnum | when | kdur
  schedkwhen ktrigger, 0, 0, 2, 0, dur
endin

instr 2                                   // this is the sound producing instrument - a simple sine wave 'ping'
  amp:i = random:i(0.03, 0.5)             // amplitudes will be random values between 1000 (very quiet) and 10000 (loud)
  ipan:i = random:i(0, 1)                 // pan values will be random values between 0 (left speaker) and 1 (right speaker)
  pchndx:i = random:i(0, 13)              // a random index value is defined for each new note.
  // this index will be used to select values from the 'scale' function table.
  // the maximum possible value should not exceed the number of values (notes) defined in the corresponding function table (scale).
  pch:i = table:i(pchndx, 2 + i(gscale))  // THE VARIABLE ipch WILL BE SELECTED FROM THE ipchndx VALUE IN FUNCTION TABLE 2
  env:a = expseg:a(1, (p3), 0.001)        // percussive-type amplitude envelope
  sig:a = oscil:a(amp * env, cpspch(pch), 1) // generate an audio signal according to the waveform in function table 1 - use the selected PCH value and apply the amplitude envelope and random amplitude value
  outs sig * ipan, sig * (1 - ipan)       // send audio to outputs and apply simple panning
endin
</CsInstruments>
<CsScore>
// Table_no.|init_time|size|gen_number|values.1.. 2 3 4 5 6 7 8 9 10 11 12 13
// Gen 2 offers us a means to store discrete values, defined value by value - in this case these values will be interpreted in the orchestra as pch format values
// If the gen routine number is given as a negative number then values won't be normalized (rescaled within the range -1 to 1)

i 10 0 36  // GUI
i 1  0 12
</CsScore>
</CsoundSynthesizer>
