<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// mv3-pluck-synth-modern.csd: String Synthesizer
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
  pick:k init 0.5                                 // pick, 0.1 to 1
  point:k init 1                                  // plucked, 0 to 2
  damp:k init 10                                  // damping, 1 to 100
  filt:k init 100                                 // filter, 10 to 30000

  pickx:k = portk(pick, 0.02)

  xcite:a = oscil:a(1, 1, 1)                      // segnale eccitatore
  apluck:a = wgpluck(freq, amp, pickx, i(point), i(damp), i(filt), xcite)

  aout:a = clip(apluck, 0, 0dbfs)

  env:k = linsegr:k(1, 0.1, 1, 0.3, 0.5, 0.2, 0)  // inviluppo d'ampiezza

  outs aout * env, aout * env

endin
</CsInstruments>
<CsScore>
// a phrase for the keyboard: p4 = MIDI key, p5 = velocity
i 1 0   0.57 48 100
i 1 0.6 0.57 55 80
i 1 1.2 0.57 60 90
i 1 1.8 0.57 63 85
i 1 2.4 0.57 67 95
i 1 3   0.57 72 110
i 1 3.6 0.57 70 90
i 1 4.2 1.14 67 80
</CsScore>
</CsoundSynthesizer>
