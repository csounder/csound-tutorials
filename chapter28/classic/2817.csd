<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; 2817.csd: Backward and Forward at Once
; Richard Karpen. From The Csound Book, chapter 28. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

        instr     2817      ; CROSS-SYNTHESIZER
iamp1   =         1
iamp2   =         0
ifmod   =         1
ktime1  line      0, p3, 2.26
ktime2  line      2.26, p3, 0
        pvbufread ktime1, "hellorcb.pvx"
asig    pvcross   ktime2, ifmod, "hellorcb.pvx", iamp1, iamp2
        outall    asig*.61
        endin
</CsInstruments>
<CsScore>
; ins   strt  dur
i 2817  0     5
</CsScore>
</CsoundSynthesizer>
