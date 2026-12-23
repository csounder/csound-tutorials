<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; 2818.csd: PVINTERP: from Marimba to Violin
; Richard Karpen. From The Csound Book, chapter 28. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

        instr     2818      ; CROSS-SYNTHESIS INTERPOLATES BETWEEN 2 FILES
ifmod   =         1
iamp1   =         1
iamp2   =         2
ifreq1  =         1
ifreq2  =         1
ktime   line      0, p3, 1
kinterp line      0, p3, 1
        pvbufread ktime, "violin.pvx"
asig    pvinterp  ktime, ifmod, "marimba.pvx", ifreq1, ifreq2, iamp1, iamp2, kinterp, kinterp
        outall    asig*.43
        endin
</CsInstruments>
<CsScore>
; ins   strt  dur
i 2818  0     5
</CsScore>
</CsoundSynthesizer>
