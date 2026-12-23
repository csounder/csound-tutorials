<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; 1011.csd: A Four-Pole Filter
; Hans Mikelson. From The Csound Book, chapter 10. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          instr     1011               ; 4 POLE FILTER
          setksmps  1                  ; THE FILTER NEEDS EVERY SINGLE SAMPLE
iamp      =         p4
ifqc      =         cpspch(p5)
irez1     =         p7
irez2     =         p9
itabl1    =         p10
kaenv     linseg    0, .01, 1, p3-.03, 1, .01, 0, .01, 0
kfco1     linseg    .1*p6, .3*p3, p6, .7*p3, .1*p6
kfco2     linseg    .1*p8, .3*p3, p8, .7*p3, .1*p8
ka1       =         100/irez1/sqrt(kfco1)-1
ka2       =         1000/kfco1
kb1       =         100/irez2/sqrt(kfco2)-1
kb2       =         1000/kfco2
ayn1m1    init      0
ayn1m2    init      0
ayn2m1    init      0
ayn2m2    init      0
axn       oscil     iamp, ifqc, itabl1
ayn1      =         ((ka1+2*ka2)*ayn1m1-ka2*ayn1m2+axn)/(1+ka1+ka2)
ayn1m2    =         ayn1m1
ayn1m1    =         ayn1
ayn       =         ((kb1+2*kb2)*ayn2m1-kb2*ayn2m2+ayn1)/(1+kb1+kb2)
ayn2m2    =         ayn2m1
ayn2m1    =         ayn
          outall    ayn*kaenv
          endin
</CsInstruments>
<CsScore>
f3   0  256   7 1 256 -1 ; sawtooth

; ins   strt  dur  amp   pch   fco1  rez1  fco2  rez2  wave
i 1011  0     2    0.15  7.00  100   10    100   2     3
i 1011  2     2    0.15  7.00  100   10    20    5     3
i 1011  4     2    0.15  6.07  60    15    200   6     3
i 1011  6     2    0.15  6.00  150   20    60    8     3
</CsScore>
</CsoundSynthesizer>
