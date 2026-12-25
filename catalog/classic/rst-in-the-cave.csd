<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; rst-in-the-cave.csd: In the Cave
; Yong-Jin Jeong. From The Csound Catalog: Csoundy Days: Pieces, Effects and Experiments. Classic style.

sr        =         44100
ksmps     =         10
nchnls    =         2
0dbfs     =         1

; Yong-Jin Jeong "in the Cave"  May.2000

garvb     init      0

          instr     1

aout      init      0
kdeclick  linen     1, .01, p3, .01

iamp      =         p5
ifdbk     =         1
ipor      =         cpspch(p4)
ipor2     =         cpspch(p5)
imod1     =         7*ipor
iwhite    =         50
indx1     =         7
imod2     =         1.77*ipor
indx2     =         7
ipanfrq   =         p6
irvbsnd   =         p7
; kndx1     linseg    0,p3/3,indx1,p3/2,indx1
; kndx1      expseg  p4, p3/2, p5, p3/2, p4
kndx1     expseg    ipor, p3/2, ipor2, p3/2, ipor
; kndx2     linseg    0,p3/2,indx2,p3/3,indx2
kndx2     expseg    p4, p3/2, p5, p3/2, p4
; kndx2      expseg  ipor, p3/2, ipor2, p3/2, ipor
kpan      oscil     .5, ipanfrq, 1
amod1     oscil3    imod1*kndx1, imod1/10, 1
; amod2     oscil3    imod2*kndx2,(imod2+amod1)/10,1
amod2     rand      iwhite
apor      oscil3    iamp/5, (ipor+amod2)/2, 1
; apor      oscil3    iamp, iwhite, 1
; apor      oscil3    iamp,  (kndx1+ipor)/kndx2-(amod1/amod2)+(ipor*kndx2)+kndx1, 1
apor2     grain     iamp/5, amod2, kndx2/2, kndx1, kndx1, .05, 1, 1.5, 1
apor3     oscil3    iamp/5, ipor+amod2, 1
; apor3     rand      iwhite
kamp      linen     1, p3/3, p3, p3/3
kpanlfo   =         kpan+.5
aout      =         apor*apor2*apor3/28
          outs      ((aout * kdeclick*apor2*apor3)*(1-kpanlfo))/25206154, ((aout * kdeclick*apor2*apor3)*kpanlfo)/25206154
garvb     =         garvb+ (aout * kdeclick*apor2*apor3)*irvbsnd
          endin

          instr     3
idur      =         p3
irvbtim   =         p4
ihiatn    =         p5
arvb      nreverb   garvb, irvbtim, ihiatn
          outs      arvb/25206154, arvb/25206154
garvb     =         0
          endin

          instr     126
idur      =         p3
iamp      =         ampdb(p4)
ifrq      =         cpspch(p5)
iatk      =         p6
irel      =         p7
ivibdel   =         p8
imoddpt   =         p9
imodfrq   =         p10
iharm     =         p11
ipanfrq   =         p12
irvbsnd   =         p13
kenv      linen     iamp, iatk, idur, irel
kpan      oscil     .5, ipanfrq, 1
kvibenv   linseg    0, ivibdel, 1, idur-ivibdel, .3
klfo      oscil     kvibenv*imoddpt, imodfrq, 1
asig      buzz      kenv, iharm*klfo*10, kvibenv, 1
a1        grain     klfo+100, (klfo+kpan)*1.6, (kpan*klfo)+p9, p4, p9, .05, 1, 1.5, 1
a2        linen     a1, i(klfo)*2, p3, i(klfo)*2
kpanlfo   =         kpan+.5
          outs      (3*a2*asig*kpanlfo)/25206154, (3*a2*asig*(1-kpanlfo))/25206154
garvb     =         garvb+ (asig*irvbsnd)
          endin

          instr     199
idur      =         p3
irvbtim   =         p4
ihiatn    =         p5
arvb      nreverb   garvb, irvbtim, ihiatn
          outs      arvb/25206154, arvb/25206154
garvb     =         0
          endin
</CsInstruments>
<CsScore>
; Yong-Jin Jeong "In the Cave" May. 2000

; SINE WAVE
f 1 0 8192 10 1
; TR.FT
f 2 0 8193 13 1 1 0 6 -2 0 0 0 0 0 0 0 0 0 0 0 0 0 0
f 3 0 8193 13 1 1 0 0 0 -2 4 0 0 0 0 0 0 0 0 0 0 0 0
f 4 0 8193 13 1 1 0 0 0 0 0 5 -1 -7 3 0 0 0 0 0 0 0 0
f 5 0 8193 13 1 1 0 0 0 0 0 0 0 0 0 8 -5 -6 2 4 -1 -2 1
f 6 0 4097 20 6 1

i 1 0  40 3.11 13.03 .2 .4
i 1 5  35 3.07 13.00 .2 .4
i 1 10 30 3.00 12.07 .2 .4

i 3 0 36 5 .1

f 1 0 4096 10 1
f 2 0 4096 10 1 .5 .333 .25 .2 .166 .142 .125 .111 .1 .09 .083 .076 .071 .066 .062
f 3 0 4097 20 6 1
f 8 0 1024 5 .01 32 1 288 .8 512 .7 192 .01
f 9 0 513 5 .001 128 .8 128 .6 256 1
f 10 0 513 5 .01 64 1 64 .5 64 .99 64 .6 64 .98 64 .7 64 .97 32 .8 32 1

; Ins    st  dur amp frq  atk rel lfodel  lfodpth lfofrq  harm1   panlfofrq rvbsnd
;                    p3   p4  p5      p6  p7   p8      p9      p10    p11     p12     p13

;     ST DUR RVBTIM HFROLL
i 199 30 10  10     .5
</CsScore>
</CsoundSynthesizer>
