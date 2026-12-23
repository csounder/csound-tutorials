<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; 2816.csd: Cross-Synthesis: PVBUFREAD and PVCROSS
; Richard Karpen. From The Csound Book, chapter 28. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

         instr     2816     ; CROSS-SYNTHESIS: PVBUFREAD
ifmod    =         1
ktime1   line      0, p3, 2.28
ktime2   line      0, p3, 1
kamp     line      0, p3, 1
         pvbufread ktime1, "hellorcb.pvx"
asig     pvcross   ktime2, ifmod, "violin.pvx", kamp, 1-kamp
         outall    asig*.76
         endin
</CsInstruments>
<CsScore>
; ins   strt  dur
i 2816  0     10
</CsScore>
</CsoundSynthesizer>
