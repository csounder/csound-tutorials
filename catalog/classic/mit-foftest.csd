<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; mit-foftest.csd: Seven Notes for FOF
; Beth Leibowitz. From The Csound Catalog: MIT, students of Barry Vercoe. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          instr     1
k1        oscil     6, 9, 1
a1        fof       .305, cpspch(p4)+k1, 500, 1, 120, .003, .02, .007, 10, 1, 1, 2, 0
          outall    a1
          endin
</CsInstruments>
<CsScore>
; This score is for testing an fof instrument
; A MINOR PITCH PATTERN
; LOCATED ABOUT MIDDLE C

f 1 0 1024 10 1

i 1 0 3 7.09  ; P4 IS PITCH
i 1 + . 7.11
i 1 + . 8.00
i 1 + . 8.02
i 1 + . 8.00
i 1 + . 7.11
i 1 + 6 7.09
e
</CsScore>
</CsoundSynthesizer>
