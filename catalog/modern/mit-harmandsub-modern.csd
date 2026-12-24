<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// mit-harmandsub-modern.csd: Over and Under
// Schaphor. From The Csound Catalog: MIT, students of Barry Vercoe. Modern (Csound 7) style.

sr = 44100
ksmps = 10
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 512, 10, 1)

ghar@global:i = 1
gsub@global:i = 1

instr 1
  har:i = ghar
  ghar = har + 1
  a1:a = oscil:a(0.854, p5 * har, 1)
  outall a1
endin

instr 2
  sub:i = gsub
  gsub = sub + 1
  a1:a = oscil:a(0.854, p5 * (1 / sub), 1)
  outall a1
endin
</CsInstruments>
<CsScore>
i 1 0 .125 0 40
i 1 +
i 1
i 1
i 1
i 1
i 1
i 1
i 1
i 1
i 1
i 1
i 1
i 1
i 1
i 1
i 2 2 .125 0 840
i 2 +
i 2
i 2
i 2
i 2
i 2
i 2
i 2
i 2
i 2
i 2
i 2
i 2
i 2
i 2
e
</CsScore>
</CsoundSynthesizer>
