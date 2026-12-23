<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; accci-50_11_1.csd: Bands of Noise
; John-Philipp Gather. From The Csound Catalog: Amsterdam Catalog (ACCCI). Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; ACCCI:     50_11_1.ORC
; timbre:    bands of noise
; synthesis: subtractive synthesis(50)
; continuous control cf and bw(11)
; glissandoing noise bands(1)
; source:    Dodge (1985)
; coded:     jpg 11/93

          instr     1                     ; *****************************************************************
idur      =         p3
iamp      =         p4
imincfq   =         cpspch(p5)
imaxcfq   =         cpspch(p6)
iratio    =         imaxcfq/imincfq
iminbw    =         p7
irangebw  =         p8

kcfq      expon     1, idur, iratio       ; control center frequency
kcfq      =         kcfq*imincfq

kbw       oscili    irangebw, 1/idur, 31  ; control bw
kbw       =         (kbw+iminbw)*kcfq

anoise    rand      iamp                  ; white noise
a1        reson     anoise, kcfq, kbw, 2  ; filter
a1        linen     a1, .1, idur, .1
          outs      a1, a1

          endin
</CsInstruments>
<CsScore>
; ACCCI: 50_11_1.SCO
; coded: jpg 11/93

; GEN functions
; envelopes
f 31 0 512 7 0 512 1

; score

; center freq.... bandwidth......
;   start idur iamp iminpch imaxpch iminbw irangebw
i 1 0     4    .244 7.00    8.06    .05    .45
i 1 4     4    .244 7.07    10.00   .05    .45
i 1 8     6    .305 12.00   5.00    .05    .3

e
</CsScore>
</CsoundSynthesizer>
