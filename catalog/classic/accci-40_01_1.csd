<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; accci-40_01_1.csd: Waveshaper with Exchangeable Tables
; John-Philipp Gather. From The Csound Catalog: Amsterdam Catalog (ACCCI). Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; ACCCI:      40_01_1.ORC
; synthesis:  waveshaping(40)
; linear function table for transfer function(01)
; variable transfer function(1)
; coded:      jpg 11/93

          instr     1                  ; *****************************************************************
idur      =         p3
iamp      =         p4
ifqc      =         cpspch(p5)
itf       =         p6

aenv      linen     255, .1, idur, .5  ; envelope
a1        oscili    aenv, ifqc, 1      ; sinus
a1        tablei    a1  + 256, itf     ; transfer function
          outall    a1 * iamp          ; scale to amplitude

          endin
</CsInstruments>
<CsScore>
; ACCCI: 40_01_1.SCO
; coded: jpg 8/93

; GEN functions
; carrier
f 1 0 2048 10 1  ; sinus

; transfer function
f 31 0 512 -7 -1 512 1  ; f(x) = x
f 32 0 512 -7 -1 256 0 50 .2 1 0 205 1  ; linear discontinuous
f 33 0 512 -7 0 103 -.2 103 -1 100 1 206 0  ; linear with sharp points
f 80 0 513 3 -1 1 0 0 1  ; even: f(x) = x**2
f 81 0 512 3 -1 1 0 0 0 1  ; odd: f(x) = x**3

; score

;            idur   iamp   ipch  itf
i 1 0 2 .244 7.00 31
i 1 + . .    .    32
i 1 . . .    .    33
i 1 . . .    .    80
i 1 . . .    .    81

s

i 1 0 .5 .153 7.00 33
i 1 0 .  .    8.00 .
i 1 0 .  .    9.04 .
i 1 0 .  .    8.07 .
i 1 0 .  .    8.11 .

s

i 1 0 2 .153 7.00 33
i 1 0 . .    8.00 .
i 1 0 . .    9.04 .
i 1 0 . .    8.07 .
i 1 0 . .    8.11 .

e
</CsScore>
</CsoundSynthesizer>
