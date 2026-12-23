<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; 2821.csd: From Alto Sax to Violin
; Richard Karpen. From The Csound Book, chapter 28. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

        instr     2821      ; CROSS-SYNTHESIS: CONTROL OVER AMP & PITCH
ifreq1  =         1
ifreq2  =         cpspch(8.00)/cpspch(8.03)   ; TRANSPOSE DOWN A MINOR 3RD
ifmod   =         .5        ; TRANSPOSE THE WHOLE THING DOWN AN OCTAVE
kamp1   line      1, p3, 2
kamp2   expon     2, p3, 3
kinterp line      0, p3, 1
ktime   line      0, p3, 1
        pvbufread ktime, "violin.pvx"
asig    pvinterp  ktime, ifmod, "altosax.pvx", ifreq1, ifreq2, kamp1, kamp2, kinterp, kinterp
        outall    asig*.44
        endin
</CsInstruments>
<CsScore>
; ins   strt  dur
i 2821  0     6
</CsScore>
</CsoundSynthesizer>
