<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// bkx-prepared-piano-modern.csd: A Prepared Piano String
// Unknown author. From The Csound Catalog: Books, Concerts and Workshops. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 8, 2, 1, 0.6, 10, 100, 0.001)  // 1 rattle
Tab2@global:i = ftgen(2, 0, 8, 2, 1, 0.7, 50, 500, 1000)  // 1 rubber

instr 1
  seed 0
  // ;             fund        NS detune      stiff decay  HFloss clmp clmp HmRmass scan  init stk vel
  aL:a, aR:a prepiano 110 + rnd(80), 3, 13 + rnd(423), p4, 12, 0.0002, 1, 1, 1, 1000, 0.12, p5, p6, 0.5, 0.1, 1, 2
  outs aL * 0.54, aR * 0.54

endin
</CsInstruments>
<CsScore>
t 0 40
i 1 0.0 2   1 0.169 20
i 1 2   .   1 0.229 40  // 1 -> skip initialisation
i 1 4   .   1 0.339 50
i 1 6   .   1 0.279 60
i 1 8   4.8 1 0.159 20
b 6
i 1 0.0 1    1  0.069 20
i 1 1   .    -1 0.059 40  // 1 -> skip initialisation
i 1 2   .    -1 0.039 60
i 1 3   .    -1 0.079 70
i 1 4   11.8 -1 0.059 60
b 10
i 1 0.0 .5  1 0.069 20
i 1 1   .   1 0.029 40  // 1 -> skip initialisation
i 1 2   .   1 0.039 50
i 1 3   .   1 0.079 60
i 1 4   2.8 1 0.049 40
b 12
i 1 0.0 1    1  0.069 20
i 1 1   .    -1 0.059 40  // 1 -> skip initialisation
i 1 2   .    -1 0.039 60
i 1 3   .    -1 0.079 70
i 1 4   11.8 -1 0.059 60e
</CsScore>
</CsoundSynthesizer>
