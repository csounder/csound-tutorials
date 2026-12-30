<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; cps-jenkins-bullet.csd: New Age Bullet
; Nate Jenkins. From The Csound Catalog: Compositions in Csound. Classic style.

sr        =         44100
ksmps     =         10
nchnls    =         2
0dbfs     =         1

gadly     init      0
garvbsig  init      0

          instr     4           ; poo
iboop     =         p3-p6
iamp      =         ampdb(p4)
ifreq     =         cpspch(p5)
istart    =         p6
iend      =         p8

kenv      expseg    .01, istart, iamp, iboop, iend
k1        oscil     1000, ifreq, 1

k2        expseg    10000, .5, .01
a1        oscil     kenv, k1, 1

kpan      oscil     .5, .5, 1, p7

kpan      =         kpan + .5

          outs      (a1*(1-kpan))/39961, (a1*kpan)/39961
          endin

          instr     5           ; DING
iboop     =         p3-p6
iamp      =         ampdb(p4)
ifreq     =         cpspch(p5)
istart    =         p6
iend      =         p7
ipan      =         p8
ivdec     =         p9

kenv      expseg    .01, istart, iamp, iend, .01
k1        oscil     1000, ifreq, 1

a1        oscil     kenv, k1, 1

afilt1    butterlp  a1*.01, 1000

averb     reverb    afilt1, ivdec

kpan      oscil     .5, .8, 1

aout      =         a1+averb
          outs      (aout*ipan)/39961, (aout*(ipan-1))/39961

gadly     =         gadly + aout*.5
          endin

          instr     6           ; beep4
iboop     =         p3-p6
iamp      =         ampdb(p4)
ifreq     =         cpspch(p5)
istart    =         p6
iend      =         p7
ipan      =         p8

kenv      expseg    .01, istart, iamp, iend, .01
k1        oscil     1000, ifreq, 1

a1        oscil     kenv, k1, 1

afilt1    butterlp  a1*.01, 800

averb     reverb    afilt1, 8

kpan      oscil     .5, .8, 1

aout      =         a1+averb
          outs      (aout*ipan)/39961, (aout*(ipan-1))/39961

          endin

          instr     7           ; zkick Jeremy Zuckerman's kick
iboop     =         p3-(p5+p7+.1)
irvbgain  =         p10

k2        expseg    p4, p5, p6, p7, p8, iboop, p9

k1        linen     1, .001, p3, 1

a2        oscil     1, k2, 1

a1        reson     a2, 80, 10

a3        linseg    1, p3 * .9375, 1, p3 * .0625, 0

          outs      (a1*k1)/39961, (a1*k1)/39961

garvbsig  =         garvbsig + a1  * p10 * a3

          endin

          instr     3           ; SOOTHIE

iamp      =         ampdb(p4)   ; ia = start dB of env
ifreq     =         cpspch(p5)  ; ic = end dB of env
ia        =         p6
idur      =         p7
idur2     =         p8
ic        =         p9
iatk      =         p10
idlytim   =         p11

k1        linseg    ia, idur, iamp, idur2, ic
k2        line      100, 30, 3000
kenv      linseg    0, iatk, 1, 1, 0
ksamphold randh     800, 4

a1        oscil     k1, ifreq, 2
a2        oscil     10000, 220, 1

afilt1    butterlp  a1, k2
afilt2    reson     afilt1*.002, k2, 50
afilt3    reson     afilt2*.0002, ksamphold*.5, 15

abalance  balance   afilt3, a2

adelay    comb      abalance*kenv, 25, idlytim
averb     reverb2   adelay*.333, .5, 0

          outs      ((averb*.5)+(adelay))/39961, ((averb*.5)+(adelay))/39961
          endin

          instr     8           ; noise
iamp      =         ampdb(p4)
iblow     =         p5

kcut      linseg    30, 10, 1000, 10, 15
a1        randi     iamp, iblow

afilt     butterlp  a1, kcut, 10
averb     reverb    afilt*.1, 15
a3        linseg    .01, .3, 1, p3-1, 1, .3, 0

          outs      (afilt*a3)/39961, (afilt*a3)/39961
garvbsig  =         garvbsig + afilt*.05*a3
          endin

          instr     9           ; poo2

iboop     =         p3-p6
iamp      =         ampdb(p4)
ifreq     =         cpspch(p5)
istart    =         p6
iphase    =         p7
ipanshape =         p8
kenv      expseg    .01, istart, iamp, iboop, 70
k1        oscil     1000, ifreq, 1

k2        expseg    10000, .5, .01
a1        oscil     kenv, k1, 1

kpan      oscil     .5, .8, ipanshape, iphase

kpan      =         kpan + .5

          outs      (a1*(1-kpan))/39961, (a1*kpan)/39961
          endin

          instr     10          ; what is it doing to m?
irvbgain  =         p4
ibalance  =         p7

kenv      linseg    0, .5, 1

a1        soundin   "what.aif"
a1        =         a1*32768

; fedbk dtm        ;p5=delay fedback
acomb     comb      a1, p5, p6  ; p6=delay time

averb     reverb2   acomb, p8, p9 ; p8 ktime

; p9 khdif(high freq diffusion 0-1)

          outs      (averb*kenv*ibalance)/39961, (averb*kenv*(ibalance-1))/39961

          endin

          instr     103         ; DING DELAY

ipan      =         p4
idecay    =         p5
idrate    =         p6
a1        comb      gadly, idecay, idrate

          outs      (a1*ipan)/39961, (a1*(ipan-1))/39961

gadly     =         0

          endin

          instr     105         ; zkick verb

abutt     reverb2   garvbsig, 30, 0

          outs      abutt/39961, abutt/39961
garvbsig  =         0
          endin
</CsInstruments>
<CsScore>
f 1 0 8192 10 1
f 2 0 8192 10 .5 .4 .3 .6 .7 .7 1 1 1
f 103 0 8 2 1 1 -1 1 1 -1 1 -1

; 1 2 3 4 5  6 7 8  (POO)

i 4 0 30 80 9.00 3 0 70

i 4 0 30 80 9.01 3 0 .

i 4 10 30 80 9.05 2 .5 .

i 4 20 30 80 9.08 2 .5 .

i 4 30 30 70 9.00 1 0 .

i 4 40 30 80 9.05 2 .5 .

i 4 50 30 80 9.08 2 .5 .

i 4 60 30 80 9.00 1 0 .

i 4 70 30 80 9.02 1 .5 .

i 4 80 30 75 9.00 1 .5 .

i 4 80.5 30 75 8.00 1 0 .

i 4 90.0 30 80 9.02 1 .5 .01

i 4 90.5 30 80 10.02 1 0 .01

; 1 2 3 4 5 6 7 8 9 (ZKICK)

i 7 41 1 587 .05 55 .5 44 37 .05

i 7 61 1 587 .05 55 .5 44 37 .05

i 7 85 1 587 .05 55 .5 44 37 .05

i 7 105 1 587 .05 55 .5 44 37 .05

i 105 41 450  ; (ZKICK VERB)

; 1  2  3  4   5    6   7  8  9  (DING)   ;istart = p6
; iend = p7
i 5 85 4 90 11.00 .3 .5 1 3  ; ipan = p8

i 5 85 4 90 9.02 .1 .2 0 3

i 5 100 4 80 11.01 .3 .5 1 3

i 5 105 4 80 11.00 .3 .5 0 3

; 1   2   3  4 5  6
i 103 85  100 0 20 .5  ; (DING DELAY)
i 103 85  100 0 30 1  ; p4=ipan
i 103 100 100 0 3  .6  ; idecay = p5
i 103 105 100 1 2  .6  ; idrate = p6

;  1 2 3 4 5  6 7 8   (beep4)

i 6 90 10 90 11.00 .001 .5 1

i 6 91 10 90 11.02 . .8 0

i 6 92 10 90 11.01 . .9 .5

; 1 2 3 4   5

i 8 110 25 78 1000  ; noise

i 8 125 25 78 1000  ; noise

i 8 135 25 78 1000

i 8 145 25 78 1000

i 8 155 25 78 1000

i 8 165 25 78 1000

i 8 175 25 78 1000

i 8 185 25 78 1000

i 8 195 25 78 1000

i 8 205 25 78 1000

i 8 215 25 78 1000

i 8 225 25 78 1000

i 8 235 25 78 1000

i 8 245 25 78 1000

i 8 255 25 78 1000

i 8 265 25 78 1000

i 8 275 25 78 1000

i 8 285 25 78 1000

i 8 285 25 78 1000

i 8 295 25 78 1000

i 8 305 25 78 1000

i 8 315 25 73 1000

i 8 325 25 73 1000

i 8 335 25 73 1000

i 8 350 25 73 1000

i 3 315 30 85 6.00 80 10 10 0 1 1

i 3 325 30 85 6.00 80 10 10 0 1 1

i 3 335 30 80 6.00 80 10 10 0 1 1

i 3 345 30 80 6.02 80 10 10 0 1 1

i 3 355 30 80 6.00 80 10 10 0 1 1

i 3 365 30 80 6.00 80 10 10 0 1 1

i 3 375 30 80 6.02 80 10 10 0 1 1

i 3 385 30 80 6.00 80 10 10 0 1 1

i 3 395 30 80 6.05 80 10 10 0 1 1

i 3 405 30 80 6.02 80 10 10 0 1 1

i 3 415 30 80 6.00 80 10 10 0 1 1

; poo2

; 1 2 3 4 5  6

i 9 135 30 80 9.00 6 0 103

i 9 135 30 80 9.01 6 0 103

i 9 155 30 80 9.05 2 .5 103

i 9 165 60 80 9.08 2 0 103

i 9 175 30 80 9.00 1 .5 103

i 9 185 30 80 9.02 1 .5 103

i 9 195 60 80 9.05 3 0 103

i 9 205 30 80 9.08 1 .5 103

i 9 215 30 80 9.00 2 0 103

; p4=rvb gain
; p1  p2  p3 p4 p5 p6 p7 p8 p9    ;p5=delay fedback
i 10 235 40 .01 30 3 .5 .2 0  ; p6=delay time
; p7panning: 1=left,.5=center,0=right
i 10 255 20 .01 20 2 0 1 0  ; p8=ktime

i 10 261 20 .01 20 2 1 2 1  ; p9 khdif(high freq diffusion 0-1)

i 10 271.5 112 .01 110 3 .5 .2 0

i 10 275 92 .01 90 2 0 1 0

i 10 278 92 .01 90 2 1 2 1
</CsScore>
</CsoundSynthesizer>
