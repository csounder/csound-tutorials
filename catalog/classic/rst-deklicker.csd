<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; rst-deklicker.csd: A Note that Never Clicks
; Søren Jakobsen. From The Csound Catalog: Csoundy Days: Pieces, Effects and Experiments. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

gka       init      0.0
gidur     init      1.0
          instr     1
          xtratim   gidur
itie      tival
gka       linsegr   i(gka), 2, 1, gidur, 0
asig      poscil3   interp(gka, 0, 1), 300, -1, -itie
          outs      asig
          endin
</CsInstruments>
<CsScore>
i 1 0   -1
i 1 0.5 -1
i -1 1
e 2
</CsScore>
</CsoundSynthesizer>
