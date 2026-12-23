<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; 2802.csd: Reading Backward
; Richard Karpen. From The Csound Book, chapter 28. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

           instr 2802       ; TIME-POINTER RUNS BACKWARD
ifreqscale =     1
ispecwp    =     0
ibeg       =     0
iend       =     p4         ; p4 = DURATION OF INPUT SOUND
ktime      line  iend, p3, ibeg ; VALUES GO FROM END TO BEGINNING
asig       pvoc  ktime, ifreqscale, "hellorcb.pvx", ispecwp
           outall asig*.64
           endin
</CsInstruments>
<CsScore>
; ins   strt  dur  srcdur
i 2802  0     5    2.27
</CsScore>
</CsoundSynthesizer>
