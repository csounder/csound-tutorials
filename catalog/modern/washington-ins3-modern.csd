<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// washington-ins3-modern.csd: Two Pitches, One Formant
// Hoffman. From The Csound Catalog: University of Washington, students of Richard Karpen. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab2@global:i = ftgen(2, 0, 1024, 19, .5, .5, 270, .5)
Tab4@global:i = ftgen(4, 0, 512, 7, 0, 50, .25, 50, .75, 350, .75, 62, 0)

instr 3
  a3:a = linseg:a(0, p3 * 0.3, 0.598, p3 * 0.7, 0.0513)
  a33:a = expseg:a(650, p3 * 0.8, 670, p3 * 0.2, 650)
  a34:a = expseg:a(280, p3 * 0.8, 270, p3 * 0.2, 280)
  a333:a = linseg:a(20, p3 * 0.5, 820, p3 * 0.5, 20)

  a1:a = fof(a3, a33, a333, 0, 40, 0.003, 0.02, 0.007, 25, 4, 2, p3, 0, 1)
  a11:a = fof(a3, a34, a333, 0, 40, 0.003, 0.02, 0.007, 25, 4, 2, p3, 0, 1)

  outs a1 * 0.2 + a11 * 0.2, a1 * 0.2 + a11 * 0.2

endin
</CsInstruments>
<CsScore>
i 3 0 16
</CsScore>
</CsoundSynthesizer>
