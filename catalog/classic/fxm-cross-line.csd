<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; fxm-cross-line.csd: From Brahms to Hamlet
; Unknown author. From The Csound Catalog: Dr.B's Models: Effects and Space. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          instr     1

asig1     soundin   "mu_brahms.aif"
asig2     soundin   "sp_hamlet.aif"

fsig1     pvsanal   asig1, 8192, 4096, 1024, 0
fsig2     pvsanal   asig2, 8192, 4096, 1024, 0

kcross    line      0, p3, 1

; kcross randh 1, 5
; kcross linseg 0,p3/4,1,p3/4,1,p3/4,0,p3/4,0

fcross    pvscross  fsig1, fsig2, 1-abs(kcross), abs(kcross)

across    pvsynth   fcross

; printk2 kcross

          outall    across

          endin
</CsInstruments>
<CsScore>
i 1 0 14

e
</CsScore>
</CsoundSynthesizer>
