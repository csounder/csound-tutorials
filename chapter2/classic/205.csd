<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; 205.csd: A Simple Waveshaper with Normalization
; Jon Christopher Nelson. From The Csound Book, chapter 2. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          instr     205                      ; SIMPLE WAVESHAPING
ksweep    linseg    0, p3*.5, .49, p3*.5, 0  ; INDEX SWEEP FUNCTION
aindex    oscili    ksweep, p5, 2            ; SOUND TO WAVESHAPE
atable    tablei    aindex, 26, 1, .5        ; WAVESHAPE AINDEX
knorm     tablei    ksweep*2, 27, 1          ; MAKE NORMALIZATION FUNCTION
kenv      linen     p4, .01, p3, .02         ; AMPLITUDE ENVELOPE
          outall    (atable*knorm)*kenv      ; NORMALIZE AND IMPOSE ENVELOPE
          endin
</CsInstruments>
<CsScore>
f2   0  8192  10 1                    ; sine
f26  0  1025  7 -1 256 -1 513 1 256 1 ; waveshaping function
f27  0  513   4 26 1                  ; its amplitude normalizer

; ins  strt  dur  amp  frq
i 205  0     3    0.6  440
i 205  4     .    .    220
i 205  8     .    .    110
</CsScore>
</CsoundSynthesizer>
