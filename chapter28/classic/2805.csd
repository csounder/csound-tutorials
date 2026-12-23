<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; 2805.csd: Transposing without Changing the Speed
; Richard Karpen. From The Csound Book, chapter 28. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

           instr 2805       ; PITCH IS INDEPENDENT OF TIME
ispecwp    =     0
iend       =     p4         ; p4 = DURATION OF INPUT SOUND
ifmod      =     p5
ktime      line  0, p3, iend
asig       pvoc  ktime, ifmod, "hellorcb.pvx", ispecwp
           outall asig*.62
           endin
</CsInstruments>
<CsScore>
; NO CHANGE IN PITCH (2805)
; ins   strt  dur   srcdur  freq
i 2805  0     2.27  2.27    1

; UP AN OCTAVE (2806)
; ins   strt  dur   srcdur  freq
i 2805  2.5   2.27  2.27    2

; DOWN AN OCTAVE (2807)
; ins   strt  dur   srcdur  freq
i 2805  5     2.27  2.27    .5
</CsScore>
</CsoundSynthesizer>
