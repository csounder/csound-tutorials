<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; 2007.csd: A Filter and Its Twin, by Convolution
; R. Erik Spjut. From The Csound Book, chapter 20. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          instr     2007              ; DIRECT IMPLEMENTATION
iharm     =         int(sr/p4/2)-1
abuzz     linseg    0, .45*p3, 0, .1*p3, .25, .44*p3, .25, .01*p3, 0, 1, 0
aran      linseg    0, .01*p3, .25, .44*p3, .25, .1*p3, 0, 1, 0
a2        buzz      abuzz, p4, iharm, 1, -1
a3        trirand   1
a4        =         a2+a3*aran        ; NOISE, WHICH BECOMES A BUZZ
a5        reson     a4, sr/100, sr/5000 ; SAME SETTINGS AS THE TEST IMPULSE
a6        balance   a5, abuzz+aran
          outall    a6
          display   a6, p3/5
          dispfft   a6, p3/5, 4096, 0, 1
          endin

          instr     2008              ; CONVOLUTION
iharm     =         int(sr/p4/2)-1
abuzz     linseg    0, .45*p3, 0, .1*p3, .25, .44*p3, .25, .01*p3, 0, 1, 0
aran      linseg    0, .01*p3, .25, .44*p3, .25, .1*p3, 0, 1, 0
a2        buzz      abuzz, p4, iharm, 1, -1
a3        trirand   1
a4        =         a2+a3*aran        ; NOISE, WHICH BECOMES A BUZZ
a5        ftconv    a4, 2, 1024       ; THE IMPULSE RESPONSE IS IN TABLE 2
adely     delay     abuzz+aran, 1024/sr ; FTCONV ANSWERS 1024 SAMPLES LATER
a6        balance   a5, adely
          outall    a6
          display   a6, p3/5
          dispfft   a6, p3/5, 4096, 0, 1
          endin
</CsInstruments>
<CsScore>
f1   0  16384 10 1                   ; sine
f2   0  8192  1 "reson_10.aif" 0 0 0 ; 8192 samples: the impulse response of the same filter

; WITH RESON
; ins   strt  dur  freq
i 2007  0     6    110.25

; WITH FTCONV
; ins   strt  dur  freq
i 2008  6     6    110.25
</CsScore>
</CsoundSynthesizer>
