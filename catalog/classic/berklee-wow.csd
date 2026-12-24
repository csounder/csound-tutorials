<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; berklee-wow.csd: Wow
; Soderquist. From The Csound Catalog: Berklee College of Music, students of Richard Boulanger. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; toot1.orc

ga1       init      0
          instr     1
iamp      =         ampdb(p4)
inote     =         cpspch(p5)
iscale    =         inote*.333
ipan      =         p18
ileft     =         sqrt(ipan)
iright    =         sqrt(1-ipan)
kenv      linen     iamp, p6, p3, p7
kenny     linseg    0, p14, p15, p16, p15, p17, 0
krand     randh     p8, p9
ken       linen     iamp, p12, p3, p13
koss      oscil     kenny, 5, 1
kup       linen     iamp*.5, p3/2, p3, p3/2
klaa      =         krand+kup
k1        linen     iamp, p10, p3, p11
asqr      oscil     kenv*.33, (inote+koss), 4
atop      oscil     ken, inote+klaa, 5
asig      =         atop+asqr
a1        butterlp  asig, 1000
ab3       oscil     k1*.25, inote*.996, 6
ab2       oscil     k1*.25, inote*1.004, 6
ab1       oscil     k1*.25, inote, 6
aday      =         ab1+ab2+ab3
a2        butterlp  aday, 700
abye      =         a1+a2

          outs      (abye*ileft)/32768, (abye*iright)/32768
ga1       =         (ga1+abye)*.4
          endin

          instr     2

iamp      =         ampdb(p4)
inote     =         cpspch(p5)
kenvy     linen     iamp*.5, p6, p3, p7
af        oscil     kenvy*1.46, 1/p3*.35, 3
ae        oscil     kenvy*1.67, 1/p3*.325, 3
ad        oscil     kenvy*2.67, 1/p3*.55, 3
ac        oscil     kenvy*1.8, 1/p3*.65, 3
ab        oscil     kenvy*.67, 1/p3*.9, 3
aa        oscil     kenvy, 1/p3, 3
a6        oscil     af, inote*1.7, 1
a5        oscil     ae, inote*1.19, 1
a4        oscil     ad, inote*.92+1.7, 1
a3        oscil     ac, inote*.92, 1
a2        oscil     ab, inote*.56+1, 1
a1        oscil     aa, inote*.56, 1
aall      =         a1+a2+a3+a4+a5+a6
          outs      aall/32768, aall/32768
ga1       =         (ga1+aall)*.4
          endin

          instr     100

irvbtime  =         10
averb     reverb    ga1, irvbtime
          outs      averb/32768, averb/32768
ga1       =         0
          endin
</CsInstruments>
<CsScore>
; toot1.sco
f 1 0 4096 10 1  ; USE GEN10 TO COMPUTE A SINE WAVE
f 2 0 4096 10 1 0 2 0 3 0 4 0 5 0 6 0 7 0 8 0 9
f 3 0 4096 10 1 0 .9 0 .8 0 .7 0 .6 0 .5 0 .4 0 .3 0 .2 0 .1
f 4 0 4096 10 1 0 .8 0 .6 0 .4 0 .2 0 .1
f 5 0 4096 10 1 .77 0 0 .66 .55 0 0 .44 .33 0 0 .2 .1
f 6 0 4096 10 1 .8 0 .7 0 .6 0 .5 0 .4 0 .3 0 .2 0 .1
;  INSTRUMENT    START    DURATION
;   p1  p2 p3 p4  p5    p6    p7   p8   p9     p10  p11  p12  p13 ' p14   p15  p16  p17 p18
i 1 0  10 80 8.00 .5 .5 1 10 .7 .1 .2 .2 1  10 2 4 1
i 1 11 1  00 8.00
i 2 14 6  80 8.07 3  3
i 1 19 4  80 8.00 3  1  1 10 3  1  0  4  3  5  0 1 0
i 2 24 10 75 8.05 .1 9
i 1 35 20 85 7.00 1  19 2 12 19 1  10 10 18 10 1 1 .5

i 100 53 65
e  ; INDICATES THE END OF THE SCORE
</CsScore>
</CsoundSynthesizer>
