<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; 2501a.csd: Twelve Places Around You
; Elijah Breder and David McIntyre. From The Csound Book, chapter 25. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          instr     2501              ; THREE CLICKS OF NOISE FROM ONE PLACE
kgo       lfo       1, 4, 3           ; FOUR TIMES A SECOND
aenv      follow2   a(kgo), .001, .08
anoise    pinkish   1
aleft, aright hrtfstat anoise*aenv, p4, p5, "hrtf-44100-left.dat", "hrtf-44100-right.dat"
          outch     1, aleft, 2, aright
          endin
</CsInstruments>
<CsScore>
; IN FRONT, AND THEN AROUND TO THE RIGHT
; ins   strt  dur  az    el
i 2501  0     1    0     0
i 2501  1.2   1    45    0
i 2501  2.4   1    90    0
i 2501  3.6   1    135   0

; BEHIND, AND THEN BACK ALONG THE LEFT
; ins   strt  dur  az    el
i 2501  4.8   1    180   0
i 2501  6     1    -135  0
i 2501  7.2   1    -90   0
i 2501  8.4   1    -45   0

; IN FRONT, BELOW, ABOVE AND OVERHEAD
; ins   strt  dur  az    el
i 2501  9.6   1    0     0
i 2501  10.8  1    0     -40
i 2501  12    1    0     40
i 2501  13.2  1    0     90
</CsScore>
</CsoundSynthesizer>
