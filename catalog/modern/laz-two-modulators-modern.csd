<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// laz-two-modulators-modern.csd: FM with Two Modulators
// Lazzarini, Yi, ffitch, Heintz, Brandtsegg, McCurdy. From The Csound Catalog: Csound: A Sound and Music Computing System. Modern (Csound 7) style.
// From the book Csound: A Sound and Music Computing System (Springer): https://link.springer.com/book/9783319453682

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

opcode EnvOsc, a, aaiiij
  amp:a, afr:a, iri:i, dur:i, dec:i, ifn:i xin
  a1:a = oscili:a(amp, afr, ifn)
  a2:a = linen:a(a1, iri, dur, dec)
  xout a2
endop

instr 1
  mod1:a = EnvOsc(a(p6 * p5), a(p5), 0.1, p3, 0.1)
  mod2:a = EnvOsc(a(p7 * p5), a(p5 * 3), 0.2, p3, 0.4)
  sig:a = EnvOsc(a(p4), mod1 + mod2 + p5, 0.01, p3, 0.1)
  outall sig
endin
</CsInstruments>
<CsScore>
i 1 0   1   .4 440 2.5 1.5
i 1 1   1   .4 330 2.5 1.5
i 1 2   1   .4 392 2.5 1.5
i 1 3   3   .4 220 2.5 1.5
i 1 6   0.5 .4 440 2.5 1.5
i 1 6.5 0.5 .4 494 2.5 1.5
i 1 7   4   .4 165 2.5 1.5
e
</CsScore>
</CsoundSynthesizer>
