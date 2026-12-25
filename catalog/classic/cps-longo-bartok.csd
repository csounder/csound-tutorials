<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; cps-longo-bartok.csd: Bartók Variations
; Ignacio Longo. From The Csound Catalog: Compositions in Csound. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; Composed by Ignacio Longo on 04/18/02
; Variation on Bartok's String Quartet 5, 4 Movement.

garvb     init      0

          instr     1                   ; Created by Ignacio Longo on 03/27/02.

icps      =         p5

          if (icps>440) kgoto a
          if (icps<=440) kgoto b

a:
idur      =         p3
iamp      =         p4
iatk      =         p6
idec      =         p7
iharm1    =         p8
iharm2    =         p9
icut1     =         p10
icut2     =         p11
ireso1    =         p12
ireso2    =         p13
ipan1     =         p14
ipan2     =         p15
irvsnd    =         p16

kamp      linen     iamp, iatk, idur, idec
kharm     line      iharm1, idur, iharm2
kcutoff   line      icut1, idur, icut2
kreso     line      ireso1, idur, ireso2
kpanfrq   line      ipan1, idur, ipan2
kpan      oscil     .5, kpanfrq, 1
kpanlfo   =         kpan+.5
a1        buzz      kamp, icps, kharm, 1
a2        buzz      kamp, icps+1, kharm, 1
a3        buzz      kamp, icps-1, kharm, 1
a4        buzz      kamp, icps*.5, kharm, 1
a5        =         a1+a2+a3+a4
alowp     butterlp  a5, kcutoff
alowp1    butterlp  alowp, kcutoff
abp       butterbp  a1+a4*2, kcutoff, kcutoff*.5
abp1      butterbp  abp, kcutoff, kcutoff*.5
amix      =         alowp1+(abp1*kreso)
abal      balance   amix, a5
          outs      (kpanlfo*abal)/48907, ((1-kpanlfo)*abal)/48907
garvb     =         garvb+(abal*irvsnd)

          kgoto contin

b:
idur      =         p3
iamp      =         p4
iatk      =         p6
idec      =         p7
icut1     =         p8
icut2     =         p9
ireso1    =         p10
ireso2    =         p11
ipan1     =         p12
ipan2     =         p13
idepth1   =         p14
idepth2   =         p15
irate1    =         p16
irate2    =         p17
irvsnd    =         p18

kamp      linen     iamp, iatk, idur, idec
kcutoff   line      icut1, idur, icut2
kreso     line      ireso1, idur, ireso2
kpanfrq   line      ipan1, idur, ipan2
kdepth    line      idepth1, idur, idepth2
krate     line      irate1, idur, irate2
k1        randh     kdepth, krate
klfo      oscil     kdepth*.5, krate*.5, 1
kpan      oscil     .5, kpanfrq*0.6, 1
kpanlfo   =         kpan+.5
a1        vco       kamp, icps*2, 2, 0.7, 1, 1/480
a2        foscil    kamp, icps*2+10, 1, 2, kdepth+krate, 1
a3        =         a2+a1
a4        butterlp  a3, kcutoff + k1
a5        rezzy     a4, kcutoff + k1, kreso
a6        rezzy     a5, kcutoff + k1, kreso
abal      balance   a6, a3
          outs      (abal*kpanlfo)/48907, (abal*(1-kpanlfo))/48907
garvb     =         garvb+(abal*irvsnd)

          kgoto contin

contin:
          endin

          instr     2                   ; Modified instrument from Etude 1.
idur      =         p3
iamp      =         p4
icps      =         p5
idens1    =         p6
idens2    =         p7
idens3    =         p8
iampoff1  =         p9
iampoff2  =         p10
ilfoamp   =         p11
ilfofreq1 =         p12
ilfofreq2 =         p13
ilfofn    =         p14
ipanfreq  =         p15
irvbsnd   =         p16
irvt      =         p17
iloopt    =         p18
iatk      =         p19
irel      =         p20
kgdens    linseg    idens1, idur/3, idens2, idur/3, idens3
kampoff   line      iampoff1, idur, iampoff2
klfofrq   line      ilfofreq1, idur, ilfofreq2
klfo      oscil     ilfoamp, klfofrq, ilfofn
kpan      oscil     .5, ipanfreq, 1
kpanlfo   =         kpan+.5
a1        grain     iamp, icps, kgdens, kampoff, klfo, 0.05, 1, 17, 0.7
kcbenv    linen     iamp, iatk, idur, irel
acomb     comb      a1, irvt, iloopt, 0
acomb1    comb      acomb, irvt*0.3, iloopt*.5134, 0
          outs      (acomb1*kpanlfo*kcbenv)/48907, (acomb1*kcbenv*(1-kpanlfo))/48907
garvb     =         garvb+(acomb1*irvbsnd*kcbenv)
          endin

          instr     3                   ; Created by Ignacio Longo on 04/16/02.
idur      =         p3
iamp      =         p4
icps1     =         p5
icps2     =         p6
iatk      =         p7
idec      =         p8
irvsnd    =         p9
ipancps   =         p10
kamp      linen     iamp, iatk, idur, idec
kcps      line      icps1, idur, icps2
kpan      oscil     .5, ipancps, 1
kpanlfo   =         kpan+.5
a1        oscil     kamp, kcps*.5, 1
a2        pluck     kamp, kcps, icps2+1, 3, 1
a3        pluck     kamp, kcps, icps2-1, 3, 1
a4        pluck     kamp, kcps, icps2, 3, 1
amix      =         a2+a3+a4
klfo      oscil     kamp, kcps/idur, 1
adel1     comb      amix, .1, .01
adel2     comb      adel1, .1, .01
adel3     comb      adel2, .1, .01
adel4     comb      adel3, .1, .01
amix1     =         adel1+adel2+adel3+adel4
abal      balance   amix1, amix
amix2     =         abal+a1*.2+amix
          outs      (amix2*kpanlfo)/48907, (amix2*(1-kpanlfo))/48907
garvb     =         garvb+(amix2+irvsnd)
          endin

          instr     4                   ; Created by Ignacio Longo on 03/27/02.

idur      =         p3
iamp      =         p4
kdirect   =         p5
imethod   =         p6
ifn       =         p7
ilforate1 =         p8
ilforate2 =         p9
iampatfn  =         p10
iharmatfn =         p11
ibpatfn   =         p12
irvsnd    =         p13

klforate  line      ilforate1, idur, ilforate2

          if (imethod == 0) kgoto direct
          if (imethod == 1) kgoto lfo
          if (imethod == 2) kgoto random

klforate  line      ilforate1, idur, ilforate2

direct:
kpitch    table     kdirect, ifn
          kgoto contin

lfo:
kindex    phasor    klforate/idur
kpitch    table     kindex*8, ifn
          kgoto contin

random:
kindex    randh     int(7), klforate
kpitch    table     abs(kindex), ifn
          kgoto contin

contin:
kamp      envlpx    iamp, idur, idur, 1, iampatfn, 1, 1
kmindex   envlpx    iamp, idur, idur, 1, iharmatfn, 1, 1
kbpfreq   envlpx    iamp, idur, idur, 1, ibpatfn, 1, 1
klforate  line      ilforate1, idur, ilforate2
a1        foscil    kamp, kpitch, 1, 2, kmindex*.002, 1
a2        butterbp  a1, kbpfreq, kbpfreq*.4
a3        linen     a2, 0.1, idur, .25  ; to avoid pop effect at the end of every note
          outs      a3/48907, a3/48907
garvb     =         garvb+(a3*irvsnd)
          endin

          instr     109
idur      =         p3
irvtime   =         p4
ihiat     =         p5
arvb      nreverb   garvb, irvtime, ihiat
          outs      arvb/48907, arvb/48907
garvb     =         0
          endin
</CsInstruments>
<CsScore>
; Composed by Ignacio Longo on 04/18/02
; Variation on Bartok's String Quartet 5, 4 Movement.

f 1 0 8192 10 1
f 2 0 4096 7 0 1024 1 2048 -1 1024 0
f 3 0 1024 7 1 512 1 0 -1 512 -1
f 4 0 8 -2 314 330 366 391 440 391 366 330
f 5 0 8 -2 157 165 183 195.5 220 195.5 183 165
f 6 0 8 -2 440 460 440 460 440 460 440 460
f 7 0 8 -2 440 460 430 470 410 490 360 540
f 8 0 512 7 1 1 87 0.93 41 0.14 54 0.6 65 0.1 118 0.45 77 0.64 70 0.001
f 9 0 512 7 0.001 242 1 270 0.01
f 10 0 512 7 1 512 0.01
f 11 0 512 7 0.12 512 1
f 12 0 512 5 1 87 0.63 142 0.19 201 1 82 0.91
f 13 0 512 5 0.01 442 0.84 70 0.01
f 14 0 512 7 0.01 169 0.6 159 0.05 184 0.75
f 15 0 512 5 0.56 206 0.88 242 0.25 64 0.98
f 16 0 512 7 0.01 16 1 487 1 9 0.001
f 17 0 4097 20 2 1

; REVERB
; Inst Start Duration RevTime Hiatn
i 109  0     60       2       .7

; INSTR 1A
; inst Start Dur Amp Freq   Atk Decay Harm1 Harm2 Cut1 Cut2 Reso1 Reso2 PanFreq1 PanFreq2 RevSnd
i 1    21.7  .2  200 782    .01 0.01  10    50    1000 1000 10    100   9        6        2
i 1    21.9  2   200 968    .01 0.3   10    50    1000 100  10    100   10       6        4
i 1    23.9  1   200 782    .01 0.1   10    50    1000 500  10    100   12       6        2
i 1    30    .2  200 782    .01 0.01  10    50    1000 1000 10    100   9        6        2
i 1    28.2  2   200 968    .01 0.3   10    50    1000 100  10    100   10       6        4
i 1    30.2  2   200 1064.8 .9  0.8   10    5     1000 100  10    100   2        10       6

; INSTR 1B
; inst Start Dur Amp  Freq  Atk Decay Cut1 Cut2 Reso1 Reso2 PanFreq1 PanFreq2 Depth1 Depth2 Rate1 Rate2 RevSnd
i 1    1.1   9   5000 420   2   6     500  950  30    20    .6       .6       10     40     .1
    1.5   .2
i 1    21.7  .2  1000 195.5 .1  .1    500  500  30    50    .6       .9       10     30     .1
    1.5   .05
i 1    21.9  2   4000 242   .1  .3    550  900  30    80    .6       .9       10     80     .1    9
    .08
i 1    23.9  1   2000 195.5 .3  .1    500  500  30    50    .6       .9       10     30     .1
    1.5   .05
i 1    28    .2  1000 195.5 .1  .1    500  500  30    60    .6       .9       10     30     .1
    1.5   .05
i 1    28.2  2   3000 242   .1  .3    550  1900 30    80    .6       1.2      10     80     .1    5
    .12
i 1    30.2  2   4000 400   .3  .8    500  200  30    50    .6       6        10     90     .1    3
    .2
i 1    31.9  2   4000 400   .3  .8    800  1100 30    50    .6       6        10     80     .1    3
    .2
i 1    33    7   300  400   2   2     800  1000 30    90    2        6        10     100    1     7
    .3
i 1    41.2  8   300  420   1   1     800  700  30    50    3        8        10     90     .1    6
    .2
i 1    46.2  7   800  400   1   2     500  1000 30    80    1        9        10     90     .1    9
    .2

; INSTR 2
; inst Start Dur Amp Freq Dens1 Dens2 Dens3 Ampoff1 Ampoff2 LfoAmp LfoFeq1 LfoFreq2 Lfofn PanFreq Revsnd Gain Looptime Attack Release
i 2    0     .2  100 300  70    30    70    200     200     300    4       4        1     2
    0.03   5    0.1      .01    .01
i 2    .1    .2  .   .    .     .     .     .       .       .      .       .        .     4
    0.03   5    0.1      .      .
i 2    .2    .2  .   .    .     .     .     .       .       .      .       .        .     2
    0.03   5    0.1      .      .
i 2    .3    .2  .   .    .     .     .     .       .       .      .       .        .     4
    0.13   5    0.1      .      .
i 2    .4    .2  .   .    .     .     .     .       .       .      .       .        .     2
    0.03   5    0.1      .      .
i 2    .5    .2  .   .    .     .     .     .       .       .      .       .        .     4
    0.03   5    0.1      .      .
i 2    .6    .2  .   .    .     .     .     .       .       .      .       .        .     2
    0.15   2    0.1      .      .
i 2    16    .2  60  .    .     .     .     .       .       .      .       .        .     2
    0.03   5    0.1      .      .
i 2    16.1  .2  <   .    .     .     .     .       .       .      .       .        .     4
    0.03   5    0.1      .      .
i 2    16.2  .2  .   .    .     .     .     .       .       .      .       .        .     2
    0.03   5    0.1      .      .
i 2    16.3  .2  10  .    .     .     .     .       .       .      .       .        .     4
    0.13   5    0.1      .      .
i 2    16.4  .2  <   .    .     .     .     .       .       .      .       .        .     2
    0.03   5    0.1      .      .
i 2    16.5  .2  .   .    .     .     .     .       .       .      .       .        .     4
    0.03   5    0.1      .      .
i 2    16.6  .2  60  .    .     .     .     .       .       .      .       .        .     2
    0.15   2    0.1      .      .
i 2    23    .2  60  .    .     .     .     .       .       .      .       .        .     2
    0.03   5    0.1      .      .
i 2    23.1  .2  <   .    .     .     .     .       .       .      .       .        .     4
    0.03   5    0.1      .      .
i 2    23.2  .2  .   .    .     .     .     .       .       .      .       .        .     2
    0.03   5    0.1      .      .
i 2    23.3  .2  10  .    .     .     .     .       .       .      .       .        .     4
    0.13   5    0.1      .      .
i 2    23.4  .2  <   .    .     .     .     .       .       .      .       .        .     2
    0.03   5    0.1      .      .
i 2    23.5  .2  .   .    .     .     .     .       .       .      .       .        .     4
    0.03   5    0.1      .      .
i 2    23.6  .2  60  .    .     .     .     .       .       .      .       .        .     2
    0.15   2    0.1      .      .
i 2    31    .2  60  .    .     .     .     .       .       .      .       .        .     2
    0.03   5    0.1      .      .
i 2    31.1  .2  <   .    .     .     .     .       .       .      .       .        .     4
    0.03   5    0.1      .      .
i 2    31.2  .2  .   .    .     .     .     .       .       .      .       .        .     2
    0.03   5    0.1      .      .
i 2    31.3  .2  10  .    .     .     .     .       .       .      .       .        .     4
    0.13   5    0.1      .      .
i 2    31.4  .2  <   .    .     .     .     .       .       .      .       .        .     2
    0.03   5    0.1      .      .
i 2    31.5  .2  .   .    .     .     .     .       .       .      .       .        .     4
    0.03   5    0.1      .      .
i 2    31.6  .2  60  .    .     .     .     .       .       .      .       .        .     2
    0.15   2    0.1      .      .
i 2    31.8  18  3   1200 2     40    30    .       400     .      .       11       12    6
    0.1    3    0.07     2      8
i 2    39    .2  35  300  70    30    70    .       200     .      .       4        1     2
    0.03   5    0.1      .01    .01
i 2    39.1  .2  <   .    .     .     .     .       .       .      .       .        .     4
    0.03   5    0.1      .      .
i 2    39.2  .2  .   .    .     .     .     .       .       .      .       .        .     2
    0.03   5    0.1      .      .
i 2    39.3  .2  10  .    .     .     .     .       .       .      .       .        .     4
    0.13   5    0.1      .      .
i 2    39.4  .2  <   .    .     .     .     .       .       .      .       .        .     2
    0.03   5    0.1      .      .
i 2    39.5  .2  .   .    .     .     .     .       .       .      .       .        .     4
    0.03   5    0.1      .      .
i 2    39.6  .2  35  .    .     .     .     .       .       .      .       .        .     2
    0.15   2    0.1      .      .
i 2    43    .2  35  300  70    30    70    .       200     .      .       4        1     2
    0.03   5    0.1      .01    .01
i 2    43.1  .2  <   .    .     .     .     .       .       .      .       .        .     4
    0.03   5    0.1      .      .
i 2    43.2  .2  .   .    .     .     .     .       .       .      .       .        .     2
    0.03   5    0.1      .      .
i 2    43.3  .2  10  .    .     .     .     .       .       .      .       .        .     4
    0.13   5    0.1      .      .
i 2    43.4  .2  <   .    .     .     .     .       .       .      .       .        .     2
    0.03   5    0.1      .      .
i 2    43.5  .2  .   .    .     .     .     .       .       .      .       .        .     4
    0.03   5    0.1      .      .
i 2    43.6  .2  35  .    .     .     .     .       .       .      .       .        .     2
    0.15   2    0.1      .      .
i 2    46    .2  35  300  70    30    70    .       200     .      .       4        1     2
    0.03   5    0.1      .01    .01
i 2    46.1  .2  <   .    .     .     .     .       .       .      .       .        .     4
    0.03   5    0.1      .      .
i 2    46.2  .2  .   .    .     .     .     .       .       .      .       .        .     2
    0.03   5    0.1      .      .
i 2    46.3  .2  10  .    .     .     .     .       .       .      .       .        .     4
    0.13   5    0.1      .      .
i 2    46.4  .2  <   .    .     .     .     .       .       .      .       .        .     2
    0.03   5    0.1      .      .
i 2    46.5  .2  .   .    .     .     .     .       .       .      .       .        .     4
    0.03   5    0.1      .      .
i 2    46.6  .2  35  .    .     .     .     .       .       .      .       .        .     2
    0.15   2    0.1      .      .
i 2    48    .2  37  300  70    30    70    .       200     .      .       4        1     2
    0.03   5    0.1      .01    .01
i 2    48.1  .2  <   .    .     .     .     .       .       .      .       .        .     4
    0.03   5    0.1      .      .
i 2    48.2  .2  .   .    .     .     .     .       .       .      .       .        .     2
    0.03   5    0.1      .      .
i 2    48.3  .2  10  .    .     .     .     .       .       .      .       .        .     4
    0.13   5    0.1      .      .
i 2    48.4  .2  <   .    .     .     .     .       .       .      .       .        .     2
    0.03   5    0.1      .      .
i 2    48.5  .2  .   .    .     .     .     .       .       .      .       .        .     4
    0.03   5    0.1      .      .
i 2    48.6  .2  37  .    .     .     .     .       .       .      .       .        .     2
    0.15   2    0.1      .      .
i 2    49    .2  40  300  70    30    70    .       200     .      .       4        1     2
    0.03   5    0.1      .01    .01
i 2    49.1  .2  <   .    .     .     .     .       .       .      .       .        .     4
    0.03   5    0.1      .      .
i 2    49.2  .2  .   .    .     .     .     .       .       .      .       .        .     2
    0.03   5    0.1      .      .
i 2    49.3  .2  10  .    .     .     .     .       .       .      .       .        .     4
    0.13   5    0.1      .      .
i 2    49.4  .2  <   .    .     .     .     .       .       .      .       .        .     2
    0.03   5    0.1      .      .
i 2    49.5  .2  .   .    .     .     .     .       .       .      .       .        .     4
    0.03   5    0.1      .      .
i 2    49.6  .2  40  .    .     .     .     .       .       .      .       .        .     2
    0.15   2    0.1      .      .
i 2    56.2  .2  40  300  70    30    70    .       200     .      .       4        1     2
    0.03   5    0.1      .01    .01
i 2    56.3  .2  <   .    .     .     .     .       .       .      .       .        .     4
    0.03   5    0.1      .      .
i 2    56.4  .2  .   .    .     .     .     .       .       .      .       .        .     2
    0.03   5    0.1      .      .
i 2    56.5  .2  10  .    .     .     .     .       .       .      .       .        .     4
    0.13   5    0.1      .      .
i 2    56.6  .2  <   .    .     .     .     .       .       .      .       .        .     2
    0.03   5    0.1      .      .
i 2    56.7  .2  .   .    .     .     .     .       .       .      .       .        .     4
    0.03   5    0.1      .      .
i 2    56.8  .2  40  .    .     .     .     .       .       .      .       .        .     2
    0.15   2    0.1      .      .
i 2    56.9  .2  40  300  70    30    70    .       200     .      .       4        1     2
    0.03   5    0.1      .01    .01
i 2    57    .2  <   .    .     .     .     .       .       .      .       .        .     4
    0.03   5    0.1      .      .
i 2    57.1  .2  .   .    .     .     .     .       .       .      .       .        .     2
    0.03   5    0.1      .      .
i 2    57.2  .2  10  .    .     .     .     .       .       .      .       .        .     4
    0.13   5    0.1      .      .
i 2    57.3  .2  <   .    .     .     .     .       .       .      .       .        .     2
    0.03   5    0.1      .      .
i 2    57.4  .2  .   .    .     .     .     .       .       .      .       .        .     4
    0.03   5    0.1      .      .
i 2    57.5  .2  40  .    .     .     .     .       .       .      .       .        .     2
    0.15   2    0.1      .      .

; INSTR 3
; inst Start Dur Amp Freq1 Freq2 Atk Dec RevSnd PanFreq
i 3    7.2   4   60  80    270   .1  2   .4     .5
i 3    13    4   50  200   270   .1  2   .4     2
i 3    18    4   10  300   70    .1  2   .4     .2
i 3    37    13  40  70    120   .1  .1  5      4
i 3    54.2  3   15  70    120   .1  .5  7      4

; INSTR 4
; inst Start Dur Amp  Direct Method Fn LfoR1 LfoR2 AmpAtfn MIndexAtfn BpAtfn RevSnd
i 4    10    3   1000 0      1      6  1     5     9       9          15     0.15
i 4    14    3   1500 0      1      6  .     7     14      14         15     0.2
i 4    20    4   1000 0      1      7  .     4     15      15         12     0.2
i 4    25.5  1   1700 0      1      4  .     1     15      9          12     0.2
i 4    26.5  .5  1200 0      0      4  .     1     16      9          16     0.2
i 4    27    1   1700 0      1      5  .     1     9       12         15     0.2
i 4    32    3   2000 0      1      6  .     5     9       9          15     0.2
i 4    34    1   1700 0      1      4  .     1     9       12         16     0.2
i 4    34.5  2   1000 0      1      6  .     5     9       9          15     0.15
i 4    35    1   1700 0      1      5  .     1     9       12         15     0.1
i 4    36    1   1700 0      1      4  <     <     9       12         15     <
i 4    37    1   1700 0      1      5  .     .     12      12         9      .
i 4    +     .   2100 0      1      4  .     .     9       9          15     .
i 4    +     .   2000 0      1      5  .     .     15      9          15     .
i 4    +     .   1900 0      1      4  .     .     9       12         9      .
i 4    +     .   2000 0      1      5  .     .     9       12         15     .
i 4    +     .   2000 0      1      4  .     .     12      9          16     .
i 4    +     .   2300 0      1      5  .     .     9       16         15     .
i 4    +     .   2200 0      1      4  .     .     9       9          9      .
i 4    +     .   2000 0      1      5  .     .     9       9          15     0.4
i 4    +     .   2300 0      1      4  .     .     12      16         14     <
i 4    +     .   2100 0      1      5  .     .     9       9          15     .
i 4    +     .   2000 0      1      4  .     .     16      16         9      .
i 4    +     .   2000 0      1      5  .     .     9       9          15     .
i 4    50    1   2000 0      1      5  3     3.2   16      9          15     0.3
i 4    51    3   3700 0      1      4  1     1     9       12         16     0.3
i 4    38.5  2   2600 0      1      6  1     5     16      9          15     0.3
i 4    36.5  2   2000 0      1      7  1     3     12      9          16     0.3
i 4    40.5  2   2500 0      2      6  1     5     9       9          15     0.3
i 4    54.2  3   3900 0      1      6  2     5     9       9          15     0.15
</CsScore>
</CsoundSynthesizer>
