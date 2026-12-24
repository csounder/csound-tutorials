<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; book-spjutpw.csd: A Wave That Changes Its Symmetry
; Erik Spjut. From The Csound Catalog: Csound Book Authors. Classic style.

sr        =         44100
ksmps     =         10
nchnls    =         2
0dbfs     =         1

          instr     1
a1        linseg    0.1, 0.05, .0854, p3-.1, .854, 0.05, 0.1
k3        linseg    0, 0.05, 0, p3-.1, 1, 0.05, 1
k1        phasor    p5        ; p5 IS NOTE FREQUENCY IN CPS
k2        =         (k1 < k3 ? (k1 /(2*k3)): ((1-2*k3+k1)/(2*(1-k3))))
; k3 IS THE SYMMETRY INDEX, VARIES FROM 0 TO 1. 0.5 GIVES TRIANGLE WAVE
k4        tablei    k2, 1, 1  ; TABLE 1 SHOULD CONTAIN A TRIANGLE WAVE, THE
; SECOND 1 INDICATE USE NORMALIZED (0-1) INDEX INTO TABLE
a2        =         k4        ; a2 IS YOUR AUDIO OUT. MULTIPLY BY AMPLITUDE BEFORE SENDING
          outall    a2*a1
          endin
</CsInstruments>
<CsScore>
; TRIANGLE
f 1 0 4096 10 1000 0 -111.111111 0 40 0 -20.4081633 0 12.345679 0 -8.26446281 0 5.91715976 0
    -4.44444444 0 3.46020761 0 -2.7700831 0 2.2675737
; SQUARE
; F1 0 4096 9 1 1000 0 3 333.333333 0 5 200 0 7 142.857143 0 9 111.111111 0 11 90.9090909 0 13 76.9230769 0 15 66.6666667 0 17 58.8235294 0 19 52.6315789 0 21 47.6190476 0

i 1 0  5 0 440
i 1 5  5 0 220
i 1 10 5 0 110
</CsScore>
</CsoundSynthesizer>
