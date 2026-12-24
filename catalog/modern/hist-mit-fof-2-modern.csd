<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// hist-mit-fof-2-modern.csd: FOF, Vowels and a Chorus
// MIT, examples from the class. From The Csound Catalog: Catalog 3.0: Historical. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 8192, 10, 1)

instr 1
  k2:k = linseg:k(0, p3 * 0.1, p5, p3 * 0.9, 0)
  k1:k = oscil:k(2, 3, 1)
  a1:a = fof(k2, p4 + k1, 700, 1, 320, 0.003, 0.2, 0.007, 210, 1, 1, 2, 0, 1)
  outall a1
endin
</CsInstruments>
<CsScore>
i 1 0 6 100 .0488
i . + . 200
i . + . 300
i . + . 400
s
i 1 0   10 200 .0244
i 1 .01 10 205 .0244
i 1 .02 10 210 .0244
i 1 .03 10 190 .0244
i 1 .05 10 195 .0244
e
</CsScore>
</CsoundSynthesizer>
