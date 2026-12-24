<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; man-mvchpf.csd: Voltage-Controlled High-Pass
; Csound Reference Manual. From The Csound Catalog: Csound Reference Manual. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          instr     1
kenv      linen     p4, 0.1, p3, 0.1
ain       rand      kenv
kfr       expon     220, p3, 1760
asig      mvchpf    ain, kfr
          outall    asig
          endin
</CsInstruments>
<CsScore>
i 1 0 5 0.9
</CsScore>
</CsoundSynthesizer>
