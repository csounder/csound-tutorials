<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; 136.csd - Vdelay Flanger
; from Introduction to Sound Design in Csound by Dr. Richard Boulanger
; The Csound Book, Chapter 1 - CLASSIC STYLE

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          instr     136                  ; VDELAY FLANGER
idur      =         p3
iamp      =         p4
inoise      =         p5
iatk      =         p6
irel      =         p7
irat1     =         p8
irat2     =         p9
imsdel    =         p10
kenv      expseg    .001, iatk, iamp, idur/8, iamp*.3, idur-(iatk+irel+idur/8), iamp*.7, irel,.01
krate     line      irat1, idur, irat2
alfo      oscil     imsdel, krate/idur, 19
anoise    rand      inoise
adel4     vdelay    anoise, alfo, imsdel
adel3     vdelay    adel4, alfo, imsdel
adel2     vdelay    adel3, alfo, imsdel
adel1     vdelay    adel2, alfo, imsdel
adel0     vdelay    adel1, alfo, imsdel
amix      =         adel0+adel1+adel2+adel3+adel4
          outall    kenv*amix
;         dispfft   amix, idur, 1024
          endin

</CsInstruments>
<CsScore>
f19  0  1024  -8 .1 512 .9 512 .1                                              ; spline curve for the flanger

; ins  strt  dur  amp  noise  atk  rel  rat1  rat2  msdel
i 136  0     6    .5   0.3    .1   1    .3    10    6
i 136  6.5   6    .5   0.3    .1   2    .01   1     5

</CsScore>
</CsoundSynthesizer>
