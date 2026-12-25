<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; rcb-speech-partials.csd: Conversation of Single Partials
; Unknown author. From The Csound Catalog: Processing Studies. Classic style.

sr        =         44100
ksmps     =         10
nchnls    =         2
0dbfs     =         1

gavocolvl init      .5
garvb     init      0

          instr     11

idur      =         p3
itimpct   =         p4

ipan      =         p5

ktimpnt   line      0, idur, 1.17
kline     oscil     8, 8, 1
kline2    expon     .05, idur, 1

start:
ibin      =         10+i(kline)
igap      =         i(kline2)
          timout    0, igap, contin
          reinit    start
contin:

kfr, kap  pvread    ktimpnt, "hamlet.pvc", ibin
kfr2, kap2 pvread    ktimpnt, "hamlet.pvc", ibin-2
kfr3, kap3 pvread    ktimpnt, "hamlet.pvc", ibin+6
kfr4, kap4 pvread    ktimpnt, "hamlet.pvc", ibin-6

a1        oscil     kap*41.2, kfr, 1
a2        oscil     kap2*41.2, kfr2, 1
a1        oscil     kap3*41.2, kfr3, 1
a2        oscil     kap4*41.2, kfr4, 1

ap        =         a1+a2

kampenv   linseg    0, igap*.1, 1, igap*.8, 1, igap*.1, 0

          outs      (ap*kampenv)*gavocolvl*ipan, (ap*kampenv)*gavocolvl*(1-ipan)
garvb     =         garvb + ap*.01
          endin

          instr     12

idur      =         p3
itimpct   =         p4
ifmod1    =         p5
ifmod2    =         p6
ipan      =         p7

ktimpnt   expon     0.1, idur, itimpct
kfmod     line      ifmod1, idur, ifmod2
kfr, kap  pvread    ktimpnt, "hamlet.pvc", 40
kfr2, kap2 pvread    ktimpnt, "hamlet.pvc", 60
a1        oscil     kap*41.2, kfr*.5*kfmod, 1
a2        oscil     kap2*41.2, kfr*.5*kfmod, 1

ap        =         a1+a2

kampenv   linseg    0, idur*.1, 1, idur*.8, 1, idur*.1, 0

          outs      (ap*kampenv)*gavocolvl*ipan, (ap*kampenv)*gavocolvl*(1-ipan)
garvb     =         garvb + ap*.1
          endin

          instr     199

idur      =         p3
itime     =         p4

kenv      linseg    0, 2.5, 1, idur, .01
arev      reverb    garvb, itime, .2
          outs      (arev*kenv)*.4, (arev*kenv)*.3
garvb     =         0
          endin
</CsInstruments>
<CsScore>
f 1 0 1024 10 1

; instr1  start  dur  timpct fmod spcw  pan
; instr2  start  dur  timpct fmod1fmod2 spcw pan
; instr199start  dur  time

t 0 30

i 11 0 6 1 .5
i 11 6 4 1 .5

i 12 4 2 1 .2  .6  .8
i 12 8 2 1 1.6 1.2 .2

i 199 0 11 .6
</CsScore>
</CsoundSynthesizer>
