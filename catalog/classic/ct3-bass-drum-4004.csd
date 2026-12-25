<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; ct3-bass-drum-4004.csd: Bass Drum 4004
; Unknown author. From The Csound Catalog: Catalog 3.0: MIDI, Opcode Tricks and Collections. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; bd4004m.orc

          seed      0

          instr     1

          kgoto start01

ivol      =         0.6
ibpm      =         140.0
irel      =         0.1667
idel      =         0.02
imod0     =         0.0025
imod1     =         0.005

if01      =         5.3333
ifd1      =         14.0
ibw01     =         0.5
ihp1      =         0.0625

iapf1     =         1.0
iapf2     =         1.0
iapdx     =         8

ifr3      =         8
imx3      =         -5
ifr4      =         0.5
imx2      =         -0.4
ihp2      =         1.5
ibw02     =         2.0

ifr1      =         8
ifdx1     =         8
ifr2      =         8
ifdx2     =         8

ifxBP1    =         7040
ifxBP2    =         7040
ibw1      =         2
ifxLP1    =         3520
ifxLP2    =         55
ifxd      =         12
iattn1    =         0.01
idecn1    =         3
imxn      =         0.6

i001      =         1/65536
imkey     =         p4
imvel     =         p5
ivel      =         (0.0039+((imvel)*(imvel))/16192.0)
im0       unirand   2
im1       unirand   2
ivel      =         ivel*(1+(im1-1)*imod1)
idel      =         idel+((im0-1)*imod0)
ibtime    =         60/ibpm
i002      =         exp(log(i001)*(idel+irel+16/kr)/irel)
ivol      =         ivel*ivol

icps      =         (440.0*exp(log(2.0)*((imkey)-69.0)/12.0))
ifmax     =         sr*0.48
ihp2      =         ihp2*icps
ibw02x    =         ihp2/ibw02
ifxLP2    =         ifxLP2-ifxLP1
ifxBP2    =         ifxBP2-ifxBP1
iapf2     =         iapf2-iapf1

ixtime    =         (irel+idel+16/kr)

p3        =         p3+ixtime

start01:

kenvn1    expseg    1, ibtime/idecn1, 0.5
kenvn2    linseg    0, iattn1, 1, 1, 1
aenvn     interp    kenvn1*kenvn2
kenvn3    expseg    1, ibtime/ifxd, 0.5
kenvn3    =         (1-kenvn3)
kfxBPf    =         ifxBP1+(kenvn3*ifxBP2)
a1l       unirand   2
a1l       butterbp  imxn*32768*(a1l-1)*aenvn, kfxBPf, kfxBPf*ibw1
a1l       butterlp  a1l, ifxLP1+(ifxLP2*kenvn3)

kamp1     expseg    1, p3-ixtime, 1, ixtime, i002
kfrq1     expseg    1, ibtime/ifd1, 0.5
kfrq      =         icps*(1+kfrq1*(if01-1))
kapfr     expseg    1, ibtime/iapdx, 0.5
kapfr     =         kfrq*(iapf1+iapf2*(1-kapfr))
kfrx1     expseg    1, ibtime/ifdx1, 0.5
kfrx2     expseg    1, ibtime/ifdx2, 0.5
kfrx      =         kfrq*(kfrx1*ifr1+kfrx2*ifr2)
kfrx      =         (kfrx>ifmax ? ifmax : kfrx)

knumh     =         sr/(2*kfrq)
a1        buzz      sr/(10*3.14159265), kfrq, knumh, 256, 0.25
a2        buzz      sr/(10*3.14159265), kfrq, knumh, 256, 0.75
a1        tone      (a1-a2)*16384, 10
a2        =         a1

a1        butterhp  a1, kfrq*ihp1
a1        butterbp  a1, kfrq, kfrq*ibw01
a1x       tone      a1, kapfr
a1        =         2*a1x-a1
a3        butterhp  a2, kfrq*ifr3
a2        =         a2+a3*imx3
a2        butterhp  a2, kfrq*ifr4
a0x       =         a2*imx2+a1
atmp      butterbp  a0x*ibw02, ihp2, ibw02x
a0x       butterhp  a0x+atmp, ihp2
a0x       butterlp  a0x, kfrx

a0y       delay     (a0x+a1l)*ivol*kamp1, idel

          outall    a0y/32768

          endin
</CsInstruments>
<CsScore>
; bd4004m.sco

t 0.00 140.000

i 1 0     0.4375 33 120
i 1 0.99  0.4375 33 112
i 1 1.99  0.4375 33 124
i 1 2.995 0.4375 33 112

i 1 4      0.4375 33 116
i 1 4.99   0.4375 33 112
i 1 5.99   0.4375 33 116
i 1 6.995  0.4000 33 112
i 1 8      0.4375 33 120
i 1 8.99   0.4375 33 112
i 1 9.99   0.4375 33 124
i 1 10.995 0.4375 33 112

i 1 12     0.4375 33 116
i 1 12.99  0.4375 33 112
i 1 13.99  0.4375 33 116
i 1 14.995 0.4000 33 112

i 1 15.5 0.4 33 116

f 256 0 262144 10 1

e
</CsScore>
</CsoundSynthesizer>
