<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; jou-spectral-scan-2.csd: Scans over a Bass
; Reginald Bain. From The Csound Catalog: The Csound Journal. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          instr     1

idur      =         p3
ifreq     =         p4
iamp      =         p5
ienv      =         p6

ideltaf   =         p7

i1        =         ideltaf
i2        =         2*ideltaf
i3        =         3*ideltaf
i4        =         5*ideltaf

iwf       =         p8
igldst    =         p9

aenv      oscili    iamp, 1/idur, ienv

kfreq     expon     ifreq, idur, igldst * ifreq

a1        oscili    aenv, kfreq, iwf

a2        oscili    aenv, kfreq+i1, iwf
a3        oscili    aenv, kfreq-i1, iwf

a4        oscili    aenv, kfreq+i2, iwf
a5        oscili    aenv, kfreq-i2, iwf

a6        oscili    aenv, kfreq+i3, iwf
a7        oscili    aenv, kfreq-i3, iwf

a8        oscili    aenv, kfreq+i4, iwf
a9        oscili    aenv, kfreq-i4, iwf

asig1     =         a1+a3+a5+a7+a9
asig2     =         a1+a2+a4+a6+a8

          outs      asig1, asig2

          endin
</CsInstruments>
<CsScore>
; Reginald bain, strange attractors & logarithmic spirals

; Spectral harmonies
; Bain 2011, 6:53-7:37

; Source spectra

;              1  2  3  4  5  6  7  8  9  10 11 12 13 14 15 16 17 18 19 20
f 11 0 1024 10 0 0 0 0 0 0 0 0 0 0 0 .8 0 0 0 .5 0 0 0 .3
f 12 0 1024 10 0 0 0 0 0 0 0 0 0 0 0 .8 0 0 .5 0 0 .3
f 13 0 1024 10 0 0 0 0 0 0 0 .8 .8 .8 .8 .8 .8 0 .8 .8
f 14 0 1024 10 0 0 0 0 0 0 0 0 0 0 .8 0 0 0 .5 0 0 0 .3
f 15 0 1024 10 0 0 0 0 0 0 0 0 0 0 .8 0 0 .5 0 0 .3
f 16 0 1024 10 0 0 0 0 0 0 0 0 0 .8 0 0 0 .5 0 0 0 .3
f 17 0 1024 10 0 0 0 0 0 0 0 0 0 .8 0 0 .5 0 0 .3
f 18 0 1024 10 0 0 0 0 0 0 0 0 .8 0 0 0 .5 0 0 0 .5
f 19 0 1024 10 0 0 0 0 0 0 0 0 .8 0 0 .5 0 0 .5

; Fibonacci envelope
f 6 0 1025 7 0 128 1 128 .8 256 .3 257 0

;   st idur ifreq iamp ienv ideltaf iwf igldst
i 1 2  5    32.36 .205 6    .02     11  1
i 1 2  5    64.72 .205 6    .01     11  1
i 1 6  5    32.36 .205 6    .03     12  1
i 1 6  5    64.72 .205 6    .02     12  1

i 1 10 5 32.36 .205 6 .03 14 1
i 1 10 5 64.72 .205 6 .02 14 1
i 1 14 5 32.36 .205 6 .05 15 1
i 1 14 5 64.72 .205 6 .03 15 1

i 1 18 8 32.36 .205 6 .03 16 1
i 1 18 8 64.72 .205 6 .02 16 1
i 1 20 5 32.36 .205 6 .05 17 1
i 1 20 5 64.72 .205 6 .03 17 1

i 1 23 8 32.36 .205 6 .05 18 1
i 1 23 8 64.72 .205 6 .03 18 1
i 1 27 5 32.36 .205 6 .08 19 1
i 1 27 5 64.72 .205 6 .05 19 1

; Natural scale

; gliss. up two octaves
i 1 31 8 32.36 .205 6 .09 13 4
; static
i 1 31 8 64.72 .205 6 .09 13 1
; gliss. down two octaves
i 1 31 8 129.44 .205 6 .09 13 .25

e
</CsScore>
</CsoundSynthesizer>
