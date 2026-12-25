<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; cps-rosenblith-1.csd: Piece 1
; Allan Rosenblith. From The Csound Catalog: Compositions in Csound. Classic style.

sr        =         44100
ksmps     =         10
nchnls    =         2
0dbfs     =         1

; sr        =         44100
; kr        =         4410
; ksmps     =         10

garvb     init      0

          instr     102
imod1     =         p4
imod2     =         p7
indx      =         p5
ipitch    =         cpspch(p6)
irvbsnd   =         p8
iring     =         p9
iringdepth =         p10  ; BETWEEN 0-1

k1        expseg    1, p3/2, 10000, p3/2, 1
k2        expon     imod1, p3, imod2
kring     oscil     iringdepth, iring, 1
a1        foscil    k1, ipitch, 1, k2, indx, 1
k3        randh     1, 4
k4        randh     1, 6
          outs      (a1*(kring*k3)*10)/7447, (a1*(kring*k4)*10)/7447
garvb     =         garvb+(a1*irvbsnd)
          endin

          instr     103

icutoff   =         p4
ibw       =         p5
irvbsnd   =         p6

k3        expseg    .01, p3/3, 10000, p3/3, 10000, p3/3, .01
a1        rand      k3
a2        reson     a1, icutoff, ibw
k1        randh     1, 10
k2        randh     1, 15
          outs      ((a2*(abs(k1)))/100)/7447, ((a2*(abs(k2)))/100)/7447
garvb     =         garvb+(a2*irvbsnd)
          endin

          instr     199
idur      =         p3
irvbtim   =         p4
ihiatn    =         p5
ipanfrqst =         p6
ipanfrqend =         p7
kenv      expseg    .001, .05, 1, idur-.25, 1, .2, .001
arvb      reverb2   garvb*kenv, irvbtim, ihiatn
kpanenv   expon     ipanfrqst, idur, ipanfrqend
kpan      oscil     .5, kpanenv, 1
kpanlfo   =         kpan+.5
          outs      ((arvb*kpanlfo)/10)/7447, ((arvb*(1-kpanlfo))/10)/7447
garvb     =         0
          endin
</CsInstruments>
<CsScore>
; Function 1 uses the gen10 subroutine to compute a sine wave
f 1 0 4096 10 1

; Inst     start     duration     mod1 index pitch  mod2 rvbsnd  ringmod    ringdepth(0-1)
i 102 0 7 3 1 7.03 1 .5 440 .01

i 102 0 .1 1 1 6.03 2 .5 330 .01
i 102 + .1 1 1 6.03 2 .5 330 .01
i 102 + .1 1 1 6.03 2 .5 330 .01
i 102 + .2 2 1 6.05 1 .5 330 .01
i 102 + .2 2 1 6.05 1 .5 330 .01
i 102 + .2 2 1 6.05 1 .5 330 .01
i 102 + .2 2 1 6.05 1 .5 330 .01
i 102 + .2 2 1 6.05 1 .5 330 .01

i 102 8 8 2 3 6.03 1 .5 440 .01

i 102 7 .1 3 1 8.03 1 .4 330 .01
i 102 + .1 3 1 8.03 1 .4 330 .01
i 102 + .1 3 1 8.03 1 .4 330 .01
i 102 + .2 1 1 8.05 3 .4 330 .01
i 102 + .2 1 1 8.05 3 .4 330 .01
i 102 + .2 1 1 8.05 3 .4 330 .01
i 102 + .2 1 1 8.05 3 .4 330 .01
i 102 + .2 1 1 8.05 3 .4 330 .01
i 102 + .2 1 1 8.05 3 .4 330 .01
i 102 + .4 1 1 8.05 3 .4 330 .01
i 102 + .4 1 1 8.05 3 .4 330 .01
i 102 + .4 1 1 8.05 3 .4 330 .01

i 102 17 10 1 2 7.01 4 .5 440 .01

i 102 16 .1 4 2 7.09 1 .4 330 .01
i 102 +  .1 4 2 7.09 1 .4 330 .01
i 102 +  .1 4 2 7.09 1 .4 330 .01
i 102 +  .1 4 2 7.09 1 .4 330 .01
i 102 +  .1 4 2 7.09 1 .4 330 .01
i 102 +  .1 4 2 7.09 1 .4 330 .01
i 102 +  .1 4 2 7.09 1 .4 330 .01
i 102 +  .1 4 2 7.09 1 .4 330 .01
i 102 +  .1 4 2 7.09 1 .4 330 .01
i 102 +  .1 4 2 7.09 1 .4 330 .01
i 102 +  .3 3 1 7.07 1 .4 330 .01
i 102 +  .3 3 1 7.07 1 .4 330 .01
i 102 +  .3 3 1 7.07 1 .4 330 .01
i 102 +  .3 3 1 7.07 1 .4 330 .01
i 102 +  .3 3 1 7.07 1 .4 330 .01
i 102 +  .3 3 1 7.07 1 .4 330 .01
i 102 +  .5 2 1 7.07 1 .4 330 .01
i 102 +  .5 2 1 7.07 1 .4 330 .01
i 102 +  .5 2 1 7.07 1 .4 330 .01
i 102 +  .5 1 1 7.07 1 .4 330 .01

i 102 30 15 5 3 6.09 1 .5 440 .01

i 102 50   .2 2 2 7.02 7 .4 330 .02
i 102 51   .2 3 2 7.02 7 .4 330 .02
i 102 52   .2 4 2 7.02 7 .4 330 .02
i 102 52.5 .2 5 2 7.02 7 .4 330 .02
i 102 53   .2 6 2 7.02 7 .4 330 .02
i 102 53.5 .2 7 2 7.02 7 .4 330 .02

i 102 56 10 1 2 7.00 4 .3 440 .015

i 102 65 .1 2  4 8.00 1 .3 330 .02
i 102 +  .1 <  4 8.00 1 .3 330 .02
i 102 +  .1 <  4 8.00 1 .3 330 .02
i 102 +  .1 .1 4 8.00 1 .3 330 .02

;  inst       start     duration  time    highatten  panfrqst  panfrqend

i 199 0  16 6 0  4  6
i 199 15 19 4 .2 6  .5
i 199 34 15 7 .1 .5 10
i 199 49 20 4 .2 10 1

;  inst     start    duration     cutoff     bandwidth     rvbsnd

i 103 5    .4  600   1000 .003
i 103 19   .1  1000  500  .003
i 103 19.2 .1  .     .    .
i 103 19.3 .05 .     .    .
i 103 +    .   .     .    .
i 103 +    .   .     .    .
i 103 +    .   .     .    .
i 103 +    .   .     .    .
i 103 +    .   .     .    .
i 103 +    .1  .     .    .
i 103 +    .1  .     .    .
i 103 +    .1  .     .    .
i 103 +    .1  .     .    .
i 103 +    .2  600   1000 .005
i 103 +    .2  600   1000 .005
i 103 +    .2  600   1000 .005
i 103 +    .2  600   1000 .005
i 103 +    .2  600   1000 .005
i 103 +    .4  1000  500  .005
i 103 25   7   10000 100  .008
i 103 +    7   15000 100  .008
i 103 +    7   10000 100  .008
i 103 +    7   12000 100  .008
i 103 +    7   9000  100  .008
i 103 +    7   7000  50   .008
</CsScore>
</CsoundSynthesizer>
