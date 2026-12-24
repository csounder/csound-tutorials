<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; mit-magfm.csd: A New Kind of FM
; Tom V. J. Maglione. From The Csound Catalog: MIT, students of Barry Vercoe. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; FILENAME: FM.ORC
; PURPOSE: TO CREATE AN INSTRUMENT CAPABLE OF TESTING THE LATEST FM SYNTHESIS
; TECHNIQUES.
; WRITTEN BY:
; TOM V. J. MAGLIONE
; WRITTEN ON: WEDNESDAY 26-OCTOBER-1988, 16:59

; gipi          =         3.1415926
          instr     1
; NOTE THAT:
; P6        =         I (Modulation index)
; P7        =         r = control ratio
; P8        =         fc = carrier frequency
; P9        =         fm = modulating frequency
; table1    =         gen12 Bessel functions
; table2    =         sine wave table
; table3    =         cosine wave table
kenv      linseg    0, 0.1, 1, p3-0.3, 1, 0.2, 0
k1        =         p6 * (p7 - 1/p7)/2
k2a       =         p6 * (p7 + 1/p7)/2
k2b       =         p9 * k2a
k3a       table     k1*2, 1, 0, 0, 0
k3b       =         k3a*(-1/2)
a1        oscil     k2b, p9, 3
a2        oscil     k1, p9, 3
a3        =         kenv*.305*exp(a2+k3b)
; asig          oscil     a3,p8,2,frac(a1/(2*gapi))
asig      oscil     a3, p8+a1, 2
          outs1     asig
          endin

          instr     2
; THIS INSTRUMENT EXPLORES THE EFFECT OF RAMPING THE MODULATION INDEX FOR THREE
; DIFFERENT VALUES OF RATIO, R:
kenv      linseg    0, 0.1, 1, p3-0.3, 1, 0.2, 0
kramp     linseg    0, p3/2, p6, p3/2, 0
k1        =         kramp * (p7 - 1/p7)/2
k2a       =         kramp * (p7 + 1/p7)/2
k2b       =         p9 * k2a
k3a       table     k1*2, 1, 0, 0, 0
k3b       =         k3a * (-1/2)
a1        oscil     k2b, p9, 3
a2        oscil     k1, p9, 3
a3        =         kenv * .305 * exp(a2+k3b)
asig      oscil     a3, p8+a1, 2
          outs2     asig
          endin

          instr     3
; THIS INSTRUMENT EXPLORES THE RAMPING OF THE RATIO, R:
kenv      linseg    0, 0.1, 1, p3-0.3, 1, 0.2, 0
kramp     linseg    0.8, p3/2, 1.25, p3/2, 0.8
k1        =         p6 * (kramp - 1/kramp)/2
k2a       =         p6 * (kramp + 1/kramp)/2
k2b       =         p9 * k2a
k3a       table     k1*2, 1, 0, 0, 0
k3b       =         k3a * (-1/2)
a1        oscil     k2b, p9, 3
a2        oscil     k1, p9, 3
a3        =         kenv * .305 * exp(a2+k3b)
asig      oscil     a3, p8+a1, 2
          outs1     asig
          endin
</CsInstruments>
<CsScore>
; FILENAME: FM.SCO
; Purpose: test new fm synthesis in jaes sept 1988.
; WRITTEN BY:
; TOM V. J. MAGLIONE
; Written on: wednesday 26-october-1988, 16:32
f 1 0 8192 -12 8  ; BESSEL FUNCTION TABLE
f 2 0 8192 9 1 1 0  ; SINE WAVE TABLE
f 3 0 8192 9 1 1 90  ; COSINE WAVE TABLE
i 1 0  2 0 0 4 1    400 200
i 1 2  2 0 0 4 1.25 400 200
i 1 4  2 0 0 4 0.8  400 200
i 2 6  2 0 0 4 1    400 200
i 2 8  2 0 0 4 1.25 400 200
i 2 10 2 0 0 4 0.8  400 200
i 3 12 2 0 0 0 0    400 200
i 3 14 2 0 0 1 0    400 200
i 3 16 2 0 0 2 0    400 200
i 3 18 2 0 0 3 0    400 200
i 3 20 2 0 0 4 0    400 200
e
</CsScore>
</CsoundSynthesizer>
