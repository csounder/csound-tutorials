<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; 1103.csd: Seven Oscillators, Harmonic and Inharmonic
; Rajmil Fischman, 1997. From The Csound Book, chapter 11. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          instr     1103                     ; SEVEN COMPONENTS
kenv      linen     p4, .1, p3, .1           ; OVERALL ENVELOPE
a1        oscil     p6, p5*p7, 1             ; COMPONENT 1
a2        oscil     p8, p5*p9, 1             ; COMPONENT 2
a3        oscil     p10, p5*p11, 1           ; COMPONENT 3
a4        oscil     p12, p5*p13, 1           ; COMPONENT 4
a5        oscil     p14, p5*p15, 1           ; COMPONENT 5
a6        oscil     p16, p5*p17, 1           ; COMPONENT 6
a7        oscil     p18, p5*p19, 1           ; COMPONENT 7
          outall    kenv*(a1+a2+a3+a4+a5+a6+a7)/7      ; MIX AND OUTPUT
          endin
</CsInstruments>
<CsScore>
f1   0  8192  10 1 ; sine wave

; harmonic: whole-number ratios
; ins   strt  dur  amp  frq  a1  f1  a2   f2    a3   f3    a4   f4    a5   f5    a6   f6    a7   f7
i 1103  0     2    0.6  280  1   1   .68  2     .79  3     .67  4     .59  5     .82  6     .34  7

; inharmonic: the same amplitudes, new ratios
; ins   strt  dur  amp  frq  a1  f1  a2   f2    a3   f3    a4   f4    a5   f5    a6   f6    a7   f7
i 1103  3     2    0.6  280  1   1   .68  1.35  .79  1.78  .67  2.13  .59  2.55  .82  3.23  .34  3.47
</CsScore>
</CsoundSynthesizer>
