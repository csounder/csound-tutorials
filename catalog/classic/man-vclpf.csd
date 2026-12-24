<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; man-vclpf.csd: A Ladder without Delay
; Csound Reference Manual. From The Csound Catalog: Csound Reference Manual. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          instr     1

a1        rand      p4
af        expon     20, p3, 20000
a2        vclpf     a1, af, 0.7
          outall    a2*9.5

          endin
</CsInstruments>
<CsScore>
i 1 0 5 0.1
</CsScore>
</CsoundSynthesizer>
