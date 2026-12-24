<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// washington-ins5-modern.csd: Falling Octaves
// Hoffman. From The Csound Catalog: University of Washington, students of Richard Karpen. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab2@global:i = ftgen(2, 0, 1024, 19, .5, .5, 270, .5)
Tab4@global:i = ftgen(4, 0, 512, 7, 0, 50, .25, 50, .75, 350, .75, 62, 0)

freq:i = p4

instr 5
  a3:a = linseg:a(0, p3 * 0.3, 1.73, p3 * 0.7, 0.148)
  a33:a = expseg:a(661, p3 * 0.8, 665, p3 * 0.2, 660)
  a333:a = linseg:a(20, p3 * 0.5, 820, p3 * 0.5, 20)

  k1:k = linseg:k(10, p3 * 0.5, 8, p3 * 0.5, 0)

  a1:a = fof(a3, a33, a333, k1, 40, 0.003, 0.02, 0.007, 25, 4, 2, p3, 0, 1)

  outs a1 * 0.5, a1 * 0.5

endin
</CsInstruments>
<CsScore>
i 5 0 16
</CsScore>
</CsoundSynthesizer>
