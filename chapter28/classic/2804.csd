<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; 2804.csd: Preserving the Attack
; Richard Karpen. From The Csound Book, chapter 28. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

           instr 2804       ; ATTACK AND END KEEP THEIR SPEED
ifreqscale =     1
ispecwp    =     0
iend       =     p4         ; p4 = DURATION OF INPUT SOUND
ktime      linseg 0, .1, .1, p3-.2, iend-.1, .1, iend
asig       pvoc  ktime, ifreqscale, "marimba.pvx", ispecwp
           outall asig*.68
           endin
</CsInstruments>
<CsScore>
; ins   strt  dur  srcdur
i 2804  0     5    1
i 2804  5     7    1
i 2804  12    2    1
i 2804  14    .5   1
</CsScore>
</CsoundSynthesizer>
