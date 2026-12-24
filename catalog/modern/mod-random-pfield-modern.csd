<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// mod-random-pfield-modern.csd: Chance Written in the Score
// Unknown author. From The Csound Catalog: Dr.B's Models: Synthesis and Generative. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

seed 0

instr 1

  ipr:i = p(4)
  env:a = linen:a(1, 0, p3, 0.2)
  sig:a = poscil:a(0.5, p4)
  outs sig * env, sig * env

endin
</CsInstruments>
<CsScore>
i 1 0 1 [~ * 200]  // random between 0-200
i 1 + 1 [~ * 200]
i 1 + 2 [~ * 200]

e
</CsScore>
</CsoundSynthesizer>
