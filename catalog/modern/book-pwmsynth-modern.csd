<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// book-pwmsynth-modern.csd: Pulse Width Synthesizer
// Michael Pocino. From The Csound Catalog: Csound Book Authors. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 1024, 10, 1)  // lfo sine wave
Tab3@global:i = ftgen(3, 0, 1024, 7, -1, 1024, 1)  // sawtooth waveform
Tab4@global:i = ftgen(4, 0, 1024, 7, -1, 512, -1, 0, 1, 512, 1)  // comparator (pulse) waveform

// a simulation of an analog synthesizer with a pulse wave oscillator
// and a sawtooth oscillator

instr 1

  lforate:i = 2.3                  // LFO speed in Hz
  sawlvl:i = 0.5                   // level of sawtooth waveform
  pwmlvl:i = 0.5                   // level of pulse waveform
  ipwm:i = 0.2                     // DC OFFSET OF PULSE width
  pwmlfo:i = 0.1                   // depth of pulse width modulation
  vcffrq:i = 800                   // cutoff of global low pass filter
  envflt:i = 200                   // max change in LPF cutoff by envelope
  kbdflt:i = 0.1                   // relative change in LPF cutoff to pitch
  att:i = 0.2                      // attack length compared to note duration
  dec:i = 0.1                      // decay length compared to note duration
  sus:i = 0.8                      // sustain level (1 is full strength)
  rel:i = 0.2                      // release length compared to note duration
  steady:i = 1 - (att + dec + rel) // length of sustain level
  // The Oscillators

  klfo:k = oscil:k(1, lforate, 1)  // generate LFO

  saw:a = oscili:a(1, p5, 3)       // generate sawtooth

  apwm:a = table:a(saw / 2 + (klfo * pwmlfo + ipwm), 4, 1, 0.5)

  waves:a = sawlvl * saw + pwmlvl * apwm // mix the waveforms

  // the envelope

  env:k = linseg:k(0, att * p3, 1, dec * p3, sus, steady * p3, sus, rel * p3, 0)

  // the filters

  lpfcut:k = vcffrq + p5 * kbdflt + envflt * env

  lpf:a = butterlp(waves, lpfcut)

  aout:a = p4 * env * lpf

  outall aout

endin
</CsInstruments>
<CsScore>
i 1 0  6 .183 110
i 1 0  6 .183 165
i 1 1  5 .183 55
i 1 1  5 .122 440
i 1 1  5 .122 220
i 1 1  5 .122 660
i 1 1  5 .122 330
i 1 6  6 .183 87
i 1 6  6 .183 131
i 1 6  6 .183 44
i 1 6  6 .122 349
i 1 6  6 .122 523
i 1 6  3 .122 262
i 1 9  3 .122 294
i 1 12 3 .122 330
i 1 12 6 .183 110
i 1 12 6 .183 165
i 1 12 6 .183 55
i 1 12 6 .122 440
i 1 12 6 .122 220
i 1 12 6 .122 660
e
</CsScore>
</CsoundSynthesizer>
