<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; 1302.csd: A Conventional Representation: Morse Code
; Stephen Barrass. From The Csound Book, CD-ROM chapter 13. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          instr     1
ion       =         (p4 > 0 ? .9*p3 : .1*p3) ; A DASH OR A DOT
iof       =         p3-ion
kamp      linseg    0, .01, .3, ion, .24, .01, 0, .1, 0
aout      buzz      kamp, 440, 5, 1
          outall    aout
          endin
</CsInstruments>
<CsScore>
f1   0  8192  10 1 ; sine wave

; 0 = -----
; ins  strt  dur  bit
i 1    0     .2   1
i 1    0.2   .2   1
i 1    0.4   .2   1
i 1    0.6   .2   1
i 1    0.8   .2   1

; 2 = ..---
; ins  strt  dur  bit
i 1    1.2   .2   0
i 1    1.4   .2   0
i 1    1.6   .2   1
i 1    1.8   .2   1
i 1    2     .2   1

; 4 = ....-
; ins  strt  dur  bit
i 1    2.4   .2   0
i 1    2.6   .2   0
i 1    2.8   .2   0
i 1    3     .2   0
i 1    3.2   .2   1

; 5 = .....
; ins  strt  dur  bit
i 1    3.6   .2   0
i 1    3.8   .2   0
i 1    4     .2   0
i 1    4.2   .2   0
i 1    4.4   .2   0

; 3 = ...--
; ins  strt  dur  bit
i 1    4.8   .2   0
i 1    5     .2   0
i 1    5.2   .2   0
i 1    5.4   .2   1
i 1    5.6   .2   1

; 7 = --...
; ins  strt  dur  bit
i 1    6     .2   1
i 1    6.2   .2   1
i 1    6.4   .2   0
i 1    6.6   .2   0
i 1    6.8   .2   0

; 8 = ---..
; ins  strt  dur  bit
i 1    7.2   .2   1
i 1    7.4   .2   1
i 1    7.6   .2   1
i 1    7.8   .2   0
i 1    8     .2   0
</CsScore>
</CsoundSynthesizer>
