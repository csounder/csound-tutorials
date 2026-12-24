<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// washington-ins6-modern.csd: Octaves in Motion
// Hoffman. From The Csound Catalog: University of Washington, students of Richard Karpen. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab2@global:i = ftgen(2, 0, 1024, 9, .5, .5, 270, .5)
Tab4@global:i = ftgen(4, 0, 512, 5, .01, 50, .25, 50, .75, 350, .75, 62, .01)

instr 6
  a3:a = linseg:a(0, p3 * 0.3, 0.0961, p3 * 0.6, 0.0214)
  a33:a = expseg:a(701, p3 * 0.8, 705, p3 * 0.2, 700)
  a333:a = expseg:a(760, p3 * 0.45, 780, p3 * 0.55, 860)
  env:k = expseg:k(10, p3 * 0.3, 15, p3 * 0.4, 20, p3 * 0.2, 17, p3 * 0.05, 10, p3 * 0.05, 0.005)

  k1:k = linseg:k(2.7, p3 * 0.2, 8.8, p3 * 0.2, 7.9, p3 * 0.3, 4.4, p3 * 0.2, 1.2, p3 * 0.1, 1.4)

  a1:a = fof(a3, a33, a333, k1, 25, 0.009, 0.055, 0.01, 250, 2, 2, p3, 0, 1)

  outs a1 * 0.3 * env, a1 * 0.3 * env

endin
</CsInstruments>
<CsScore>
i 6 0 15
</CsScore>
</CsoundSynthesizer>
