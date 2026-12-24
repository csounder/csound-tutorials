<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; syn-comb-harmonics-1.csd: Harmonics out of Grains
; RZcsound (Rob Z). From The Csound Catalog: Catalog 3.0: Synthesis. Classic style.

sr        =         44100
ksmps     =         10
nchnls    =         2
0dbfs     =         1

; 2000.03.22 13:04
; harmonics ver.1.0
; coded by RZcsound
; Rob Z
; orc
          instr     1

adel1     init      0
adel2     init      0
idur      =         p3
iamp      =         p4
ifreq     =         p5
ifn       =         p6
icps      =         p7
idens     =         p8
iampoff   =         p9
icpsoff   =         p10
igfn      =         p11
ienvfn    =         p12
imgdur    =         p13
ilpt      =         p14
ilpt1     =         p15
idlt1     =         p16
idlt2     =         p17
ipanr     =         sqrt(p18)
ipanl     =         sqrt(1-p18)
ifdbk     =         p19
ifungdur1 =         p20
ifungdur2 =         p21
aout1     init      0
aout2     init      0
asig      oscili    iamp, ifreq, ifn
; flanger
idelm     =         8
k1        oscil     idelm, .5, 6
ar        vdelay3   asig, idelm+k1, 1000
ar1       delay     asig, idelm/1000
aout      =         (ar+ar1)*.5

kgdur1    oscil     1, 1/idur, ifungdur1
kgdur2    oscil     1, 1/idur, ifungdur2
asig1     grain     aout/p3, icps*(aout1+aout2), idens, iampoff, icpsoff, kgdur1, igfn, ienvfn, imgdur
asig2     grain     aout/p3, icps*(aout1+aout2), idens, iampoff, icpsoff, kgdur1, igfn, ienvfn, imgdur
asig3     grain     aout/p3, icps*(aout1+aout2), idens, iampoff, icpsoff, kgdur2, igfn, ienvfn, imgdur
asig4     grain     aout/p3, icps*(aout1+aout2), idens, iampoff, icpsoff, kgdur2, igfn, ienvfn, imgdur
afilter   comb      asig1, 1, ilpt
afilter1  comb      asig2, .1, ilpt1
afilter2  comb      asig3, .2, ilpt
afilter3  comb      asig4, 2, ilpt1
afilter4  comb      asig4, 3.5, ilpt
afilter5  comb      asig3, 3.5, ilpt1
afilter6  comb      asig2, .4, ilpt
afilter7  comb      asig1, 4, ilpt1
afilter8  comb      asig3, .5, ilpt
afilter9  comb      asig4, 5, ilpt1
arev      sum       afilter, afilter2, afilter4, afilter6, afilter8
arev1     sum       afilter1, afilter3, afilter5, afilter7, afilter9
adel1     delay     arev+adel1*ifdbk, idlt1
adel2     delay     arev1+adel2*ifdbk, idlt2
aout1     =         arev+adel1
aout2     =         arev1+adel2
kdclick   linseg    0, .5, 1, idur-1, 1, .5, 0
          outs      (aout1*kdclick*ipanr)/32768, (aout2*kdclick*ipanl)/32768
          endin
</CsInstruments>
<CsScore>
; 2000.03.22 13:04

; harmonics v1.0

; coded by RZcsound

; sco

f 1 0 8192 10 1 .50 .74 .56 .80 .34 .18 .76 .61 .76

f 2 0 8192 10 1

f 3 0 8192 20 2  ; hanning

f 4 0 2048 -7 .005 2048 .020

f 5 0 2048 -7 .025 2048 .100

f 6 0 4096 10 1

;     idur  iamp  ifreq  ifn   icps  idens  iampoff  icpsoff    igfn  ienvfn   imgdur     ilpt    ilpt1  idlt1   idlt2   pan  ifdbk  ifungdur1  ifungdur2

i 1 0 20 10000 2000 1 1 20 1000 1 2 3 .05 .005 .005 .55 .55 .5 .17 4 5
</CsScore>
</CsoundSynthesizer>
