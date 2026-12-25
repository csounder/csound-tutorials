<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; cps-lazzarini-mouvements.csd: Mouvements
; Victor Lazzarini. From The Csound Catalog: Compositions in Csound. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; sr= 44100
; ksmps=10

; function tables
gipan     =         ftgen(3, 0, 512, 7, 0.00001, 128, 0.00001, 256, 1, 128, 1)
giblk     =         ftgen(21, 0, 4096, 20, 5)        ; Blackman-Harris
gigau     =         ftgen(22, 0, 4096, 20, 6)        ; Gaussian
gibar     =         ftgen(23, 0, 4096, 20, 3)        ; Bartlett
gikai     =         ftgen(24, 0, 4096, 20, 7, 1, 5)  ; Kaiser
gienv     =         ftgen(4, 0, 4097, 5, .000001, 4096, 1)
giwav     =         ftgen(11, 0, 4096, 10, 1, 1, 0, 1, 0, 1)

; first section

          schedule(2,.5,62,-12,1000,1100,1.3,1.1,18,.6,1,.75,22,2,500)
          schedule(1,45,40,-16,1050,980,1.04,1.06,1,4,-1,.1,23,8)
          schedule(2,50,30,-13,800,500,1.03,1.5,.3,10,1,0,21,2,250)
          schedule(1,65,36,-13,100,110,1.6,1.01,2,4,-1,.5,22,1)
          schedule(2,75,25,-18,800,950,1.5,1.15,.9,2,-1,.7,23,9,50)
          schedule(1,87,20,-15,1200,1100,1.3,1.09,1,3,1, 25,21,2)
          schedule(3,95,20,-13,110,130,1.55,1.2,4,2,-1,.5,23,3,20,0,0)
          schedule(1,100,30,-18,5000,7000,1.004,1.09,2,1,-1,0,23,4)
          schedule(2,105,20,-15,4000,4500,1.1,1.17,1.3,.8,1,0,21,6,100)
          schedule(2,115,27,-24,2500,1000,1.1,1.3, 5,8,-1,.75,22,4,50)
          schedule(1,123,22,-18,2000,2050,1.008,1.02,.3,3,1,0,21,2)
          schedule(3,125,6,-20,800,850,1.1,1.3,6,6,-1,.5,22,3,500,0,0)

; examples
; schedule(1,0,40,-16,1050,980,1.04,1.06,1,4,-1,.1,23,8)
; schedule(2,0,62,-12,1000,1100,1.3,1.1,18,.6,1,.75,22,2,500)
; schedule(3,0,6,-13,800,850,1.1,1.3,6,6,-1,.5,22,3,500,0,0)
; schedule(3,0,20,-13,110,130,1.55,1.2,4,2,-1,.5,23,3,20,0,0)
; schedule(11,0,30,-24,50,55,.08,.09,3,6,1,0,24,2)
; schedule(21,0,48,-15,110,100,1.01,1.6,8,0.5,-1,0,22,3,50,100)
; schedule(4,0,40,-12,117,120,1.66,1.4,10,4,1,.75,21,4,5,0,5)
; schedule(4,0,43,-12,482,467,1.38,1.43,2.3,7,1,.25,21,4,5,0,3)
; schedule(4,0,38,-12,975,990,1.22,1.15,1.4,6,1,.75,22,4,5,1,0)
; schedule(31,0,45,-13,110,105,1.69,1.3,4,2,1,.75,21,.5,100,10,4,7)
; schedule(32,0,12,-13,120,117,1.4,1.6,1.1,2,1,.5,21,1,50,500,1,4,1.5)
; schedule(33,0,25,-13,123,80,1.3,1.61,1.6,3,-1,.5,giblk,1,150,15,3,6,1.2,.04,.08)
          schedule(100,0,1)
          instr     1999                             ; the end
          event_i   "e", 0, 180
          endin

          instr     100
a1        rand      0.0001
          outs      a1, a1
          endin

          opcode    Oscs, aa, akkiiio
aph, kfreq, kint, iwin, ifn, imx, icnt xin
amp       =         tablei:a(aph, iwin, 1, icnt/10, 1)
apa       =         tablei:a(aph, gipan, 1, icnt/10, 1)
aout      =         oscili(amp, kfreq*kint^icnt, ifn)
aout1     =         apa*aout
aout2     =         -(apa-1)*aout
icnt      +=        1
          if icnt < imx then
asig1, asig2 Oscs      aph, kfreq, kint, iwin, ifn, imx, icnt
          endif
          xout      aout1+asig1, aout2+asig2
          endop

          instr     1
kfreq     =         expon:k(p5, p3, p6)
kint      =         expon:k(p7, p3, p8)
kgdur     =         line:k(p9, p3, p10)
idir      =         p11
iphs      =         p12
iwin      =         p13
aph       =         phasor:a(idir/kgdur, iphs)
a1, a2    Oscs      aph, kfreq, kint, iwin, -1, 10
kline     =         linen:k(ampdb(p4)*0dbfs, p14, p3, p14)
          outs      a1*kline, a2*kline
          endin

          instr     11
kfreq     =         expon:k(p5, p3, p6)
kint      =         oscili:k(p7, randi:k(p8, 10))
kint      +=        1                                ;
kgdur     =         line:k(p9, p3, p10)
idir      =         p11
iphs      =         p12
iwin      =         p13
aph       =         phasor:a(idir/kgdur, iphs)
a1, a2    Oscs      aph, kfreq, kint, iwin, giwav, 10
kline     =         linen:k(ampdb(p4)*0dbfs, p14, p3, p14)
          outs      a1*kline, a2*kline
          endin

          opcode    Fils, aa, aakkkiio
asig, aph, kfreq, kint, kq, iwin, imx, icnt xin
amp       =         tablei:a(aph, iwin, 1, icnt/10, 1)
apa       =         tablei:a(aph, gipan, 1, icnt/10, 1)
kcf       =         kfreq*kint^icnt
aout      =         reson(asig*amp, kcf, kcf/kq, 2)
aout1     =         apa*aout
aout2     =         -(apa-1)*aout
icnt      +=        1
          if icnt < imx then
asig1, asig2 Fils      asig, aph, kfreq, kint, kq, iwin, imx, icnt
          endif
          xout      aout1+asig1, aout2+asig2
          endop

          instr     2
kfreq     =         expon:k(p5, p3, p6)
kint      =         expon:k(p7, p3, p8)
kgdur     =         line:k(p9, p3, p10)
idir      =         p11
iphs      =         p12
iwin      =         p13
iq        =         p15
asig      =         rand(1)
aph       =         phasor:a(idir/kgdur, iphs)
a1, a2    Fils      asig, aph, kfreq, kint, iq, iwin, 10
kline     =         linen:k(ampdb(p4)*0dbfs, p14, p3, p14)
          outs      a1*kline, a2*kline
          endin

          instr     21
kfreq     =         expon:k(p5, p3, p6)
kint      =         expon:k(p7, p3, p8)
kgdur     =         line:k(p9, p3, p10)
idir      =         p11
iseed     =         p12
iwin      =         p13
kq        =         line:k(p15, p3, p16)
asig      =         rand(1)
aph       =         randi:a(1, 1/kgdur, iseed)
a1, a2    Fils      asig, aph, kfreq, kint, kq, iwin, 10
kline     =         linen:k(ampdb(p4)*0dbfs, p14, p3, p14)
          outs      a1*kline, a2*kline
          endin

          opcode    Fofs, aa, akkkkkikiiio
aph, kfun, kfreq, koct, kint, kq, iris, kdur, idec, iwin, imx, icnt xin
amp       =         tablei:a(aph, iwin, 1, icnt/10, 1)
apa       =         tablei:a(aph, gipan, 1, icnt/10, 1)
kcf       =         kfreq*kint^icnt
aout      =         amp*fof(1, kfun, kcf, koct, kcf/kq, iris, kdur, idec, 1000, -1, gienv, p3)
aout1     =         apa*aout
aout2     =         -(apa-1)*aout
icnt      +=        1
          if icnt < imx then
asig1, asig2 Fofs      aph, kfun, kfreq, koct, kint, kq, iris, kdur, idec, iwin, imx, icnt
          endif
          xout      aout1+asig1, aout2+asig2
          endop

          instr     3
kfun      =         expon:k(p5, p3, p6)
kint      =         expon:k(p7, p3, p8)
kgdur     =         line:k(p9, p3, p10)
koct      =         line:k(p16, p3, p17)
idir      =         p11
iphs      =         p12
iwin      =         p13
iq        =         p15
idur      =         .04
iris      =         .007
idec      =         .003
aph       =         phasor:a(idir/kgdur, iphs)
kran      =         randi:k(kfun*0.005, 4)
kfreq     =         kfun+kran
a1, a2    Fofs      aph, kfun, kfreq, koct, kint, iq, iris, idur, idec, iwin, 10
kline     =         linen:k(ampdb(p4)*0dbfs*.6, p14, p3, p14)
          outs      a1*kline, a2*kline
          endin

          instr     31
kfun      =         expon:k(p5, p3, p6)
kint      =         expon:k(p7, p3, p8)
kgdur     =         line:k(p9, p3, p10)
koct      =         abs(randi:k(line:k(p17, p3, p18), 2.3, 2))
idir      =         p11
iphs      =         p12
iwin      =         p13
kq        =         line:k(p15, p3, p16)
idur      =         0.04
iris      =         .007
idec      =         .003
iolaps    =         1000
aph       =         phasor:a(idir/kgdur, iphs)
kran      =         randi:k(kfun*0.005, 4)
kfreq     =         kfun+kran
a1, a2    Fofs      aph, kfun, kfreq, koct, kint, kq, iris, idur, idec, iwin, 10
kline     =         linen:k(ampdb(p4)*0dbfs*.6, p14, p3, p14)
          outs      a1*kline, a2*kline
          endin

          instr     32
kfun      =         expon:k(p5, p3, p6)
kint      =         expon:k(p7, p3, p8)
kgdur     =         line:k(p9, p3, p10)
koct      =         abs(randi:k(p18-p17, p19, 2))+p17
idir      =         p11
iphs      =         p12
iwin      =         p13
kq        =         line:k(p15, p3, p16)
idur      =         0.04
iris      =         .007
idec      =         .003
iolaps    =         1000
aph       =         phasor:a(idir/kgdur, iphs)
kran      =         randi:k(kfun*0.005, 4)
kfreq     =         kfun+kran
a1, a2    Fofs      aph, kfun, kfreq, koct, kint, kq, iris, idur, idec, iwin, 10
kline     =         linen:k(ampdb(p4)*0dbfs*.6, p14, p3, p14)
          outs      a1*kline, a2*kline
          endin

          instr     33
kfun      =         expon:k(p5, p3, p6)
kint      =         expon:k(p7, p3, p8)
kgdur     =         line:k(p9, p3, p10)
koct      =         abs(randi:k(p18-p17, p19, 2))+p17
idir      =         p11
iphs      =         p12
iwin      =         p13
kq        =         line:k(p15, p3, p16)
kdur      =         line:k(p20, p3, p21)
iris      =         .01
idec      =         .01
iolaps    =         1000
aph       =         phasor:a(idir/kgdur, iphs)
kran      =         randi:k(kfun*0.005, 4)
kfreq     =         kfun+kran
a1, a2    Fofs      aph, kfun, kfreq, koct, kint, kq, iris, kdur, idec, iwin, 10
kline     =         linen:k(ampdb(p4)*0dbfs*.6, p14, p3, p14)
          outs      a1*kline, a2*kline
          endin

          opcode    FMs, aa, aakkiiio
aph, amod, kfreq, kint, iwin, ihr, imx, icnt xin
amp       =         tablei:a(aph, iwin, 1, icnt/10, 1)
apa       =         tablei:a(aph, gipan, 1, icnt/10, 1)
kcf       =         kfreq*kint^icnt
          if icnt < ihr then
khr       =         int((kcf/kfreq)+.5)
kfc       =         kfreq*khr
          endif
aout      =         oscili(amp, kfc+amod*icnt/10)
aout1     =         apa*aout
aout2     =         -(apa-1)*aout
icnt      +=        1
          if icnt < imx then
asig1, asig2 FMs       aph, amod, kfreq, kint, iwin, ihr, imx, icnt
          endif
          xout      aout1+asig1, aout2+asig2
          endop

          instr     4
kfreq     =         expon:k(p5, p3, p6)
kint      =         expon:k(p7, p3, p8)
kgdur     =         line:k(p9, p3, p10)
idir      =         p11
iphs      =         p12
iwin      =         p13
aph       =         phasor:a(idir/kgdur, iphs)
kndx      =         line:k(p15, p3, p16)
amod      =         oscili(kndx*kfreq, kfreq)
a1, a2    FMs       aph, amod, kfreq, kint, iwin, p17, 10
kline     =         linen:k(ampdb(p4)*0dbfs, p14, p3, p14)
          outs      a1*kline, a2*kline
          endin
</CsInstruments>
<CsScore>
i 1999 0 180  ; stops after 180 seconds
</CsScore>
</CsoundSynthesizer>
