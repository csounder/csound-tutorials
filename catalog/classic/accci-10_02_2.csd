<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; accci-10_02_2.csd: Noise Bands by Ring Modulation
; John-Philipp Gather. From The Csound Catalog: Amsterdam Catalog (ACCCI). Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; ACCCI:        10_02_2.ORC
; timbre:       noise spectra, control bandwidth(ifqr), center freq(ifq1)
; synthesis:    Random Number Generation(10)
; RANDI(02)
; LINEN envelope on RANDI ring modulates an oscillator (2)
; source:       Dodge(1985), p.92
; coded:        jpg 8/92

          instr     1                        ; *****************************************************************
idur      =         p3
iamp      =         p4
ifq1      =         p5
if1       =         p6
ifqr      =         p7
irise     =         .2
idec      =         .3

kenv      linen     iamp, irise, idur, idec  ; envelope
kran      randi     kenv, ifqr               ; random numbers
a1        oscili    kran, ifq1, if1          ; applied to amplitude slot
          outall    a1

          endin
</CsInstruments>
<CsScore>
; ACCCI: 10_02_2.SCO
; coded: jpg 10/93

; GEN functions
f 1 0 512 10 1  ; sinus

; score

;     idur  iamp   ifq1  if1 ifqr ;control of pitched-ness in % can be added

i 1 0 1 .244 400 1 80
i 1 2 1 .    .   . 40
i 1 4 1 .    .   . 20

e
</CsScore>
</CsoundSynthesizer>
