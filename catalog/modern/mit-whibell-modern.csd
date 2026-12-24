<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// mit-whibell-modern.csd: Bell after Chowning
// White. From The Csound Catalog: MIT, students of Barry Vercoe. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 1025, 7, 0, 250, .4, 100, .3, 875, 1)
Tab2@global:i = ftgen(2, 0, 1025, 10, 1)

// chowning's bell sound, p.25

instr 1
  k1:k = envlpx:k(0.854, 0.01, p3, p3 * 0.9, 1, 0.5, 0.01)
  k2:k = envlpx:k(10, 0.01, p3, p3 * 0.9, 1, 0.5, 0.01)
  a1:a = foscili(k1, cpspch(p4), 1, 1.4, k2, 2)
  outs a1, a1
endin
</CsInstruments>
<CsScore>
// Optional funky fn table: f2 0 1025 09 1 1.34 1 2 .45 1 .32 .5 1
i 1 0 1 5.07
i 1 1 1 9.07
i 1 3 3 8.07
e
</CsScore>
</CsoundSynthesizer>
