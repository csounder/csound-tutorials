<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; mv3-udo-risset-bell.csd: Risset's Bell as an Opcode
; Giorgio Zucco. From The Csound Catalog: Catalog 3.0: Models. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; RissBell-Udo by Giorgio Zucco

          opcode    RissBell, a, ik

gisine    ftgen     0, 0, 32768, -9, -2, 1, 1, 1, 1, 1, 1

iamp, kfqc xin

idur      =         iamp
ifunc     =         gisine
ilevel    =         iamp/11
kae1      expon     ilevel, idur, ifunc
kae2      expon     (ilevel*.67), (idur*.9), ifunc
kae3      expon     ilevel, (idur*.65), ifunc
kae4      expon     (ilevel*1.8), (idur*.55), ifunc
kae5      expon     (ilevel*2.67), (idur*.325), ifunc
kae6      expon     (ilevel*1.67), (idur*.35), ifunc
kae7      expon     (ilevel*1.46), (idur*.25), ifunc
kae8      expon     (ilevel*1.33), (idur*.2), ifunc
kae9      expon     (ilevel*1.33), (idur*.15), ifunc
kae10     expon     ilevel, (idur*.1), ifunc
kae11     expon     (ilevel*1.33), (idur*.075), ifunc

a1        poscil    kae1, (kfqc*.56), gisine
a2        poscil    kae2, (kfqc*.56+1), gisine
a3        poscil    kae3, (kfqc*.92), gisine
a4        poscil    kae4, (kfqc*.92+1.7), gisine
a5        poscil    kae5, (kfqc*1.19), gisine
a6        poscil    kae6, (kfqc*1.7), gisine
a7        poscil    kae7, (kfqc*2), gisine
a8        poscil    kae8, (kfqc*2.74), gisine
a9        poscil    kae9, (kfqc*3), gisine
a10       poscil    kae10, (kfqc*3.76), gisine
a11       poscil    kae11, (kfqc*4.07), gisine

aout      =         (a1+a2+a3+a4+a5+a6+a7+a8+a9+a10+a11)*.5
kdeclick  linsegr   1, 0.01, 1, 0.33*1, 0

          xout      aout*kdeclick

          endop

          instr     1

ilevel    =         15000*p5/127

ifreq     =         cpsmidinn(p4)

a1        RissBell  ilevel, ifreq

          outs      a1/32768, a1/32768

          endin
</CsInstruments>
<CsScore>
; a phrase for the keyboard: p4 = MIDI key, p5 = velocity
i 1 0   0.66 48 100
i 1 0.6 0.66 55 80
i 1 1.2 0.66 60 90
i 1 1.8 0.66 63 85
i 1 2.4 0.66 67 95
i 1 3   0.66 72 110
i 1 3.6 0.66 70 90
i 1 4.2 1.32 67 80
i 1 5.4 3    48 85
i 1 5.4 3    60 85
i 1 5.4 3    63 85
i 1 5.4 3    67 85
e
</CsScore>
</CsoundSynthesizer>
