<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// hrt-score-random-modern.csd: The Score Throws the Dice
// Unknown author. From The Csound Catalog: Dr.B's Models: Triggers, Toggles and Tools. Modern (Csound 7) style.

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
