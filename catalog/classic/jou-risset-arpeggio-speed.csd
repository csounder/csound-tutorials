<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; jou-risset-arpeggio-speed.csd: Risset's Arpeggio at Different Speeds
; Reginald Bain. From The Csound Catalog: The Csound Journal. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          instr     10

idur      =         p3
ifreq     =         p4
iamp      =         p5
ideltaf   =         p6
irise     =         p7
idecay    =         p8
iwf       =         p9

i1        =         ideltaf
i2        =         2*ideltaf
i3        =         3*ideltaf
i4        =         4*ideltaf

aenv      linen     iamp, irise, idur, idecay

a1        oscili    aenv, ifreq, iwf

a2        oscili    aenv, ifreq+i1, iwf
a3        oscili    aenv, ifreq-i1, iwf

a4        oscili    aenv, ifreq+i2, iwf
a5        oscili    aenv, ifreq-i2, iwf

a6        oscili    aenv, ifreq+i3, iwf
a7        oscili    aenv, ifreq-i3, iwf

a8        oscili    aenv, ifreq+i4, iwf
a9        oscili    aenv, ifreq-i4, iwf

          outall    (a1+a2+a3+a4+a5+a6+a7+a8+a9)/9

          endin
</CsInstruments>
<CsScore>
; HARMONIC PARTIAL NUMBERS
;              1  2  3  4  5  6  7  8  9  10
f 98 0 4096 10 0 0 0 0 0 0 0 1 1 1  ; B5-A5-G5
f 99 0 4096 10 0 0 0 1 1 1  ; D5-B4-G4

; Risset's arpeggio, rate control using ideltaf

; B5-A5-G5

;    st idur ifreq iamp ideltaf irise idecay iwf
i 10 0  9    96    .856 .01     .02   .5     98
i 10 10 .    .     .    .02     .     .      .
i 10 20 .    .     .    .03     .     .      .
i 10 30 .    .     .    .05     .     .      .
s

; D5-B4-G4

;    st idur ifreq iamp ideltaf irise idecay iwf
i 10 0  1    96    .856 .01     .02   .5     99
s

e
</CsScore>
</CsoundSynthesizer>
