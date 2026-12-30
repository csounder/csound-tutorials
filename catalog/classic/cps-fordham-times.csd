<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; cps-fordham-times.csd: Turbulent Times
; Matt Fordham. From The Csound Catalog: Compositions in Csound. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; reverb initialization

garvbsig  init      0

; delay initialization

gasig     init      0

          instr     12
idur      =         p3
iamp      =         p4
ifrq      =         cpspch(p5)
ibeans    =         p6
idamp     =         p7
itimes    =         p8
icut1     =         p9
icut2     =         p10
iresgn    =         p11
ipanfrq   =         p12

kcut      expon     icut1, idur, icut2
kpan      oscil     .5, ipanfrq, 1

ashake    shaker    iamp, ifrq, ibeans, idamp, itimes, 0

abpf      butterbp  ashake, kcut, kcut*.2
alpf      butterlp  ashake, kcut
amix      =         alpf+(abpf*iresgn)

kpanlfo   =         kpan+.5

          outs      (amix*kpanlfo)/5554, (amix*(1-kpanlfo))/5554

          endin

; INSTUMENT 1 - three branch instr

          instr     1

i1        =         p5*.3
i2        =         p4*.98
i3        =         1/p3
i4        =         p5*.6
i5        =         p4
kfreq1    =         p6
kfreq2    =         p7
kamp2     =         p8
ipanfrq   =         p10

; 1 - noise branch
a1        randi     i4, p9                 ; i4 WAS p5
a1        oscil     a1, i3, 10
a1        oscil     a1, 3000, 11           ; a1 IS THE NOISE OUTPUT

; 2 - RM branch
kamp1     linen     kamp2, p3*.2, p3, p3*.2
asig1     oscil     kamp1/6, kfreq1, 11    ; AMP IS CONTROLLED BY LINEN, FREQ IS CONTROLLED BY p6
asig2     oscil     kamp2/6, kfreq2, 3     ; AMP IS CONTROLLED BY p8, FREQ IS CONTROLLED BY p7
aosc2     =         asig1*asig2

a2        =         aosc2*.085             ; THE OUTPUT a2 IS SCALED

; 3 - low sine branch
k3        oscil     i4, i3, 8              ; f8 = EXP ENV
a3        oscil     k3, i5, 4              ; f4 = SINE WAVE (LO RES)

a3        =         a3*.5                  ; a3 PROVIDES THE LOW SINE TONE

; output to filter, reverb and panning
iamp      =         p8*.4
aout      =         a1+a2+a3
kcf       linseg    0, p3/2, 850, p3/2, 0  ; THIS CONTROLS THE FILTER FRQ
; kpan      oscil     1,0.1,17                 ; TRIANGLE WITH OFFSET (0-1) CONTROLS PANNING
kpan      oscil     .5, ipanfrq, 1
alp       butterlp  aout, kcf              ; THREE BRANCHES ARE MIXED & FED THROUGH BUTTERLP
kenv      linen     iamp, p3*.8, p3, p3*.2 ; THIS IS THE MAIN ENV ON THE OUTPUT

alpout    =         kenv*alp
kpanlfo   =         kpan+.5

; outs      alpout*kpan,alpout*(1-kpan) ; STEREO OUTS

          outs      (alpout*kpanlfo)/5554, (alpout*(1-kpanlfo))/5554

garvbsig  =         garvbsig+(alpout*.5)   ; SEND .2 OF THE SIG TO RVB

          endin

          instr     2

i1        =         p5*.3
i2        =         p4*.98
i3        =         1/p3
i4        =         p5*.6
i5        =         p4
kfreq1    =         p6
kfreq2    =         p7
kamp2     =         p8
iretrig   =         p9
ipanfrq   =         p10

; 1 - noise branch
; a1        randi     i4, p9                   ;i4 WAS p5
; a1        oscil     a1, i3, 10
; a1        oscil     a1, 3000, 11             ;a1 IS THE NOISE OUTPUT

; 2 - RM branch
kamp1     linen     kamp2, p3*.2, p3, p3*.2
asig1     oscil     kamp1/6, kfreq1, 11    ; AMP IS CONTROLLED BY LINEN, FREQ IS CONTROLLED BY p6
asig2     oscil     kamp2/6, kfreq2, 3     ; AMP IS CONTROLLED BY p8, FREQ IS CONTROLLED BY p7
aosc2     =         asig1*asig2

a2        =         aosc2*.085             ; THE OUTPUT a2 IS SCALED

; 3 - low sine branch
k3        oscil     i4, i3, 8              ; f8 = EXP ENV
a3        oscil     k3, i5, 4              ; f4 = SINE WAVE (LO RES)

a3        =         a3*.5                  ; a3 PROVIDES THE LOW SINE TONE

; output to filter, reverb and panning
iamp      =         p8*.4
aout      =         a2+a3
kcf       linseg    0, p3/2, 850, p3/2, 0  ; THIS CONTROLS THE FILTER FRQ
; kpan      oscil     1,0.1,17                 ; TRIANGLE WITH OFFSET (0-1) CONTROLS PANNING
kpan      oscil     .5, ipanfrq, 1
alp       butterlp  aout, kcf              ; THREE BRANCHES ARE MIXED & FED THROUGH BUTTERLP
kenv      linen     iamp, p3*.8, p3, p3*.2 ; THIS IS THE MAIN ENV ON THE OUTPUT

alpout    =         kenv*alp
kpanlfo   =         kpan+.5

; outs      alpout*kpan,alpout*(1-kpan) ; STEREO OUTS

          outs      (alpout*kpanlfo)/5554, (alpout*(1-kpanlfo))/5554

garvbsig  =         garvbsig+(alpout*.5)   ; SEND .2 OF THE SIG TO RVB

          endin

; output to filter, reverb and panning
; iamp      =         p8*.4
; aout      =         a2+a3
; kcf       linseg    0,p3/2,850,p3/2,0        ; THIS CONTROLS THE FILTER FRQ
; kpan      oscil     1,0.1,17                 ; TRIANGLE WITH OFFSET (0-1) CONTROLS PANNING
; alp       butterlp  aout, kcf                ; THREE BRANCHES ARE MIXED & FED THROUGH BUTTERLP
; kenv      linen     iamp,p3*.8,p3,p3*.2      ; THIS IS THE MAIN ENV ON THE OUTPUT

; kenv1   oscil   iamp, p3 * iretrig, 1
; alpout    =         kenv*alp*kenv1

; outs      alpout*kpan,alpout*(1-kpan) ; STEREO OUTS

; garvbsig  =         garvbsig+(alpout*.2)     ; SEND .2 OF THE SIG TO RVB

; endin

; GLOBAL REVERB

          instr     99

a1        reverb2   garvbsig, p4, p5
          outs      a1/5554, a1/5554

garvbsig  =         0

          endin

; GLOBAL DELAY

          instr     98                     ; THIS DELAY IS IN PARALLEL CONFIG

a1        delay     gasig, p4              ; DELAY=1.25
a2        delay     gasig, p4*2            ; DELAY=2.50
          outs      a1/5554, a2/5554

gasig     =         0

          endin

          instr     136
idur      =         p3
iamp      =         ampdb(p4)
ifrq      =         cpspch(p5)
ilfodep   =         p6
ilfofrq   =         p7
ilfofun   =         p8
irat1     =         p9
irat2     =         p10
imsdel    =         p11
kgate     linen     1, .01, idur, .1
klfo      oscil     ilfodep, ilfofrq, ilfofun
krate     line      irat1, idur, irat2
alfo      oscil     imsdel, krate/idur, 19
aplk      pluck     iamp, ifrq+klfo, ifrq, 0, 1
adel4     vdelay    aplk, alfo, imsdel
adel3     vdelay    adel4, alfo, imsdel
adel2     vdelay    adel3, alfo, imsdel
adel1     vdelay    adel2, alfo, imsdel
adel0     vdelay    adel1, alfo, imsdel
amix      =         adel0+adel1+adel2+adel3+adel4
          outs      (amix*kgate)/5554, (amix*kgate)/5554
          endin

          instr     141
idur      =         p3
iamp      =         ampdb(p4)
ifrq      =         cpspch(p5)
ifun      =         p6
iatk      =         p7
irel      =         p8
iatkfun   =         p9
imodpth   =         p10
imodfrq   =         p11
imodfun   =         p12
ipanfrq   =         p13
irvbsnd   =         p14
kenv      envlpx    iamp, iatk, idur, irel, iatkfun, .7, .01
kpan      oscil     .5, ipanfrq, 111
klfo      oscil     imodpth, imodfrq, imodfun
asig      oscil     klfo*kenv, ifrq, ifun
kpanlfo   =         kpan+.5
          outs      (asig*kpanlfo)/5554, (asig*(1-kpanlfo))/5554
garvbsig  =         garvbsig+(asig*irvbsnd)
          endin
</CsInstruments>
<CsScore>
f 1 0 512 9 1 1 0
f 2 0 512 5 4096 512 1
f 3 0 512 9 10 1 0 16 1.5 0 22 2 0 23 1.5 0
f 4 0 512 9 1 1 0
f 8 0 512 5 256 512 1
f 9 0 512 5 1 512 1
f 10 0 512 7 0 50 1 50 .5 300 .5 112 0
f 11 0 2048 10 1
f 13 0 1024 7 0 256 1 256 0 256 -1 256 0
f 14 0 512 7 1 17 1 0 0 495
f 15 0 512 7 0 512 1 0
f 16 0 512 7 1 512 0 0
f 17 0 1024 7 .5 256 1 256 .5 256 0 256 .5
f 18 0 512 5 1 512 256
f 20 0 1024 10 1 0 0 0 .7 .7 .7 .7 .7 .7
f 12 0 4096 10 1
f 21 0 513 7 0 10 1 246 1 10 0 246 0
f 19 0 1024 -8 .1 512 .9 512 .1
f 111 0 4096 10 1
f 211 0 4096 10 1 .5 .333 .25 .2 .166 .142 .125 .111 .1 .09 .083 .076 .071 .066 .062
; f311  0 4097 20   2  1
f 911 0 513 5 .001 128 .8 128 .6 256 1
; f161 0 513 7 0 256 1 256  0
f 171 0 513 7 0 10 1 246 1 10 0 246 0
; f181 0 513 7 0 10  1

; this is for reverb settings
; p1  p2   p3   p4   p5
; instr strt dur rvbtime hfdif
i 99    0    190  12      .2

; this is for the delay line
; p1  p2   p3   p4
; instr strt dur dltime
i 98    0    190  .76

; straight line
;               f.losin   namp|     ring mod__________| noisefrq
; P1  p2   p3         p4   p5   p6   p7   p8   p9
; instr    strt       dur  freq   amp     kfreq1    kfreq2    kamp2     nfrq

i 1 0 40 200 600 7000 122 15 30000 .5
i 1 0 43 100 600 7000 122 20 40000 1

i 2 25 .5 200 6000 300  900 15 6 1
i 2 +  .5 300 6000 <    83  .  . .
i 2 .  .5 400 5000 .    638 .  . .
i 2 .  .5 100 6000 .    210 .  . .
i 2 .  .5 200 6000 .    900 .  . .
i 2 .  .5 300 6000 .    83  .  . .
i 2 .  .5 400 5000 .    638 .  . .
i 2 .  .5 100 6000 900  210 .  . .
i 2 .  .5 200 6000 400  900 .  . .
i 2 .  .5 300 6000 <    83  .  . .
i 2 .  .5 400 5000 .    638 .  . .
i 2 .  .5 100 6000 .    210 .  . .
i 2 .  .5 200 6000 .    900 .  . .
i 2 .  .5 300 6000 .    83  .  . .
i 2 .  .5 400 5000 .    638 .  . .
i 2 .  .5 100 6000 900  210 .  . .
i 2 .  .5 200 6000 0    900 .  . .
i 2 .  .5 300 6000 2000 83  .  . .
i 2 .  .5 400 5000 .    638 .  . .
i 2 .  .5 100 6000 .    210 .  . .
i 2 .  .5 200 6000 .    900 .  . .
i 2 .  .5 300 6000 .    83  .  . .
i 2 .  .5 400 5000 .    638 .  . .
i 2 .  .5 100 6000 900  210 .  . .
i 2 .  .5 200 6000 300  900 .  . .
i 2 .  .5 300 6000 <    83  .  . .
i 2 .  .5 400 5000 .    638 .  . .
i 2 .  .5 100 6000 .    210 .  . .
i 2 .  .5 200 6000 .    900 .  . .
i 2 .  .5 300 6000 .    83  .  . .
i 2 .  .5 400 5000 .    638 .  . .
i 2 .  .5 100 6000 900  210 .  . .
i 2 .  .5 200 6000 400  900 .  . .
i 2 .  .5 300 6000 <    83  .  . .
i 2 .  .5 400 5000 .    638 .  . .
i 2 .  .5 100 6000 .    210 .  . .
i 2 .  .5 200 6000 .    900 .  . .
i 2 .  .5 300 6000 .    83  .  . .
i 2 .  .5 400 5000 .    638 .  . .
i 2 .  .5 100 6000 900  210 .  . .
i 2 .  .5 200 6000 0    900 .  . .
i 2 .  .5 300 6000 2000 83  .  . .
i 2 .  .5 400 5000 .    638 .  . .
i 2 .  .5 100 6000 .    210 .  . .
i 2 .  .5 200 6000 .    900 .  . .
i 2 .  .5 300 6000 .    83  .  . .
i 2 .  .5 400 5000 .    638 .  . .
i 2 .  .5 100 6000 900  210 .  . .
i 2 .  .5 200 6000 300  900 .  . .
i 2 .  .5 300 6000 <    83  .  . .
i 2 .  .5 400 5000 .    638 .  . .
i 2 .  .5 100 6000 .    210 .  . .
i 2 .  .5 200 6000 .    900 .  . .
i 2 .  .5 300 6000 .    83  .  . .
i 2 .  .5 400 5000 .    638 .  . .
i 2 .  .5 100 6000 900  210 .  . .
i 2 .  .5 200 6000 400  900 .  . .
i 2 .  .5 300 6000 <    83  .  . .
i 2 .  .5 400 5000 .    638 .  . .
i 2 .  .5 100 6000 .    210 .  . .
i 2 .  .5 200 6000 .    900 .  . .
i 2 .  .5 300 6000 .    83  .  . .
i 2 .  .5 400 5000 .    638 .  . .
i 2 .  .5 100 6000 900  210 .  . .
i 2 .  .5 200 6000 0    900 .  . .
i 2 .  .5 300 6000 2000 83  .  . .
i 2 .  .5 400 5000 .    638 .  . .
i 2 .  .5 100 6000 .    210 .  . .
i 2 .  .5 200 6000 .    900 .  . .
i 2 .  .5 300 6000 .    83  .  . .
i 2 .  .5 400 5000 .    638 .  . .
i 2 .  .5 100 6000 900  210 .  . .

i 1 40 1   880  3500 60  120 . 440  .5
i 1 +  1.5 1100 5000 500 450 . 1000 .
i 1 .  .5  780  4000 250 700 . 660  .
i 1 .  1   970  2600 385 187 . 345  .
i 1 .  1   880  3500 60  120 . 440  .
i 1 .  1.5 1100 5000 500 450 . 1000 .
i 1 .  .5  780  4000 250 700 . 660  .
i 1 .  1   970  2600 385 187 . 345  .
i 1 .  1   880  3500 60  120 . 440  .
i 1 .  1.5 1100 5000 500 450 . 1000 .
i 1 .  .5  780  4000 250 700 . 660  .
i 1 .  1   970  2600 385 187 . 345  .
i 1 .  1   880  3500 60  120 . 440  .
i 1 .  1.5 1100 5000 500 450 . 1000 .
i 1 .  .5  780  4000 250 700 . 660  .
i 1 .  1   970  2600 385 187 . 345  .
i 1 .  1   880  3500 60  120 . 440  .
i 1 .  1.5 1100 5000 500 450 . 1000 .
i 1 .  .5  780  4000 250 700 . 660  .
i 1 .  1   970  2600 385 187 . 345  .
i 1 .  1   880  3500 60  120 . 440  .
i 1 .  1.5 1100 5000 500 450 . 1000 .
i 1 .  .5  780  4000 250 700 . 660  .
i 1 .  1   970  2600 385 187 . 345  .

i 1 . 2   680  3500 60  120 . 440  .
i 1 . 1.5 880  5000 500 450 . 1000 .
i 1 . .5  780  4000 23  700 . 660  .
i 1 . 1   970  2600 35  187 . 345  .
i 1 . 3   880  3500 60  120 . 440  .
i 1 . 1.5 1100 5000 500 450 . 1000 .
i 1 . .5  780  4000 250 700 . 660  .
i 1 . 3   970  2600 385 187 . 345  .
i 1 . 1   880  3500 60  120 . 440  .
i 1 . 1   1100 5000 500 450 . 1000 .
i 1 . .5  580  4000 250 700 . 660  .
i 1 . 1   370  2600 385 187 . 345  .
i 1 . .5  180  4000 250 700 . 660  .
i 1 . 6   90   2600 385 187 . 345  .
i 1 . 6   40   2600 385 187 . 345  .

; ins strt dur amp frq  lfpdep lfofrq lfofun rat1 rat2 imsdel
i 136 1    16  50  4.09 14     5      12     10   15   1

; ins    strt   dur    amp frq  beans  damp   times  cut 1  cut2    rez  panfrq  rvdsnd

i 12 55 1.5 50 880 5 .89 50 15000 5000 75 1
i 12 +  1.5 .  .   5 .   50 14000 6000 80 1
i 12 .  1.5 45 .   5 .   50 13000 5100 95 .
i 12 .  1.5 30 .   5 .   50 12000 6000 90 .
i 12 .  1.5 20 .   5 .   50 15000 6000 75 .
i 12 .  1.5 5  .   5 .   50 15000 6000 75 .

; ins strt dur amp frq  fn  atk rel atkfun modpth modfrq modfun panfrq rvbsnd
i 141 75   12  40  5.09 211 .5  .5  911    2      3      17     1      .6
</CsScore>
</CsoundSynthesizer>
