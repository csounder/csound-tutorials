<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; cook-buzz.csd: Gbuzz Bass
; Steven Cook. From The Csound Catalog: Cook Collection. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          instr     1                       ; Gbuzz instrument.

ilevl     =         p4*.95                  ; Output level
ipitch    =         cpspch(p5)              ; Pitch
ihigh     =         int((.5*sr)/ipitch*p6)  ; Highest harmonic < nyquist
ilow      =         p7                      ; Lowest harmonic
iharm1    =         p8                      ; Start harmonic curve
iharm2    =         p9                      ; End harmonic curve

k1        line      iharm1, p3, iharm2
a1        gbuzz     1, ipitch, ihigh, ilow, k1, 1, -1
          outall    a1*ilevl

          endin
</CsInstruments>
<CsScore>
f 1 0 16384 9 1 1 90  ; Cosine

t 0 480  ; 4*Tempo

; Harmonics
;   Strt Leng Levl Pitch Num. Low. Harm1 Harm2
i 1 0.00 1.00 1.00 07.00 1    1    1.00  0.10
i 1 +    .    .    06.07 .    .    ~     ~
i 1 +    .    .    06.09 .    .    ~     ~
i 1 +    .    .    07.09 .    .    ~     ~
i 1 +    .    .    07.00 .    .    ~     ~
i 1 +    .    .    07.03 .    .    ~     ~
i 1 +    2.00 .    07.05 .    .    0.10  1.00
e
</CsScore>
</CsoundSynthesizer>
