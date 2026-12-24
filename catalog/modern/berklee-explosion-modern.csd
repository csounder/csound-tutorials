<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// berklee-explosion-modern.csd: Explosion
// Joe Ciarcia. From The Csound Catalog: Berklee College of Music, students of Richard Boulanger. Modern (Csound 7) style.

sr = 44100
ksmps = 10
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 16384, 10, 1)

// explosion.orc

instr 2

  freq:k = expon:k(1300, p3, 20)
  boom:a = randi:a(0.305, 750)
  sweep:a = oscili:a(boom, freq, 1)
  kpan:k = linseg:k(0, 0.25, 1, 1, 0, 0.25, 1, 0.25, 0, 2, 0.5, 2.25, 0.5)
  thunder:a = oscili:a(boom, 80, 1)
  outs (sweep * kpan) + (thunder * 0.9), (sweep * (1 - kpan)) + (thunder * 0.9)
endin
</CsInstruments>
<CsScore>
// explosion.sco

i 2 0 6
e
</CsScore>
</CsoundSynthesizer>
