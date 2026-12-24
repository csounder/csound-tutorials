<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// mod-fof-aw-modern.csd: One Formant at 840 Hz
// Gadi Sassoon. From The Csound Catalog: Dr.B's Models: Synthesis and Generative. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 4096, 10, 1)
Tab2@global:i = ftgen(2, 0, 1024, 19, .5, .5, 270, .5)

instr 1401
  a1:a = fof(0.458, 200, 840, 0, 40, 0.003, 0.02, 0.007, 5, 1, 2, p3)
  outall a1
endin
</CsInstruments>
<CsScore>
i 1401 0 3
</CsScore>
</CsoundSynthesizer>
