<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; fxm-cook-circle.csd: Circular Pan
; Steven Cook. From The Csound Catalog: Dr.B's Models: Effects and Space. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          instr     1                          ; Circular Pan

ilevl     =         p4                         ; Output level
irate     =         p5                         ; Pan rate
ilr       =         p6/2                       ; Left to Right depth
ifb       =         p7/2                       ; Front to Back depth
ipos      =         p8/360                     ; Start position in degrees: 0/360=Nearest
idir      =         p9/2                       ; Direction

ain       diskin2   "sa_Flavio_Arpeggio03.wav", 1, 0, 1

klfo1     oscili    ilr, irate, 1, ipos + idir ; L to R sine
klfo1     =         klfo1 + .5                 ; Scale
klfo2     oscili    ifb, irate, 1, ipos + .75  ; F to B cosine
klfo2     =         1 - (klfo2 + ifb)          ; Scale
ain       =         ain*klfo2                  ; F to B modulation
al        =         ain*sqrt(klfo1)            ; L pan
ar        =         ain*sqrt(1 - klfo1)        ; R pan
          outs      al*ilevl, ar*ilevl         ; Level and output

          endin
</CsInstruments>
<CsScore>
f 1 0 8193 10 1  ; Sine ; GEN10

;   Strt Leng Levl Rate L-R  F-B Start Direction
i 1 0.00 19   1.00 0.68 1.00 .60 0     0  ; Start (position) in degrees: 0/360=Nearest
e
</CsScore>
</CsoundSynthesizer>
