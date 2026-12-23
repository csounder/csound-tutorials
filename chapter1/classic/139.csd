<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; 139.csd - Filtered Noise with Random Panning
; from Introduction to Sound Design in Csound by Dr. Richard Boulanger
; The Csound Book, Chapter 1 - CLASSIC STYLE

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

garvb     init      0

          instr     139                  ; FILTERED NOISE WITH RANDOM PAN AND REVERB SEND
idur      =         p3
iamp      =         p4
inoise      =         p5
iatk      =         p6
irel      =         p7
icut1     =         p8
icut2     =         p9
irvbsnd   linrand   .25
ipan      betarand  1, 1, 1
kenv      linen     iamp, iatk, idur, irel
kcut      expon     icut1, idur, icut2
anoise    rand      inoise
afilt4    tone      anoise, kcut
afilt3    tone      afilt4, kcut
afilt2    tone      afilt3, kcut
afilt1    tone      afilt2, kcut
asig      =         afilt1*kenv
          out       asig*ipan, asig*(1-ipan)
garvb     =         garvb+(asig*irvbsnd)
          endin

          instr     199                  ; GLOBAL REVERB
irvbtim   =         p4
ihiatn    =         p5
arvb      nreverb   garvb, irvbtim, ihiatn
          outall    arvb
garvb     =         0
          endin

</CsInstruments>
<CsScore>
; ins  strt  dur  rvbtim  hfroll
i 199  0     18   2.1     .8

; ins  strt  dur  amp  noise  atk  rel  cut1   cut2
i 139  0     .15  1    0.6    .01  .01  10000  50
i 139  +     .    <    .      .    .    <
i 139  .     .    .    .      .    .    .
i 139  .     .    .    .      .    .    .
i 139  .     .    .    .      .    .    .
i 139  .     .    .    .      .    .    .
i 139  .     .    .    .      .    .    .
i 139  .     .    .    .      .    .    .
i 139  .     .    .    .      .    .    .
i 139  .     .    .    .      .    .    .
i 139  .     .    .    .      .    .    .
i 139  .     .    .    .      .    .    .
i 139  .     .    .    .      .    .    .
i 139  .     .    .    .      .    .    .
i 139  .     .    .5   .      .    .    100
i 139  .     .    <    .      .    .    <
i 139  .     .    .    .      .    .    .
i 139  .     .    .    .      .    .    .
i 139  .     .    .    .      .    .    .
i 139  .     .    .    .      .    .    .
i 139  .     .    .    .      .    .    .
i 139  .     .    .    .      .    .    .
i 139  .     .    .    .      .    .    .
i 139  .     .    .    .      .    .    .
i 139  .     .    .    .      .    .    .
i 139  .     .    .    .      .    .    .
i 139  .     .    .    .      .    .    .
i 139  .     .    .    .      .    .    .
i 139  .     .    .    .      .    .    .
i 139  .     .    .    .      .    .    .
i 139  .     .    .    .      .    .    .
i 139  .     .    .    .      .    .    .
i 139  .     .    .    .      .    .    .
i 139  .     .    .    .      .    .    .
i 139  .     3    1    .      .    .    10000

</CsScore>
</CsoundSynthesizer>
