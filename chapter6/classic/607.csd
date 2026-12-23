<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; 607.csd: An Acoustically Viable FM Instrument
; Stephen David Beck. From The Csound Book, chapter 6. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          instr     607                      ; FM WITH PITCH & AMPLITUDE MAPPED TO ENVELOPE & SPECTRA
iampi     =         p4                       ; AMPLITUDE INDEX (0-96)
iocti     =         octpch(p5)*10            ; OCTAVE INDEX (0-120)
iampa     table     iampi, 90                ; f90 = FN FOR AMP ATTACK
iampd     table     iampi, 91                ; f91 = FN FOR AMP DECAY
iocta     table     iocti, 92                ; f92 = FN FOR OCTAVE ATTACK
ioctd     table     iocti, 93                ; f93 = FN FOR OCTAVE DECAY
iattack   =         iampa*iocta*p7           ; p7 = ATTACK LENGTH
idecay    =         iampd*ioctd*p8           ; p8 = DECAY LENGTH
; SET TOTAL DURATION TO LENGTH OF NOTE + DECAY VALUE
; IF ATTACK IS LONGER THAN p3, THEN SET TOTAL DURATION TO ATTACK + DECAY
idur      =         (iattack>p3 ? iattack+idecay : p3+idecay)
p3        =         idur
imodf     table     p4, 94                   ; f94 IS FN FOR MOD SCALAR
imodind   =         imodf*p9                 ; p9 IS MODULATION INDEX
kenv      linen     ampdbfs(p4-96), iattack, idur, idecay
kmodenv   linen     imodind, iattack, idur, idecay
asig      foscil    kenv, cpspch(p5), 1, 1, kmodenv, p6
          outall    asig
          endin
</CsInstruments>
<CsScore>
f1   0  128   10 1                                       ; sine
f90  0  128   -5 2 60 2 15 1.25 5 .75 5 .6 5 .45 38 .45  ; attack: louder is shorter
f91  0  128   -5 .5 60 .5 15 .7 5 1 5 1.2 5 1.75 38 1.75 ; decay: louder is longer
f92  0  128   -7 2 60 2 15 1.5 5 1 10 1 38 .25           ; attack: higher is shorter
f93  0  128   -7 1.5 50 1.5 25 1 15 1 38 .5              ; decay: higher is shorter
f94  0  128   -5 .5 60 .5 15 .7 5 1 5 1.5 5 2.25 38 3    ; index: louder is brighter

; across pitch, loud
; ins  strt  dur  dB  pch    fun  att  dec  index
i 607  0     .5   85  6.00   1    .2   .2   1
i 607  +     .    .   6.03
i 607  +     .    .   6.06
i 607  +     .    .   6.09
i 607  +     .    .   7.00
i 607  +     .    .   7.03
i 607  +     .    .   7.06
i 607  +     .    .   7.09
i 607  +     .    .   8.00
i 607  +     .    .   8.03
i 607  +     .    .   8.06
i 607  +     .    .   8.09
i 607  +     .    .   9.00
i 607  +     .    .   9.03
i 607  +     .    .   9.06
i 607  +     .    .   9.09
i 607  +     .    .   10.00
s
; across pitch, moderate
; ins  strt  dur  dB  pch    fun  att  dec  index
i 607  0     .5   75  6.00   1    .2   .2   1
i 607  +     .    .   6.03
i 607  +     .    .   6.06
i 607  +     .    .   6.09
i 607  +     .    .   7.00
i 607  +     .    .   7.03
i 607  +     .    .   7.06
i 607  +     .    .   7.09
i 607  +     .    .   8.00
i 607  +     .    .   8.03
i 607  +     .    .   8.06
i 607  +     .    .   8.09
i 607  +     .    .   9.00
i 607  +     .    .   9.03
i 607  +     .    .   9.06
i 607  +     .    .   9.09
i 607  +     .    .   10.00
s
; across pitch, soft
; ins  strt  dur  dB  pch    fun  att  dec  index
i 607  0     .5   60  6.00   1    .2   .2   1
i 607  +     .    .   6.03
i 607  +     .    .   6.06
i 607  +     .    .   6.09
i 607  +     .    .   7.00
i 607  +     .    .   7.03
i 607  +     .    .   7.06
i 607  +     .    .   7.09
i 607  +     .    .   8.00
i 607  +     .    .   8.03
i 607  +     .    .   8.06
i 607  +     .    .   8.09
i 607  +     .    .   9.00
i 607  +     .    .   9.03
i 607  +     .    .   9.06
i 607  +     .    .   9.09
i 607  +     .    .   10.00
s
; across amplitude, low pitch
; ins  strt  dur  dB  pch    fun  att  dec  index
i 607  0     .5   40  6.00   1    .2   .2   1
i 607  +     .    <
i 607  +     .    <
i 607  +     .    <
i 607  +     .    <
i 607  +     .    <
i 607  +     .    <
i 607  +     .    <
i 607  +     .    <
i 607  +     .    <
i 607  +     .    <
i 607  +     .    <
i 607  +     .    <
i 607  +     .    <
i 607  +     .    85
s
; across amplitude, middle pitch
; ins  strt  dur  dB  pch    fun  att  dec  index
i 607  0     .5   40  8.00   1    .2   .2   1
i 607  +     .    <
i 607  +     .    <
i 607  +     .    <
i 607  +     .    <
i 607  +     .    <
i 607  +     .    <
i 607  +     .    <
i 607  +     .    <
i 607  +     .    <
i 607  +     .    <
i 607  +     .    <
i 607  +     .    <
i 607  +     .    <
i 607  +     .    85
s
; across amplitude, high pitch
; ins  strt  dur  dB  pch    fun  att  dec  index
i 607  0     .5   40  10.00  1    .2   .2   1
i 607  +     .    <
i 607  +     .    <
i 607  +     .    <
i 607  +     .    <
i 607  +     .    <
i 607  +     .    <
i 607  +     .    <
i 607  +     .    <
i 607  +     .    <
i 607  +     .    <
i 607  +     .    <
i 607  +     .    <
i 607  +     .    <
i 607  +     .    85
</CsScore>
</CsoundSynthesizer>
