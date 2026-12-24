<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; hrt-score-random.csd: The Score Throws the Dice
; Unknown author. From The Csound Catalog: Dr.B's Models: Triggers, Toggles and Tools. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          seed      0

          instr     1

ipr       =         p(4)
aenv      linen     1, 0, p3, .2
asig      poscil    .5, p4
          outs      asig * aenv, asig * aenv

          endin
</CsInstruments>
<CsScore>
i 1 0 1 [~ * 200]  ; random between 0-200
i 1 + 1 [~ * 200]
i 1 + 2 [~ * 200]

e
</CsScore>
</CsoundSynthesizer>
