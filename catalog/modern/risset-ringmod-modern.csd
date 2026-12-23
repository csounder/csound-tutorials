<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// risset-ringmod-modern.csd: Ring Modulation
// after Jean-Claude Risset. From The Csound Catalog: Risset Catalog. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab2@global:i = ftgen(2, 0, 512, 7, 0, 43, 1, 171, 1, 84, -1, 171, -1, 43, 0)
Tab3@global:i = ftgen(3, 0, 512, 9, 1, 1, 0)

instr 1
  a1:a = expseg:a(0.001, p7, 1, p3 - p7, 0.001)
  a1 = oscili:a(a1, p4, 3)

  a2:a = oscili:a(p5, p6, 2)
  outall a1 * a2
endin
</CsInstruments>
<CsScore>
i 1 0.000  0.150 424  .61 1000 0.010
i 1 0.150  0.300 727  .61 1000 0.010
i 1 0.450  0.300 1524 .61 2000 0.010
i 1 0.750  0.600 1136 .61 2000 0.010
i 1 1.350  0.600 1342 .61 2000 0.010
i 1 1.950  3.600 424  .61 1000 2.300
i 1 5.550  0.150 727  .61 1000 0.010
i 1 5.700  0.300 1524 .61 2000 0.010
i 1 6.000  0.300 1136 .61 2000 0.010
i 1 6.300  0.600 1342 .61 2000 0.010
i 1 6.900  0.600 424  .61 1000 0.010
i 1 7.500  3.600 727  .61 1000 2.300
i 1 11.100 0.150 1524 .61 2000 0.010
i 1 11.250 0.300 1136 .61 2000 0.010
i 1 11.550 0.300 1342 .61 2000 0.010
i 1 11.850 0.600 424  .61 1000 0.010
i 1 12.450 0.600 727  .61 1000 0.010
i 1 13.050 3.600 1524 .61 2000 2.300
i 1 16.650 0.150 1136 .61 2000 0.010
i 1 16.800 0.300 1342 .61 2000 0.010
e
</CsScore>
</CsoundSynthesizer>
