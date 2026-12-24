<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; man-mvclpf4.csd: Moog Filter by Fons Adriaensen, 4
; Csound Reference Manual. From The Csound Catalog: Csound Reference Manual. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          instr     1
asig[]    init      4
kenv      linen     p4, 0.1, p3, 0.1
ain       rand      kenv
kfr       expon     220, p3, 1760
asig[0], asig[1], asig[2], asig[3] mvclpf4   ain, kfr, 0.9
          outall    asig[p5]
          endin
</CsInstruments>
<CsScore>
i 1 0 5 0.9 0
i 1 + 5 0.9 1
i 1 + 5 0.9 2
i 1 + 5 0.9 3
</CsScore>
</CsoundSynthesizer>
