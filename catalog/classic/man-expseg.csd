<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; man-expseg.csd: Exponential Segments
; Kevin Conder. From The Csound Catalog: Csound Reference Manual. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; by Kevin Conder, additions by Menno Knevel 2021

          instr     1

kcps      =         cpspch(p4)                        ; p4 = frequency in pitch-class notation.
kenv      expseg    0.01, p3*0.25, 1, p3*0.75, 0.001  ; amplitude envelope.
kamp      =         kenv
a1        oscili    kamp, kcps
          outs      a1*.85, a1*.85

          endin
</CsInstruments>
<CsScore>
i 1 0 0.5 8.00
i 1 1 0.5 8.01
i 1 2 0.5 8.02
i 1 3 2.0 8.03
e
</CsScore>
</CsoundSynthesizer>
