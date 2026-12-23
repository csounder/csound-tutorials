<CsoundSynthesizer>
<CsOptions>
-odac -d
</CsOptions>
<CsInstruments>
; 305a.csd: Four Instruments at 333 Hz, with Two Mistakes in the Score
; John ffitch. From The Csound Book, chapter 3. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          instr     307                      ; PURE SINE WAVE AT 333 HZ WITH DECLICKING
aenv      linseg    1, p3-.05, 1, .05, 0, .01, 0
a1        oscili    p4, 333, 1
          outch     1, a1*aenv, 2, a1*aenv
          endin

          instr     308                      ; WHITE NOISE AT 333 HZ WITH DECLICKING
kband     line      p5, p3, p6
aenv      linseg    1, p3-.05, 1, .05, 0, .01, 0
a1        rand      p4
a2        butterbp  a1, 333, kband
          outch     1, a2*aenv, 2, a2*aenv
          endin

          instr     309                      ; IMPURE SINE WAVE AT 333 HZ WITH DECLICKING
k1        gauss     p5*sqrt(10/ksmps)        ; SAME ROUGHNESS AT ANY KSMPS
k2        gauss     p6*sqrt(10/ksmps)
aenv      linseg    1, p3-.05, 1, .05, 0, .01, 0
a1        oscili    p4/2, 333, 1
a2        oscili    p4/2, 333+k1, 1
a3        oscili    p4/2, 333+k2, 1
          outch     1, (a1+a2)*aenv, 2, (a1+a3)*aenv
          endin

          instr     310                      ; PITCHED DRUM
idur      =         p3
iamp2     =         p4*.8
iamp4     =         p4*.3
a5        randi     p4, 1500
a5        oscili    a5, 1/idur, 52
a5        oscili    a5, 4000, 1
a3        oscili    iamp4, 1/idur, 52
a3        oscili    a3, 33.1, 11
a1        oscili    iamp2, 1/idur, 51
a1        oscili    a1, 333, 1
          outch     1, a1+a3+a5, 2, a1+a3+a5
          endin
</CsInstruments>
<CsScore>
f1   0  16384 10 1                              ; sine
f11  0  512   9 10 1 0 16 1.5 0 22 2 0 23 1.5 0 ; partials 10, 16, 22 and 23
f51  0  513   5 256 512 1                       ; envelope
f52  0  513   5 4096 512 1                      ; faster envelope

; ins  strt  dur  amp  bw1  bw2
i 308  0     10   0.3  333  0
; ins  strt  dur  amp    dev1  dev2  xtra
i 309  1     10   0.15   33    33    1
; ins  strt  dur  amp
i 307  2     10
; ins  strt  dur  amp    dev1  dev2  xtra
i 309  3     10   0.15   17.5  17.5
i 309  4     10   0.001
; ins  strt  dur  amp
i 310  5     0.3  0.06
i 310  5     0.1  0.06
i 310  +     .    <
i 310  +     .    .
i 310  +     .    .
i 310  +     .    .
i 310  +     .    .
i 310  +     .    0.27
i 310  7     0.1  0.3
</CsScore>
</CsoundSynthesizer>
