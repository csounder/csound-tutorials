<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; cps-park-forest.csd: Fragments of Forest
; Joo Won Park. From The Csound Catalog: Compositions in Csound. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; Fragments Of Forest
; FOF Etude
; Composed by  JooWon Park

garvb     init      0

          instr     1                                        ; FOF rise and fall
idur      =         p3
iamp      =         ampdb(p4)
ifreq     =         p5
ipeak     =         p6
iocta     =         p7
iform     =         p8
iformx    =         p9
ipan      =         p10
irvbsnd   =         p11
kenv      linseg    0, idur*.2, 1, idur*.8, 1, idur*.2, 0    ; ovrall amp
kenv2     linseg    .5, idur*0.2, ipeak, idur*0.8, 0
kocta     line      1, idur, iocta                           ; octave change
kform     line      iform, idur, iformx                      ; formant sweep
; FOF amp, fund,form,    oct,  band,  ris,   dur,dec, iolaps,ifna,ifnb,idur
asig      fof       iamp*kenv, ifreq*kenv2, kform, kocta, 0, .003, .017, .007, 200, 1, 2, idur
garvb     =         garvb+(asig*irvbsnd)
          outs ((asig*ipan)/13107)*0.531, ((asig*(1-ipan))/13107)*0.531
; display  kenv2, idur
          endin

          instr     10                                       ; FOF w/o rise and fall
idur      =         p3
iamp      =         ampdb(p4)
ifreq     =         p5
iocta     =         p6
iform     =         p7
iformx    =         p8
ipan      =         p9
irvbsnd   =         p10
kenv      linseg    0, idur*.2, 1, idur*.8, 1, idur*.2, 0    ; ovrall amp
kocta     line      0, idur, iocta                           ; octave change
kform     line      iform, idur, iformx                      ; formant sweep
; FOF amp, fund,form,    oct,  band,  ris,   dur,dec, iolaps,ifna,ifnb,idur
asig      fof       iamp*kenv, ifreq, kform, kocta, 0, .003, .017, .007, 200, 1, 2, idur
garvb     =         garvb+(asig*irvbsnd)
          outs ((asig*ipan)/13107)*0.531, ((asig*(1-ipan))/13107)*0.531
          endin

          instr     11                                       ; FOF random
idur      =         p3
iamp      =         ampdb(p4)
ifreq     =         p5
ifreqx    =         p6
irand     =         p7
irvbsnd   =         p8
kenv      linseg    0, idur*.2, 1, idur*.7, .85, idur*.1, 0  ; ovrall amp
krand     randi     irand, 10, 0, 0, irand/4                 ; random formant
afund     expseg    ifreq, idur*.7, ifreqx, idur*.3, ifreq*.85 ; freq shift
; FOF amp,     fund,  form,  oct, band,  ris,dur,dec, iolaps,ifna,ifnb,idur
asig      fof       iamp*kenv, afund, krand*kenv, 0, 0, .003, .017, .007, 200, 1, 2, idur
kpan      randi     1, 4, 0, 0, 1
garvb     =         garvb+(asig*irvbsnd)
          outs ((asig*kpan)/13107)*0.531, ((asig*(1-kpan))/13107)*0.531

          endin

          instr     199                                      ; reverb
idur      =         p3
irvbtim   =         p4
ihiatn    =         p5
arvb      nreverb   garvb, irvbtim, ihiatn
          outs      (arvb/13107)*0.531, (arvb/13107)*0.531
garvb     =         0
          endin
</CsInstruments>
<CsScore>
; Fragments Of Forest
; FOF Etude
;          - Composed by  JooWon Park

; note value MACRO

f 1 0 4097 10 1
f 2 0 1025 5 0.0001 1025 1

; a 0 0 80
; inst st  dur dB Freq octa Form formx pan rvb
i 10   0   20  75 20   4    300  700   .4  .2  ; ambient1
i 10   32  20  72 30   5    700  300   0.5 .2
i 10   70  15  74 20   5    1200 300   0.8 .1
i 10   65  30  74 20   5    500  100   0.5 .1
i 10   90  17  72 10   3    400  1000  0.8 .2
i 10   120 10  50 30   5    1500 500   0.5 .3
i 10   130 25  50 30   5    1500 500   0.5 .3

; inst st  dur dB Freq peak octa Form formx pan rvb
i 1    15  20  75 4    5    0.4  500  1200  0.6 0.2  ; ambient2
i 1    63  15  73 5    3    3    300  1200  0.2 0.1
i 1    70  15  73 3    10   4    1200 200   0.3 0.1
i 1    86  18  72 10   0.4  3    1200 500   0.2 0.2
i 1    104 20  70 14   10   5    800  1600  0.8 0.3
i 1    127 25  70 10   25   8    800  1600  0.7 0.3
i 1    130 14  73 50   1.1  5    30   50    0   0.3

; inst st    dur dB Freq peak octa Form formx pan rvb
i 1    2     1   58 550  1.5  2    300  600   0   0.2  ; creature1
i 1    4     1   58 550  4    3    300  1000  1   0.3
i 1    4.5   1   58 550  1.5  2    300  600   0.7 0.2
i 1    6.5   1   58 550  4    3    300  1500  0.3 0.3
i 1    10    1   62 550  4    2    600  300   0.6 0.1
i 1    11.25 1   65 550  2    3    300  1500  0.2 0.2
i 1    60    1   55 550  3    4    300  1500  0.2 0.4
i 1    87    1   53 550  4    2    500  700   0.6 0.1
i 1    89    1   50 550  5    3    300  800   0.4 0.2
i 1    98    1   53 550  4    2    300  600   1   0.1
i 1    100   1   50 550  5    3    300  1000  0   0.15
i 1    113   1   64 550  1.5  2    300  600   0   0.2
i 1    115   1   64 550  4    3    300  1000  1   0.3
i 1    117   1   64 550  1.5  2    300  600   0.7 0.2
i 1    120   1   64 550  4    3    300  1500  0.3 0.3
i 1    125.5 1   58 550  4    3    300  1500  0.3 0.3
i 1    129   1   62 550  4    2    600  300   0.6 0.1
i 1    130   1   65 550  2    3    300  1500  0.2 0.2
i 1    138   1   58 550  4    3    300  1000  1   0.3
i 1    140   1   58 550  1.5  2    300  600   0.7 0.2
i 1    143   1   53 550  4    2    500  700   0.6 0.1
i 1    150   1   50 550  5    3    300  800   0.4 0.2
i 1    154   1   48 550  4    2    300  600   0.1 0.6

;  inst  st dur dB  Freq   peak octa  Form formx pan  rvb

i 1 20 .3 55 250 4   4 300 300 0.4 0.07  ; creature2
i . +  .  <  .   <   < .   .   <   <
i . .  .  .  .   .   < .   .   <   .
i . .  .  .  .   .   < .   .   <   .
i . .  .  .  .   .   < .   .   <   .
i . .  .  .  .   .   < .   .   <   .
i . .  .  65 .   .   < .   .   <   .
i . .  .  <  .   .   < .   .   <   .
i . .  .  .  .   .   < .   .   <   .
i . .  .  .  .   .   < .   .   <   .
i . .  .  .  .   .   < .   .   <   .
i . .  .  40 .   8.5 1 .   .   0.9 0.2

i 1 24 .3 55 150 4   4 400 400 0.4 0.07
i . +  .  <  .   <   < .   .   <   <
i . .  .  .  .   .   < .   .   <   .
i . .  .  .  .   .   < .   .   <   .
i . .  .  .  .   .   < .   .   <   .
i . .  .  .  .   .   < .   .   <   .
i . .  .  65 .   .   < .   .   <   .
i . .  .  <  .   .   < .   .   <   .
i . .  .  .  .   .   < .   .   <   .
i . .  .  .  .   .   < .   .   <   .
i . .  .  .  .   .   < .   .   <   .
i . .  .  40 .   8.5 1 .   .   0.9 0.2

i 1 27 .3 55 250 4   4 300 300 0.9 0.07
i . +  .  <  .   <   < .   .   <   <
i . .  .  .  .   .   < .   .   <   .
i . .  .  .  .   .   < .   .   <   .
i . .  .  .  .   .   < .   .   <   .
i . .  .  .  .   .   < .   .   <   .
i . .  .  .  .   .   < .   .   <   .
i . .  .  .  .   .   < .   .   <   .
i . .  .  65 .   .   < .   .   <   .
i . .  .  <  .   .   < .   .   <   .
i . .  .  .  .   .   < .   .   <   .
i . .  .  .  .   .   < .   .   <   .
i . .  .  .  .   .   < .   .   <   .
i . .  .  .  .   .   < .   .   <   .
i . .  .  .  .   .   < .   .   <   .
i . .  .  40 .   8.5 1 .   .   0.2 0.2

i 1 83 .3 60 350 4   4 300 600 0.9 0.1
i . +  .  <  .   <   < .   .   <   <
i . .  .  .  .   .   < .   .   <   .
i . .  .  .  .   .   < .   .   <   .
i . .  .  .  .   .   < .   .   <   .
i . .  .  .  .   .   < .   .   <   .
i . .  .  .  .   .   < .   .   <   .
i . .  .  .  .   .   < .   .   <   .
i . .  .  73 .   .   < .   .   <   .
i . .  .  <  .   .   < .   .   <   .
i . .  .  .  .   .   < .   .   <   .
i . .  .  .  .   .   < .   .   <   .
i . .  .  .  .   .   < .   .   <   .
i . .  .  .  .   .   < .   .   <   .
i . .  .  .  .   .   < .   .   <   .
i . .  .  53 .   8.5 1 .   .   0.2 0.2

i 1 105 .3 55 150 4   4 400 400 0.4 0.07
i . +   .  <  .   <   < .   .   <   <
i . .   .  .  .   .   < .   .   <   .
i . .   .  .  .   .   < .   .   <   .
i . .   .  .  .   .   < .   .   <   .
i . .   .  .  .   .   < .   .   <   .
i . .   .  65 .   .   < .   .   <   .
i . .   .  <  .   .   < .   .   <   .
i . .   .  .  .   .   < .   .   <   .
i . .   .  .  .   .   < .   .   <   .
i . .   .  .  .   .   < .   .   <   .
i . .   .  40 .   8.5 1 .   .   0.9 0.2

i 1 120 .3 62 250 4   4 300 300 0.4 0.07
i . +   .  <  .   <   < .   .   <   <
i . .   .  .  .   .   < .   .   <   .
i . .   .  .  .   .   < .   .   <   .
i . .   .  .  .   .   < .   .   <   .
i . .   .  .  .   .   < .   .   <   .
i . .   .  71 .   .   < .   .   <   .
i . .   .  <  .   .   < .   .   <   .
i . .   .  .  .   .   < .   .   <   .
i . .   .  .  .   .   < .   .   <   .
i . .   .  .  .   .   < .   .   <   .
i . .   .  52 .   8.5 1 .   .   0.9 0.2

i 1 124 .3 60 150 4  4 300 300 0.2 0.1
i . +   .  <  .   <  < .   .   <   <
i . .   .  .  .   .  < .   .   <   .
i . .   .  .  .   .  < .   .   <   .
i . .   .  .  .   .  < .   .   <   .
i . .   .  .  .   .  < .   .   <   .
i . .   .  .  .   .  < .   .   <   .
i . .   .  .  .   .  < .   .   <   .
i . .   .  73 .   .  < .   .   <   .
i . .   .  <  .   .  < .   .   <   .
i . .   .  .  .   .  < .   .   <   .
i . .   .  .  .   .  < .   .   <   .
i . .   .  .  .   .  < .   .   <   .
i . .   .  .  .   .  < .   .   <   .
i . .   .  .  .   .  < .   .   <   .
i . .   .  53 .   10 1 .   .   0.9 0.2

i 1 130 .3 60 150 4   4 300 200 0.2 0.1
i . +   .  <  .   <   < .   .   <   <
i . .   .  .  .   .   < .   .   <   .
i . .   .  .  .   .   < .   .   <   .
i . .   .  .  .   .   < .   .   <   .
i . .   .  .  .   .   < .   .   <   .
i . .   .  .  .   .   < .   .   <   .
i . .   .  .  .   .   < .   .   <   .
i . .   .  73 .   .   < .   .   <   .
i . .   .  <  .   .   < .   .   <   .
i . .   .  .  .   .   < .   .   <   .
i . .   .  .  .   .   < .   .   <   .
i . .   .  .  .   .   < .   .   <   .
i . .   .  .  .   .   < .   .   <   .
i . .   .  .  .   .   < .   .   <   .
i . .   .  53 .   7.5 1 .   .   0.9 0.2

; ins st  dur amp ifreq ifreqx irand irvb
i 11  35  10  62  10    550    800   .1  ; random voices
i 11  40  8   62  500   100    500   .1
i 11  84  7   50  10    100    400   .7
i 11  103 5   55  20    300    600   .5
i 11  122 10  60  20    250    1000  .5
i 11  128 10  65  20    250    300   .4
i 11  130 10  65  40    950    900   .1

; inst st dur dB Freq octa Form formx pan rvb
i 10   45 12  65 150  3    300  200   .5  .2  ; tone
i 10   49 12  68 250  5    300  200   .2  .2
i 10   53 19  72 350  7    300  200   .8

i 10 65 14 65 250 5 300 200 .2 .2
i 10 69 14 68 350 6 300 200 .8 .2
i 10 73 19 72 150 7 300 500 .5 .2

i 10 88 14 65 150 4 300 200  .5 .2
i 10 92 14 68 250 5 300 200  .2 .2
i 10 96 19 73 350 7 300 1000 .8 .2

i 10 108   2  70 250 4 300 50  .5 .15
i .  109   .  .  350 . .   .   .7 .
i .  110   .  .  150 . .   .   .3 .
i .  111   1  74 250 . .   .   .5 .
i .  111.5 .  76 350 . .   .   .8 .12
i .  112   3  77 150 . .   .   .2 .1
i .  112.5 14 78 250 4 .   50  .6 .1
i .  113   16 80 150 7 .   600 .4 .2

i . 126    28 70 250 9 200 50   .5 .2
i . 126.02 28 68 350 8 300 500  .2 .25
i . 126.04 28 74 150 6 500 1000 .8 .3

; instr st end t hiattn
i 199   0  170  4 1  ; reverb
e
</CsScore>
</CsoundSynthesizer>
