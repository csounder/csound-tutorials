<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; 2808.csd: A Time-Varying Transposition
; Richard Karpen. From The Csound Book, chapter 28. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

           instr 2808       ; TIME-VARYING PITCH CHANGE
ispecwp    =     0
iend       =     p4         ; p4 = DURATION OF INPUT SOUND
ktime      line  0, p3, iend
kfreq      line  .5, p3, 2  ; TWO OCTAVES OVER THE DURATION
asig       pvoc  ktime, kfreq, "hellorcb.pvx", ispecwp
           outall asig*.53
           endin
</CsInstruments>
<CsScore>
; ins   strt  dur  srcdur
i 2808  0     5    2.27
</CsScore>
</CsoundSynthesizer>
