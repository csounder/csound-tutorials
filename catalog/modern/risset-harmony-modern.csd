<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// risset-harmony-modern.csd: Risset: Harmony Becomes Timbre
// after Jean-Claude Risset. From The Csound Catalog: Risset Catalog. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 513, 5, .01, 512, 1)
Tab2@global:i = ftgen(2, 0, 512, 9, 1, 1, 0)
Tab3@global:i = ftgen(3, 0, 512, 9, 0, 42, 1, 172, 1, 84, -1, 172, -1, 42, 0)
Tab4@global:i = ftgen(4, 0, 513, 5, 1, 512, .00195)

// Risset "Harmony/Timbre" #550

instr 1
  k1:k = envlpx:k(p4, p5, p3, p6, 1, 1, 0.01)
  a1:a = oscili:a(k1, p7, 2)
  a2:a = oscili:a(p8, p9, 3)
  outall a1 * a2 * 4
endin

instr 2
  i1:i = 1 / p3
  k1:k = oscil:k(p4, i1, 4)
  a1:a = oscili:a(k1, p5, 2)
  outall a1 * 2
endin
</CsInstruments>
<CsScore>
// Risset "Harmony/Timbre" #550

f 0 1
s

i 1 .5  .6   36    .01   .6  424  .0011 1000
i 1 .6  .6   36    .01   .6  727  .0011 1000
i 1 .9  3.6  36    2.30  1.2 424  .0011 1000
i 1 .9  .6   36    .01   .6  1542 .0011 2000
i 1 1.0 3.5  36    3.2   1.2 727  .0011 1000
i 1 1.1 .6   36    .01   .6  1136 .0011 2000
i 1 1.3 3.2  36    1.9   1.2 1542 .0011 2000
i 1 1.4 .6   36    .01   .6  1342 .0011 2000
i 1 1.5 3.0  36    1.9   1.2 1136 .0011 2000
i 1 1.8 2.7  36    1.4   1.2 1342 .0011 2000
i 2 4.0 10.0 .122  273.0
i 2 4.0 7.5  .061  455
i 2 4.0 4.5  .061  576
i 2 4.0 6.5  .0458 648
i 2 4.0 4.0  .0458 864
end
</CsScore>
</CsoundSynthesizer>
