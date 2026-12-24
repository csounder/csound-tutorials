<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; man-mvclpf1.csd: Moog Filter by Fons Adriaensen, 1
; Csound Reference Manual. From The Csound Catalog: Csound Reference Manual. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          instr     1
kenv      linen     p4, 0.1, p3, 0.1
ain       rand      kenv
kfr       expon     220, p3, 1760
asig      mvclpf1   ain, kfr, 0.9
          outall    asig*2.4
          endin
</CsInstruments>
<CsScore>
i 1 0 5 0.9
</CsScore>
</CsoundSynthesizer>
