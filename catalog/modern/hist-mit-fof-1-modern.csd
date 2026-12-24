<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// hist-mit-fof-1-modern.csd: FOF, a First Sound
// MIT, examples from the class. From The Csound Catalog: Catalog 3.0: Historical. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 8192, 10, 1)

instr 1
  a2:a = line:a(400, p3, 800)
  a1:a = fof(0.671, 5, a2, 1, 1, 0.003, 0.503, 0.1, 3, 1, 1, p3, 0)
  outall a1
endin
</CsInstruments>
<CsScore>
i 1 0 10
</CsScore>
</CsoundSynthesizer>
