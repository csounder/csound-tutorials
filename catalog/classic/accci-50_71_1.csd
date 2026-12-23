<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; accci-50_71_1.csd: Two Formants from a Pulse
; John-Philipp Gather. From The Csound Catalog: Amsterdam Catalog (ACCCI). Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; ACCCI:     50_71_1.ORC
; synthesis: subtractive synthesis(50)
; two fixed formant regions(71)
; buzz pulse as source(1)
; coded:     jpg 11/93

          instr     1                    ; *****************************************************************
idur      =         p3
iamp      =         p4
ifqc      =         cpspch(p5)
inmh      =         sr/2/ifqc

asrc      buzz      iamp, ifqc, inmh, 1  ; buzz source

a1        reson     asrc, 1000, 100, 0   ; formant regions
a2        reson     a1, 3000, 500, 0

asig      balance   a2, asrc             ; in/out balance
asig      linen     asig, .1, idur, .1   ; envelope
          outall    asig*4
          endin
</CsInstruments>
<CsScore>
; ACCCI: 50_71_1.SCO
; coded: jpg 11/93

; GEN functions
; sinus
f 1 0 8193 10 1

; score

t 0 300

;        idur  iamp   ipch
i 1 0 2 .244 7.00
i 1 + 1 .    7.02
i 1 . . .    7.04
i 1 . . .    7.05
i 1 . . .    7.07
i 1 . . .    7.09
i 1 . . .    7.11
i 1 . 2 .    8.00

s
t 0 60

i 1 1 1 .122 7.00
i 1 . . .    7.04
i 1 . . .366 7.07
i 1 . . .122 8.00

e
</CsScore>
</CsoundSynthesizer>
