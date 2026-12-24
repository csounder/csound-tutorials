<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; bks-reed-pipe.csd: A Reed and a Pipe
; Victor Lazzarini and others. From The Csound Catalog: Books: Zucco and Lazzarini. Classic style.

sr        =         44100
ksmps     =         10
nchnls    =         2
0dbfs     =         1

isiz      =         16384
ifn       ftgen     1, 0, isiz, -7, 0.8, 0.55*isiz, -1, 0.45*isiz, -1

          opcode    LPdel, i, ii
ifo, ifc  xin
ipi       =         3.1415927
itheta    =         2*ipi*ifc/sr
iomega    =         2*ipi*ifo/sr
ib        =         sqrt((2 - cos(itheta))^2 -1) - 2 + cos(itheta)
iden      =         (1 + 2*ib*cos(iomega) + ib*ib)
ire       =         (1. + ib + cos(iomega)*(ib+ib*ib))/iden
img       =         sin(iomega)*(ib + ib*ib)/iden
          xout      -taninv2(img, ire)/iomega
          endop

          opcode    Reed, a, akki
ain, kpr, kem, ifn xin
apr       linsegr   0, .005, 1, p3, 1, .01, 0
asig      =         ain-apr*kpr-kem
awsh      tablei    .25*asig, ifn, 1, .5
asig      *=        awsh
          xout      asig
          endop

          opcode    Ap, a, ai
          setksmps  1
asig, ic  xin
aap       init      0
aap       =         ic*(asig - aap) + delay1(asig)
          xout      aap
          endop

          opcode    Pipe, a, kiiii
kamp, ifun, ipr, ioff, ifc xin
awg2      init      0
aap       init      0
ifun      *=        2
ifc       =         ifun*ifc
ilpd      =         LPdel(ifun, ifc)
ides      =         sr/ifun
idtt      =         int(ides - ilpd)
ifrc      =         ides - (idtt + ilpd)
ic        =         (1-ifrc)/(1+ifrc)
awg1      delayr    idtt/sr
afdb      =         Ap(tone(awg1, ifc), ic)
          delayw    Reed(-afdb, ipr, ioff, 1)
          xout      dcblock2(awg1*kamp)
          endop

          instr     1
asig      Pipe      p4, p5, p6, p7, p8
          outall    asig/9102
          endin
</CsInstruments>
<CsScore>
i 1 0 1 10000 440 0.7 0.7 6
i 1 + 1 10000 880 0.9 0.7 5
i 1 + 1 10000 660 0.7 0.7 4.5
i 1 + 1 10000 550 0.8 0.6 3
i 1 + 1 10000 440 0.7 0.6 3.5
</CsScore>
</CsoundSynthesizer>
