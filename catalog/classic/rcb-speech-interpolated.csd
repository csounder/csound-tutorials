<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; rcb-speech-interpolated.csd: A Voice between Two Copies of Itself
; Unknown author. From The Csound Catalog: Processing Studies. Classic style.

sr        =         44100
ksmps     =         10
nchnls    =         2
0dbfs     =         1

          instr     1
iamp1     =         p4
iamp2     =         p5
ifmod     =         p6
ifrq      =         p7
ifrq2     =         p8
k1        line      0, p3, 1.4
k2        line      0, p3, 1
          pvbufread k1, "hamlet.pvc"
a1        pvinterp  k1, ifmod, "hamlet.pvc", ifrq, ifrq2, iamp1, iamp2, k2, k2
          outs      a1, a1
          endin
</CsInstruments>
<CsScore>
f 1 0 4096 10 1

; i st dur amp1 amp2 fmod frq1 frq2

i 1 0 5 1 1 1 1 1

i 1 5 2.5 1 1 .8 2 .7

i 1 7.5 8 1 1 2 .4 2

i 1 15.5 8 .8 .8 0.2 .4 2

i 1 23.5 6 1 1 1 1 .5

i 1 29.6 2 1 1 1 1 1

e
</CsScore>
</CsoundSynthesizer>
