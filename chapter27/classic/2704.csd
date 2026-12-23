<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; 2704.csd: Resynthesis with a Glissando
; Magdalena Klapper. From The Csound Book, chapter 27. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          instr     2704              ; ADDITIVE RESYNTHESIS WITH DYNAMIC FM
iamod     =         p4
ifmodst   =         p5
ifmodnd   =         p6
ismod     =         p7
kfmod     line      ifmodst, p3, ifmodnd
asig      adsyn     iamod, kfmod, ismod, p8
          outall    asig
          endin
</CsInstruments>
<CsScore>
; ins   strt  dur  amp  freq1  freq2  speed  file
i 2704  0     .54  2.2  1      1.5    .5     "a3_2.het"
</CsScore>
</CsoundSynthesizer>
