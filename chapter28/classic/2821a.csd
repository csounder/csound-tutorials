<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; 2821a.csd: From Alto Sax to Violin, Second Version
; Richard Karpen. From The Csound Book, chapter 28. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

        instr     2821      ; CROSS-SYNTHESIS: CONTROL OVER AMP & PITCH
ifreq1  =         1
ifreq2  =         cpspch(8.03)/cpspch(8.00)   ; TRANSPOSE UP A MINOR 3RD
ifmod   =         .5        ; TRANSPOSE THE WHOLE THING DOWN AN OCTAVE
kamp1   line      2, p3, 1
kamp2   expon     1, p3, 4
kinterp line      0, p3, 1
ktime   line      0, p3, 1.15
        pvbufread ktime, "violin.pvx"
asig    pvinterp  ktime, ifmod, "altosax.pvx", ifreq1, ifreq2, kamp1, kamp2, kinterp, kinterp
        outall    asig*.8
        endin
</CsInstruments>
<CsScore>
; ins   strt  dur
i 2821  0     10
</CsScore>
</CsoundSynthesizer>
