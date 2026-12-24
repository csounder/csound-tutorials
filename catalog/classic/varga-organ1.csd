<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; varga-organ1.csd: Click Organ
; Istvan Varga. From The Csound Catalog: Varga Collection. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          instr     1
          setksmps  1

iatt      =         0.002   ; attack time
imaxamp   =         1.333   ; max. amplitude at attack end
idec      =         0.005   ; decay time
irel      =         0.05    ; release time

imaxfrq   =         2.0     ; max freq. / base frequency
ifrqdec   =         0.0025  ; freq. decay time

p3        =         p3+irel
imaxamp   =         sqrt(imaxamp)

icps      =         440.0*exp(log(2.0)*(p4-69.0)/12.0)
kcps      port      1, ifrqdec, imaxfrq
kcps2     port      1, 0.0002, 16
kcps      =         kcps*icps*kcps2

iamp      =         0.0039+p5*p5/16192
kamp      linseg    0, iatt, imaxamp, idec, 1, p3-(iatt+idec+irel), 1, irel, 0, 1, 0
kamp      =         iamp*kamp*kamp

a1        oscil3    kamp*.458, kcps, 1, 0

kffrq     port      0, (60/134)*0.5, icps*8.0
kffrq2    port      0, 0.0005, 10000
a1        pareq     a1, 5000, 16.0, 0.7071, 2
a1        butterlp  a1, kffrq + kffrq2

          outall    a1

          endin
</CsInstruments>
<CsScore>
f 1 0 16384 10 1.5 0.5 0.25 1.0 0.125 1.0

t 0.00 134.00

i 1 0.510 0.220 49 127
i 1 1.510 0.300 49 125
i 1 2.500 0.220 49 123
i 1 3.490 0.300 49 121

i 1 4.510 0.220 40 127
i 1 5.510 0.300 40 125
i 1 6.500 0.220 40 123
i 1 7.490 0.300 40 121

i 1 8.510  0.220 45 127
i 1 9.510  0.300 45 125
i 1 10.500 0.220 45 123
i 1 11.490 0.300 45 121

i 1 12.510 0.220 47 127
i 1 13.510 0.300 47 125
i 1 14.500 0.220 47 123
i 1 15.490 0.300 47 121

e
</CsScore>
</CsoundSynthesizer>
