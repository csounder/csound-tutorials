<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; mit-res.csd: Restless Resonance
; Van Duyne. From The Csound Catalog: MIT, students of Barry Vercoe. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          instr     1

iamp      =         p6
idur      =         p3
icps      =         cpspch(p5)
inyq      =         sr/2
iport     =         .1
iseed     =         p2*1234+p2*432

kamp      expon     iamp, 60, .004
kamp      linen     kamp, .1, idur, .1
kvib      oscil     icps/60, 1/(2*idur), 1
krnd      randi     1, 1
krnd      =         1.8+krnd
k3        randh     400, krnd, iseed
kcf       port      600+k3, iport
k4        randh     50, krnd, iseed
kbw       port      100+k4, iport
; a1            buzz      kamp,icps+kvib,int(inyq/icps),1
kndx      line      25, idur, 0
a1        foscil    kamp, icps, 1, 1.414, kndx, 1
asig      reson     a1, kcf, kbw
asig      balance   asig, a1
          outall    asig/32768
          endin
</CsInstruments>
<CsScore>
f 1 0 8192 10 1

i 1 0 5 0 8.00 10000
e
</CsScore>
</CsoundSynthesizer>
