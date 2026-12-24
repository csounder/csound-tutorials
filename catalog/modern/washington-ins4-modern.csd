<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// washington-ins4-modern.csd: FM inside the Grains
// Hoffman. From The Csound Catalog: University of Washington, students of Richard Karpen. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 4096, 10, 1)
Tab2@global:i = ftgen(2, 0, 1024, 9, .5, .5, 270, .5)
Tab4@global:i = ftgen(4, 0, 512, 5, .01, 50, .25, 50, .75, 350, .75, 62, .01)

instr 4

  a3:a = linseg:a(0, p3 * 0.6, 1.02, p3 * 0.2, 0.92, p3 * 0.05, 0.409, p3 * 0.05, 0.164, p3 * 0.1, 0)

  carr:a = linseg:a(280, p3, 230)
  ndex:i = 1.5
  modfr:i = 40
  dev:i = ndex * modfr
  freq:i = p4
  env:k = p5
  modsig:a = oscil:a(dev, modfr, 1)

  a1:a = fof(0.15, 2, carr + modsig * p4, 0, 1, 0.00003, 0.5, 0.1, 300, 2, 4, p3, 0, 1)

  outs a1 * 0.9 * a3, a1 * 5.5 * a3
endin
</CsInstruments>
<CsScore>
i 4 0 20 .3 1
</CsScore>
</CsoundSynthesizer>
