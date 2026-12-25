<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// laz-arpeggio-from-a-table-modern.csd: Arpeggio from a Table
// Lazzarini, Yi, ffitch, Heintz, Brandtsegg, McCurdy. From The Csound Catalog: Csound: A Sound and Music Computing System. Modern (Csound 7) style.
// From the book Csound: A Sound and Music Computing System (Springer): https://link.springer.com/book/9783319453682

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// An arpeggiator instrument

size:i = 16384
ifn:i = ftgen(1, 0, size, 7, 0, size * 0.1, 1, size * 0.8, 1, size * 0.1, 0)
ifn = ftgen(2, 0, 4, -2, 1, 1.25, 1.5, 2)

instr 1
  env:k = oscili:k(p4, 1 / p3, 1)
  kpitch:k = table:k(phasor:k(p6), 2, 1)
  sig:a = oscili:a(env, p5 * kpitch)
  outall sig
endin
</CsInstruments>
<CsScore>
i 1 0  10 .5 440 1
i 1 10 6  .5 330 2
e
</CsScore>
</CsoundSynthesizer>
