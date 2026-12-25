<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; rcb-can-cuts.csd: Cut Up a Tin Can
; Unknown author. From The Csound Catalog: Processing Studies. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          instr     1
asource   diskin    "can5.aif", 1, 0, 1
asig      bbcutm    asource, 120, 4, 4, 1, 2, 2, 1.0, 1
          outall    asig*2.2
          endin
</CsInstruments>
<CsScore>
i 1 0 12
</CsScore>
</CsoundSynthesizer>
