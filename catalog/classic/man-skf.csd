<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; man-skf.csd: Sallen-Key Filter
; Csound Reference Manual. From The Csound Catalog: Csound Reference Manual. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          instr     1
alp       =         diskin:a("fox.wav", 1, 0, 1)/3
af        expon     100, p3, 10000
a3        skf       alp, af, 1.516, p5
          outall    a3*2.6
          endin
</CsInstruments>
<CsScore>
i 1 0  10 0.2 0  ; lowpass
i 1 10 10 0.2 1  ; highpass
</CsScore>
</CsoundSynthesizer>
