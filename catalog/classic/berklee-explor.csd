<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; berklee-explor.csd: Exploration
; Berklee College of Music student. From The Csound Catalog: Berklee College of Music, students of Richard Boulanger. Classic style.

sr        =         44100
ksmps     =         10
nchnls    =         2
0dbfs     =         1

          instr     1
k3        expon     .0259, 2, 0.01
k2        expon     10, 2, 0.01
k1        oscil     k2, 5, 1
a1        oscil     k3, cpspch(p4)+k1, 3

          outall    a1

          endin

          instr     2
k3        expon     .0259, 2, 0.01
k2        expon     10, 2, 0.01
k1        oscil     k2, 5, 1
a1        oscil     k3, cpspch(p4)+k1, 3

          outall    a1

          endin

          instr     3
k1        linseg    0, 1, 10000, 55, 15, 0, 45
a1        oscil     .00519, k1, 1
k2        linseg    0, 1.02, 10000, 55.3, 15, 0, 45
a2        oscil     .00519, k1, 1
k3        linseg    0, .07, 10000, 55.1, 15, 0, 45
a3        oscil     .00519, k1, 1
k4        linseg    0, 1.2, 10000, 55.4, 15, 0, 45
a4        oscil     .00519, k1, 1
k5        linseg    0, 1.1, 10000, 54.8, 15, 0, 45
a5        oscil     .00519, k1, 1
k6        linseg    0, 1.4, 10000, 54.5, 15, 0, 45
a6        oscil     .00519, k1, 1
          outall    a1+a2+a3+a4+a5+a6
          endin

          instr     4
k23       oscil     .0519, 3, 1
k22       oscil     k23, 400, 2
a21       oscil     k22, p4, 3
a22       reverb    a21, 4
          outall    a22
          endin
</CsInstruments>
<CsScore>
f 1 0 256 7 0 128 1 0 -1 128 0 1  ; SAWTOOTH
f 2 0 256 10 1  ; SINE WAVE
f 3 0 256 7 0 .01 1 127.99 1 0 -1 127.99 -1 .01 0  ; 50% PULSE WAVE

i 1 0  2  8.09
i 1 2  4  8.05
i 1 4  6  8.09
i 1 6  8  8.11
i 1 20 22 8.09
i 1 22 23 8.09
i 1 23 24 8.05
i 1 24 25 8.05
i 1 25 26 8.09
i 1 26 27 8.09
i 1 27 28 8.11
i 1 28 29 8.11
i 1 40 41 8.09
i 1 41 42 8.09
i 1 43 44 8.05
i 1 44 45 8.05
i 1 45 46 8.09
i 1 46 47 8.09
i 1 47 48 8.11
i 1 48 49 8.11

i 2 40 41 9.01
i 2 41 42 9.01
i 2 43 44 8.09
i 2 44 45 8.09
i 2 45 46 9.01
i 2 46 47 9.01
i 2 47 48 9.03
i 2 48 49 9.03
i 3 0  45

i 4 20 22    55
i 4 27 28.09 110
i 4 31 31.08 440
i 4 44 48    55
i 4 55 60    59
e
</CsScore>
</CsoundSynthesizer>
