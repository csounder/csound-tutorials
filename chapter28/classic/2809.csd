<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; 2809.csd: Transposing with the Formants Preserved
; Richard Karpen. From The Csound Book, chapter 28. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

           instr 2809       ; PITCH CHANGE WITH PRESERVED FORMANTS
ifmod      =     2
iend       =     p4         ; p4 = DURATION OF INPUT SOUND
ispecwp    =     p5         ; JUST NEEDS TO BE NONZERO
ktime      line  0, p3, iend
asig       pvoc  ktime, ifmod, "hellorcb.pvx", ispecwp
           outall asig*.66
           endin
</CsInstruments>
<CsScore>
; THE FORMANTS MOVE UP TOO
; ins   strt  dur   srcdur  warp
i 2809  0     2.27  2.27    0

; THE FORMANTS STAY WHERE THEY WERE
; ins   strt  dur   srcdur  warp
i 2809  2.5   2.27  2.27    1
</CsScore>
</CsoundSynthesizer>
