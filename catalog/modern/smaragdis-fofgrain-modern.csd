<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// smaragdis-fofgrain-modern.csd: fof and grain Side by Side
// Paris Smaragdis. From The Csound Catalog: Smaragdis Collection. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 1024, 10, 1)
Tab2@global:i = ftgen(2, 0, 1024, 19, 0.5, 0.5, 270, 0.5)
Tab3@global:i = ftgen(3, 0, 1024, 7, 0, 124, 1, 900, 0)

instr 1
  a1:a = fof(0.458, 200, 650, 0, 40, 0.003, 0.02, 0.007, 5, 1, 2, p3)

  // a1    fof     15000, 100, 300, 0, 40, .003, .02, .007, 5, 1, 2, p3
  outall a1
endin

instr 2
  a1:a = grain(0.458, 650, 200, 0, 0, 0.02, 1, 3, 0.02, 1)

  // a1    grain   15000, 300, 100, 0, 0, .02, 1, 3, .02, 1
  outall a1
endin
</CsInstruments>
<CsScore>
i 1 0  .5
i 2 .6 .5
</CsScore>
</CsoundSynthesizer>
