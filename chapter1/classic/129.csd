<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; 129.csd - A Cascade of Lowpass Filters
; from Introduction to Sound Design in Csound by Dr. Richard Boulanger
; The Csound Book, Chapter 1 - CLASSIC STYLE

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          instr     129                  ; ONE-POLE LOWPASS
idur      =         p3
iamp      =         p4
inoise      =         p5
iatk      =         p6
irel      =         p7
icut1     =         p8
icut2     =         p9
kenv      linen     iamp, iatk, idur, irel
kcut      expon     icut1, idur, icut2
anoise    rand      inoise
afilt     tone      anoise, kcut
          outall    afilt*kenv
          dispfft   afilt, idur, 4096
          endin

          instr     130                  ; TWO-POLE LOWPASS
idur      =         p3
iamp      =         p4
inoise      =         p5
iatk      =         p6
irel      =         p7
icut1     =         p8
icut2     =         p9
kenv      linen     iamp, iatk, idur, irel
kcut      expon     icut1, idur, icut2
anoise    rand      inoise
afilt2    tone      anoise, kcut
afilt1    tone      afilt2, kcut
          outall    afilt1*kenv
          dispfft   afilt1, idur, 4096
          endin

          instr     131                  ; THREE-POLE LOWPASS
idur      =         p3
iamp      =         p4
inoise      =         p5
iatk      =         p6
irel      =         p7
icut1     =         p8
icut2     =         p9
kenv      linen     iamp, iatk, idur, irel
kcut      expon     icut1, idur, icut2
anoise    rand      inoise
afilt3    tone      anoise, kcut
afilt2    tone      afilt3, kcut
afilt1    tone      afilt2, kcut
          outall    afilt1*kenv
          dispfft   afilt1, idur, 4096
          endin

          instr     132                  ; FOUR-POLE LOWPASS
idur      =         p3
iamp      =         p4
inoise      =         p5
iatk      =         p6
irel      =         p7
icut1     =         p8
icut2     =         p9
kenv      linen     iamp, iatk, idur, irel
kcut      expon     icut1, idur, icut2
anoise    rand      inoise
afilt4    tone      anoise, kcut
afilt3    tone      afilt4, kcut
afilt2    tone      afilt3, kcut
afilt1    tone      afilt2, kcut
          outall    afilt1*kenv
          dispfft   afilt1, idur, 4096
          endin

</CsInstruments>
<CsScore>
; ins  strt  dur  amp  noise  atk  rel  cut1  cut2
i 129  0     1.5  3    0.6    .1   .1   500   500
i 130  2     1.5  3    0.6    .1   .1   500   500
i 131  4     1.5  3    0.6    .1   .1   500   500
i 132  6     1.5  3    0.6    .1   .1   500   500
i 129  8     1.2  1    0.6    .01  .01  5000  40
i 130  9     1.2  1    0.6    .01  .01  5000  40
i 131  10    1.2  1    0.6    .01  .01  5000  40
i 132  11    1.2  1    0.6    .01  .01  5000  40

</CsScore>
</CsoundSynthesizer>
