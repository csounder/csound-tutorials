<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; cps-park-escala.csd: Escala 3
; Joo Won Park. From The Csound Catalog: Compositions in Csound. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; Escala3 (orc file)
; composition by Joo Won Park
; Feb. 24th, 2001

; sr        =         44100
; kr        =         4410
; ksmps     =         10

garvb     init      0
gacomb    init      0

          instr     1    ; chorused sine
idur      =         p3
iamp      =         ampdb (p4)
ifrq      =         p5
ifn       =         p6
iatk      =         idur*p7
irel      =         idur-iatk
irvbsnd   =         p8
icmbsnd   =         p9
ipre      =         p10
kenv      linen     iamp, iatk, idur, irel
asig1     oscil     kenv, ifrq, ifn
asig2     oscil     kenv*0.7, ifrq*0.99, ifn
asig3     oscil     kenv*0.7, ifrq*1.01, ifn
aleft     =         asig1+asig2
aright    =         asig1+asig3
garvb     =         garvb+(asig1*irvbsnd)
gacomb    =         gacomb+(asig1*icmbsnd)
          outs      (aleft*ipre)/32768, (aright*ipre)/32768
          endin

          instr     2    ; FM sweep
idur      =         p3
iamp      =         ampdb (p4)
ifrq      =         p5
ifn       =         p6
iatk      =         idur*p7
irel      =         idur-iatk
imod      =         p8
ipanfrq   =         p9
irvbsnd   =         p10
icmbsnd   =         p11
kpan      oscil     1, ipanfrq, ifn
kenv      linseg    0, iatk, iamp, irel, 0
kindex    expseg    0.001, iatk, imod, irel, 0.001
asig2     foscil    kenv, ifrq, 1, 4, kindex, ifn
asig1     tonex     asig2, 12000
garvb     =         garvb+(asig1*irvbsnd)
gacomb    =         gacomb+(asig1*icmbsnd)
          outs      (asig1*kpan)/32768, (asig1*(1-kpan))/32768
          endin

          instr     3    ; noise panner
idur      =         p3
iamp      =         ampdb (p4)
ifc1      =         p5
ifc2      =         p6
iatk      =         idur*p7
irel      =         idur*p8
ilfo      =         p9
ipanfrq   =         p10
irvbsnd   =         p11
kenv      linen     1, iatk, idur, irel
klfo      oscil     kenv, ilfo, 2
kpan      oscil     1, ipanfrq, 2
anoise    randi     iamp*klfo, 14000
atone1    tonex     anoise, ifc1
atone2    atonex    anoise, ifc2
asig1     =         (atone1+atone2)*kenv
garvb     =         garvb+(asig1*irvbsnd)
          outs      (asig1*kpan)/32768, (asig1*(1-kpan))/32768
; dispfft asig,idur,1024
          endin

          instr     198  ; comb
idur      =         p3
irvt      =         p4
iloopt    =         p5
acomb     comb      gacomb, irvt, iloopt
          outs      acomb/32768, acomb/32768
gacomb    =         0
          endin

          instr     199  ; reverb
idur      =         p3
irvbtim   =         p4
ihiatn    =         p5
arvb      nreverb   garvb, irvbtim, ihiatn
          outs      arvb/32768, arvb/32768
garvb     =         0
          endin
</CsInstruments>
<CsScore>
; Escala3 (score file)
; composition by Joo Won Park
; Feb. 24th, 2001

; scale note value MACRO

f 1 0 4096 10 1
f 2 0 4096 10 1 .5 .333 .25 .2 .166 .142 .125 .111 .1 .09 .083 .076 .071 .066 .062

; a 0 0 30
; section1 motif up
t 0 60 3 55

i 1 0 .5 50 300 1 .1 0 0 1
i 1 + .  <  <   . <  . . .
i 1 . .  .  .   . .  . . .
i 1 . .  .  .   . .  . . .
i 1 . .  .  .   . .  . . .
i 1 . .  .  .   . .  . . .
i 1 . .  .  .   . .  . . .
i 1 . .  .  .   . .  . . .
i 1 . 4  70 910 . .3 . 0 .

i 2 4   4   55 455 1 .4 20 .5  .7 0
i 2 4.5 3.5 55 150 1 .4 20 .25 .4 0

i 199 4 6 4 0
s

; a 0 0 30
; section2 motif down
t 0 50 3 55 7 60

i 1 0 .5 70 910 1 .1 0 .1 1
i 1 + .  <  <   . <  . <  .
i 1 . .  .  .   . .  . .  .
i 1 . .  .  .   . .  . .  .
i 1 . .  .  .   . .  . .  .
i 1 . .  .  .   . .  . .4 .
i 1 . .  .  .   . .  . <  .
i 1 . .  .  .   . .  . .  .
i 1 . 3  50 300 . .9 . .1 .

i 2 4   3 50 150 1 .4 20 .75 .7 0
i 2 4.5 3 50 455 1 .4 40 .5  .4 0
i 2 5   4 50 600 1 .6 50 4   .6 0

i 198 0 8 10 .3
i 199 4 8 5  0
s

; a 0 0 30
; section3 developement 1-1
t 0 60 3 45

i 1 0 .5 50 300 1 .1 0  .1 1
i 1 + .  <  <   . <  <  <  .
i 1 . .  .  .   . .  .  .  .
i 1 . .  .  .   . .  .  .  .
i 1 . .  .  .   . .  .  .  .
i 1 . .  .  .   . .  .  .  .
i 1 . .  .  .   . .  .  .  .
i 1 . .  .  .   . .  .  .  .
i 1 . 2  70 910 . .3 .5 .3 .

i 2 4   4 50 455 1 .4 40 1   .7 0
i 2 4.5 4 50 150 1 .4 30 .75 .4 0
i 2 5   4 50 600 1 .6 50 4   .6 0

i 198 0 10 10 .2
i 199 0 10 6  0
s

; a 0 0 30
; section4 developement 1-2
t 0 45 3 50 6 55

i 1 0 .5 65 910 1 .1 .3 .7 1  ; scale variation1
i 1 + .  <  830 . <  <  <  .
i 1 . .  .  673 . .  .  .  .
i 1 . .  .  751 . .  .  .  .
i 1 . .  .  520 . .  .  .  .
i 1 . .  .  596 . .  .  .  .
i 1 . .  .  372 . .  .  .  .
i 1 . .  .  446 . .  .  .  .
i 1 . 3  50 300 . .9 .7 .1 .

i 2 4   3 45 150 1 .4 20 .75 .7 0
i 2 4.5 3 50 455 1 .4 40 .5  .4 0
i 2 5   4 40 600 1 .6 50 4   .6 0

; inst st  dur dB fc1 fc2  atk rel trem pan rvb
i 3    6.5 3   70 350 7000 .4  .2  4    4   .2

i 198 0 12.5 10 .07
i 199 0 12.5 8  0
s

; a 0 0 30
; section5 development 2
t 0 55 2 40 3 35 5 30 7 20 11 40 13 45 16 50
i 1 0 .5 50 300 1 .1 .2 .5 1  ; scale varation2
i 1 + .  <  520 . <  <  <  .
i 1 . .  .  446 . .  .  .  .
i 1 . .  .  673 . .  .  .  .
i 1 . .  .  520 . .  .  .  .
i 1 . .  .  751 . .  .  .  .
i 1 . .  .  673 . .  .  .  .
i 1 . .  .  830 . .  .  .  .
i 1 . 1  65 910 . .3 .5 .1 .

i 2 4   6 50 455 1 .4 50 1   .7 0
i 2 4.5 6 50 150 1 .4 40 .75 .4 0
i 2 5   7 50 600 1 .6 70 4   .6 0

; inst st dur dB fc1 fc2   atk rel trem pan rvb
i 3    6  10  80 350 13000 .3  .2  4    4   .2

i 1 8.5 .5 65 910 1 .1 .2 .5 1  ; scale variation3
i 1 +   .  <  830 . .  <  <  .
i 1 .   .  .  596 . .  .  .  .
i 1 .   .  .  520 . .  .  .  .
i 1 .   .  .  751 . .  .  .  .
i 1 .   .  .  673 . .  .  .  .
i 1 .   .  .  446 . .  .  .  .
i 1 .   .  .  751 . .  .  .  .
i 1 .   3  60 300 . .2 .3 .1 .

i 2 12.5 6 55 150 1 .4 50 1   .7 0
i 2 13   6 55 455 1 .4 40 .75 .4 0
i 2 13.5 7 45 600 1 .6 70 4   .6 0
i 2 20   2 35 150 1 .3 30 4   .3 0

; inst st   dur  dB  fc1  fc2   atk rel trem pan rvb
i 3    13.5 7    80  350  10000 .1  .2  4    4   .2
i 198  0    23.5 10  .006
i 199  0    23.5 7.5 0
s

; a 0 0 32
; section6 develope3
t 0 40 3 35 6 30 19 25

; inst st dur dB fc1 fc2   atk rel trem pan rvb
i 3    0  8   80 300 12000 .5  .8  4    7   .3

i 2 4   6  45 450 1 .1  50 0.5 .4 .7
i 2 4.5 10 40 75  1 .05 10 7   .2 .4  ; ddoing~

i 1 0 .5 60 300 1 .1 0 .1 1
i 1 + .  <  <   . <  . <  .
i 1 . .  .  .   . .  . .  .
i 1 . .  .  .   . .  . .  .
i 1 . .  .  .   . .  . .  .
i 1 . .  .  .   . .  . .  .
i 1 . .  .  .   . .  . .  .
i 1 . .  .  .   . .  . .  .
i 1 . 2  70 910 . .4 . .3 .5

; inst st  dur dB fc1 fc2   atk rel trem pan rvb
i 3    4.5 9   70 400 10000 .5  .5  5    9   .3

i 2 6 6 40 150   1 .4 50 1   .7 .4
i 2 6 6 40 455   1 .4 40 .75 .4 .7
i 2 4 7 40 600   1 .6 70 4   .6 .9
i 2 9 7 50 227.5 1 .5 90 8   .6 .5

i 1 5 .5 65 910 1 .1 .3 .7 1  ; scale variation1
i 1 + .  <  830 . <  <  <  .
i 1 . .  .  673 . .  .  .  .
i 1 . .  .  751 . .  .  .  .
i 1 . .  .  520 . .  .  .  .
i 1 . .  .  596 . .  .  .  .
i 1 . .  .  372 . .  .  .  .
i 1 . .  .  446 . .  .  .  .
i 1 . 3  50 300 . .9 .7 .1 .

; inst st dur dB fc1 fc2  atk rel trem pan rvb
i 3    10 8   60 700 9000 .4  .5  8    6   .3

i 2 12   7 60 150 1 .6 50 1 .3 .7
i 2 12.5 7 60 600 1 .4 70 4 .6 .4

i 1 10 .5 60 300 1 .1 .2 .5 1  ; scale varation2
i 1 +  .  <  520 . <  <  <  .
i 1 .  .  .  446 . .  .  .  .
i 1 .  .  .  673 . .  .  .  .
i 1 .  .  .  520 . .  .  .  .
i 1 .  .  .  751 . .  .  .  .
i 1 .  .  .  673 . .  .  .  .
i 1 .  .  .  830 . .  .  .  .
i 1 .  1  45 910 . .3 .5 .1 .

; inst st dur dB fc1  fc2  atk rel trem pan rvb
i 3    13 5   75 1000 4000 .4  .5  10   6   .5

i 2 12   5 50 150   1 .3 50 1 .7 .4
i 2 12.5 8 40 455   1 .4 40 5 .4 .7
i 2 13   6 40 600   1 .6 70 4 .6 .9
i 2 13.5 7 50 227.5 1 .5 90 8 .6 .5

; inst st dur dB fc1  fc2  atk rel trem pan rvb
i 3    16 12  75 1000 7000 .4  .45 15   4   .6

i 2 16  4 40 910  1 .2 70 1 .7 .7
i 2 ^+3 . <  150  . <  40 < .  <
i 2 .   . .  455  . .  50 . .  .
i 2 .   . .  300  . .  80 . .  .
i 2 .   . .  75   . .  90 . .  .  ; sitar
i 2 .   . .  1200 . .  60 . .  .
i 2 .   6 50 300  . .6 80 2 .  .1

i 1 17 .5 55 910 1 .1 .2 .5 1  ; scale variation3
i 1 +  .  <  830 . .  <  <  .
i 1 .  .  .  596 . .  .  .  .
i 1 .  .  .  520 . .  .  .  .
i 1 .  .  .  751 . .  .  .  .
i 1 .  .  .  673 . .  .  .  .
i 1 .  .  .  446 . .  .  .  .
i 1 .  .  .  751 . .  .  .  .
i 1 .  4  65 300 . .2 .3 .1 .

i 2 24   1  50 75  1 .4 70 1   .6 .7  ; delay hit
i 2 25   .7 45 455 1 .  80 2   .6 .5
i 2 25.5 .  40 300 1 .  70 .5  .6 .3
i 2 26   .  35 600 1 .  70 .25 .6 .2

i 1 25 3 35 150 1 .5 0 .7 1  ; conneting note

i 198 0 28.25 10 .5
i 199 0 28.25 4  0
s

; a 0 0 80
; section7 coda
t 0 75

i 2 0   1 50 75  1 .4 70 1   .6 .7  ; delay hit
i 2 1.5 . <  455 1 .  80 .75 .6 .5
i 2 3   . .  300 1 .  70 .5  .6 .3
i 2 4.5 . 30 600 1 .  70 .25 .6 .2

i 2 8     1 50 75  1 .4 70 1   .8 .7  ; delay hit
i 2 ^+1.5 . <  455 1 .  80 <   .8 .5
i 2 ^+1.5 . .  300 1 .  70 .   .8 .3
i 2 ^+1.5 . 30 600 1 .  70 .25 .8 .2

i 2 15    1 45 75  1 .4 70 .25 .9 .7  ; delay hit
i 2 ^+1.5 . <  455 1 .  80 <   .9 .5
i 2 ^+1.5 . .  300 1 .  70 .   .9 .3
i 2 ^+1.5 . 20 600 1 .  70 1   .9 .2

i 2 21    1 40 75  1 .4 90 .25 .8 .7  ; delay hit
i 2 ^+1.5 . <  455 1 .  80 <   .8 .5
i 2 ^+1.5 . .  300 1 .  90 .   .8 .3
i 2 ^+1.5 . 15 600 1 .  70 1   .8 .2

i 2 28    1 35 75  1 .4 90 .25 .8 .7  ; delay hit
i 2 ^+1.5 . <  455 1 .  80 <   .8 .5
i 2 ^+1.5 . .  300 1 .  90 .   .8 .3
i 2 ^+1.5 . 15 600 1 .  70 1   .8 .2

i 2 37    1 30 75  1 .4 90 .25 .8 .7  ; delay hit
i 2 ^+1.5 . <  455 1 .  80 <   .8 .5
i 2 ^+1.5 . .  300 1 .  90 .   .8 .3
i 2 ^+1.5 . 10 600 1 .  70 1   .8 .2

i 1 6 5 45 300 1 .6 .2 0  0
i 1 + . <  <   . <  <  <  <
i 1 . . .  .   . .  .  .  .
i 1 . . .  .   . .  .  .  .
i 1 . . 60 .   . .  .  .  .
i 1 . . <  .   . .  .  .  .
i 1 . . .  .   . .  .  .  .
i 1 . . 45 910 . .7 .6 .  1
i 1 . 2 <  <   . .5 .  .  1
i 1 . . .  .   . <  .  .  1
i 1 . . .  .   . .  .  .  1
i 1 . . .  .   . .  .  .  1
i 1 . . .  .   . .  .  .  1
i 1 . . .  .   . .  .  .  1
i 1 . . .  .   . .  .  .  1
i 1 . . .  .   . .  .  .  1
i 1 . . 20 840 . .9 .  .7 1

; inst st dur dB fc1  fc2   atk rel trem pan rvb
i 3    14 50  70 1000 10000 .6  .4  .4   4   .6
i 3    30 40  70 500  12000 .8  .4  .5   4   .6

i 198 0 82 10 .5
i 199 0 82 6  0
</CsScore>
</CsoundSynthesizer>
