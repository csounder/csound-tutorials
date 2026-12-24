<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// washington-ins1-modern.csd: FOF at 670 Hz
// Hoffman. From The Csound Catalog: University of Washington, students of Richard Karpen. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab2@global:i = ftgen(2, 0, 1024, 19, .5, .5, 270, .5)
Tab4@global:i = ftgen(4, 0, 512, 7, 0, 50, .25, 50, .75, 350, .75, 62, 0)

freq:i = p4

instr 1
  a3:a = linseg:a(0, p3 * 0.3, 0.153, p3 * 0.2, 0.191, p3 * 0.5, 0.458)
  a33:a = expseg:a(668, p3 * 0.8, 672, p3 * 0.2, 667)
  a333:a = linseg:a(20, p3 * 0.2, p6, p3 * 0.8, 20)

  a1:a = fof(a3 * p7, a33, a333, 0, 0, 0.1, 0.12, 0.009, 100, 4, 2, p3, 0, 1)

  outs a1 * 0.05, a1 * 0.05

endin
</CsInstruments>
<CsScore>
i 1 0 25 0 0 490 1
</CsScore>
</CsoundSynthesizer>
