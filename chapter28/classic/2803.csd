<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; 2803.csd: An Exponential Time-Pointer
; Richard Karpen. From The Csound Book, chapter 28. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

           instr 2803       ; EXPONENTIAL TIME-POINTER
ifreqscale =     1
ispecwp    =     0
iend       =     p4         ; p4 = DURATION OF INPUT SOUND
ktime      expon iend*.2, p3, iend
asig       pvoc  ktime, ifreqscale, "hellorcb.pvx", ispecwp
           outall asig*.73
           endin
</CsInstruments>
<CsScore>
; ins   strt  dur  srcdur
i 2803  0     6    2.27
</CsScore>
</CsoundSynthesizer>
