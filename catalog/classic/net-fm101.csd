<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; net-fm101.csd: FM 101: One Pair
; Unknown author. From The Csound Catalog: Internet Collections. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; SIMPLE FM INSTRUMENT WITH ENVELOPE GENERATORS.

          instr     1

idur      =         p3
icaramp   =         p4
icarfreq  =         p5
icarwave  =         p6
imodamp   =         p7
imodfreq  =         p8
imodwave  =         p9
icarrise  =         p10
icardec   =         p11
imodrise  =         p12
imoddec   =         p13

; OUTPUT  UNITGEN    AMPLITUDE   FREQUENCY WAVESHAPE

kmodamp   linen     imodamp, imodrise, idur, imoddec
amod      oscil     kmodamp, imodfreq, imodwave

kcaramp   linen     icaramp, icarrise, idur, icardec
acar      oscil     kcaramp, icarfreq + amod, icarwave

; UNITGEN INPUT
          outall    acar
          endin
</CsInstruments>
<CsScore>
; Simple FM Pair with Independnet Envelope Generators
; idur = p3
; icaramp = p4
; icarfreq = p5
; icarwave = p6
; index = p7
; imodfreq = p8
; imodindex = imodfreq * index
; imodwave = p9
; icarrise = p10
; icardec = p11
; imodrise = p12
; imoddec = p13

;  func#   start    size           gen routine    arguments

; f1 = sine wave
f 1 0 4096 10 1

f 2 1 4096 10 1 0 .3 0 .5 0 .7 0

f 3 1 4096 10 .1 .3 .4 .5 .6 .1 .8 .1

f 0 2

i 1 0 .5 .458 220 1 2000 220 1 .1 .0 0 .5

s

f 0 2

i 1 0 .5 .458 300 1 2000 300 1 .1 .0 0 .5

s
f 0 2

i 1 2 .5 .458 280 1 2000 280 1 .1 .5 2 .5

s
f 0 2

i 1 03 3 .458 240 1 2000 240 1 .1 .5 2 .5

s

e
</CsScore>
</CsoundSynthesizer>
