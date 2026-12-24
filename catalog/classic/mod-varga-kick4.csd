<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; mod-varga-kick4.csd: Kick No. 4 with a Whole Drum Loop
; Istvan Varga. From The Csound Catalog: Dr.B's Models: Synthesis and Generative. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          seed      0

          instr     1

ivol      =         2.0
ibpm      =         63

irel      =         0.05

istrtf1   =         5.3333
ifdec1    =         20
istrtf2   =         0.5
ifdec2    =         256

insmix    =         4.0

iLPf      =         2.0
iLPd      =         4.0

iAM1s     =         3.0
iAM1d     =         1024
iAM2s     =         0.25
iAM2d     =         4

ibtime    =         60/ibpm

p3        =         p3+irel+0.05

imkey     =         p4
imvel     =         p5

icps      =         (440.0*exp(log(2.0)*((imkey)-69.0)/12.0))
iamp      =         (0.0039+imvel*imvel/16192)*ivol*16384
kamp      linseg    1, p3-(irel+0.05), 1, irel, 0, 0.05, 0

k_        port      1, ibtime/ifdec1, istrtf1
k__       port      1, ibtime/ifdec2, istrtf2
kcps      =         icps*k_*k__

knumh     =         sr/(2*kcps)
a1        buzz      sr/(10*3.14159265), kcps, knumh, 256, 0
a2        buzz      sr/(10*3.14159265), kcps, knumh, 256, 0.5
a1        tone      a1-a2, 10
a0        =         a1

a_        unirand   2
a_        tone      a_-1, kcps
a0        =         a0+a_*insmix

k_        expseg    1, ibtime/iAM1d, 0.5
k__       expseg    1, ibtime/iAM2d, 0.5
k_        =         (1-k_)*(1-iAM1s)+iAM1s
k__       =         (1-k__)*(1-iAM2s)+iAM2s
a0        =         a0*k_*k__

a1        =         a0

k_        port      0, ibtime/iLPd, iLPf
a0        butterlp  a0, kcps*k_

a_        butterhp  a1, kcps*1
a_        butterlp  a_, kcps*8
k_        expseg    1, 0.005, 0.5
a0        =         a0+1.5*a_*k_

a0        butterlp  a0*iamp*kamp, sr*0.48
a0        limit     a0, -30000, 30000

          outall    a0/32768

          endin
</CsInstruments>
<CsScore>
f 256 0 262144 10 1

t 0 33

; t 0 145.00
; i 90 0.0000 200.000

i 1 0  0.4500 33 127
i 1 1  0.4500 33 127
i 1 2  0.4500 33 127
i 1 3  0.4500 33 127
i 1 4  0.4500 33 127
i 1 5  0.4500 33 127
i 1 6  0.4500 33 127
i 1 7  0.4500 33 127
i 1 8  0.4500 33 127
i 1 9  0.4500 33 127
i 1 10 0.4500 33 127
i 1 11 0.4500 33 127
i 1 12 0.4500 33 127
i 1 13 0.4500 33 127
i 1 14 0.4500 33 127
i 1 15 0.4500 33 127
i 1 16 0.4500 33 127
i 1 17 0.4500 33 127
i 1 18 0.4500 33 127
i 1 19 0.4500 33 127
i 1 20 0.4500 33 127
i 1 21 0.4500 33 127
i 1 22 0.4500 33 127
i 1 23 0.4500 33 127
i 1 24 0.4500 33 127
i 1 25 0.4500 33 127
i 1 26 0.4500 33 127
i 1 27 0.4500 33 127
i 1 28 0.4500 33 127
i 1 29 0.4500 33 127
i 1 30 0.4500 33 127
i 1 31 0.4500 33 127
i 1 32 0.4500 33 127
e
</CsScore>
</CsoundSynthesizer>
