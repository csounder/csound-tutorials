<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// mv3-clarinet-synth-modern.csd: Clarinet Synthesizer
// Giorgio Zucco. From The Csound Catalog: Catalog 3.0: Models. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 16384, 10, 1)

// Author: Giorgio Zucco (2012)

instr 1

  amp:i = 1 * p5 / 127
  freq:i = cpsmidinn(p4)
  ngain:k init 0.1                                // Noise, 0 to 0.5
  vibf:k init 1                                   // Vibrato, 0 to 12
  stiff:k init -0.6                               // stiff, -0.44 to -0.18
  vamp:k init 0                                   // Vibrato amplitude, 0 to 10

  // kstiff = -0.3
  att:i = 0.1
  detk:i = 0.1
  // kngain = 0  ;vary breath
  // kvibf = 5.735
  vamp = 0.1

  clar:a = wgclar(amp, freq, stiff, att, detk, ngain, vibf, vamp, 1)

  aout:a = clip(clar, 0, 0dbfs)

  env:k = linsegr:k(1, 0.1, 1, 0.3, 0.5, 0.2, 0)  // inviluppo d'ampiezza

  outs (aout * env) * 0.58, (aout * env) * 0.58

endin
</CsInstruments>
<CsScore>
// a phrase for the keyboard: p4 = MIDI key, p5 = velocity
i 1 0   0.66 48 100
i 1 0.6 0.66 55 80
i 1 1.2 0.66 60 90
i 1 1.8 0.66 63 85
i 1 2.4 0.66 67 95
i 1 3   0.66 72 110
i 1 3.6 0.66 70 90
i 1 4.2 1.32 67 80
i 1 5.4 3    48 85
i 1 5.4 3    60 85
i 1 5.4 3    63 85
i 1 5.4 3    67 85
e
</CsScore>
</CsoundSynthesizer>
