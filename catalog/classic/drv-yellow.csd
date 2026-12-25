<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; drv-yellow.csd: Yellow
; Unknown author. From The Csound Catalog: The External Drive: One Last Pass. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; instr 1, 2, and 4: kpan allows for placement of a sound anywhere in the stero field. It uses line to move the sound around. P8 defines the starting point, P10 the ending point, and P9 the time it takes to get there. P8 and P10 use values between 0 and 1. kamp controls amplitude, kcps controls frequency. Line goes in a straight line from the first parameter to the third in the time specified by the second. As an example, for note 0, kamp goes from 2300 to 50 amplitude in 20 seconds while kcps goes from 8000 to 200 in frequency, both in 24 seconds. P4 is the starting amplitude and p5 the ending amplitude. P6 is the starting frequency and p7 the ending frequency.
          instr     1
kpan      line      p8, p9, p10
kamp      line      p4, p3, p5
kcps      line      p6, p3, p7
a1        oscil     kamp, kcps, 1
          outs      (a1*kpan)/12136, (a1*(1-kpan))/12136
          endin

          instr     2
kpan      line      p8, p9, p10
kamp      line      p4, p3, p5
kcps      line      p6, p3, p7
a1        oscil     kamp, kcps, 1
          outs      (a1*kpan)/12136, (a1*(1-kpan))/12136
          endin

; instrument 3 is like 1, 2, and 4, but has kenv added to it. This is for use with notes that rise in amplitude. Multiplying a1 by kenv removes the click from the end of the note caused by the abrupt cutoff of the sound.
          instr     3
iatt      =         2
idec      =         1
islev     =         1
irel      =         2
kenv      adsr      iatt, idec, islev, irel
kpan      line      p8, p9, p10
kamp      line      p4, p3, p5
kcps      line      p6, p3, p7
a1        oscil     kamp, kcps, 1
          outs      (a1*kpan*kenv)/12136, (a1*(1-kpan)*kenv)/12136
          endin

          instr     4
kpan      line      p8, p9, p10
kamp      line      p4, p3, p5
kcps      line      p6, p3, p7
a1        vco       kamp, kcps, 1
          outs      (a1*kpan)/12136, (a1*(1-kpan))/12136
          endin

          instr     5
iatt      =         2
idec      =         1
islev     =         1
irel      =         2
kpan      line      p6, p7, p8
kenv      adsr      iatt, idec, islev, irel
a1        vco       p4, p5, 1
          outs      (a1*kpan*kenv)/12136, (a1*(1-kpan)*kenv)/12136
          endin

; kenv defines an envelope for the amplitude. iatt makes the amplitude fade in over 2 seconds to reach the level defined in p4. irel makes it fade out over 2 seconds. To make it work, the output a1 needs to be multiplied by kenv. P5 is for frequency.
          instr     6
iatt      =         3
idec      =         1
islev     =         1
irel      =         3
kpan      line      p6, p7, p8
kenv      adsr      iatt, idec, islev, irel
; same as instrument 5 but with a 3 second rise and fall.
a1        vco       p4, p5, 1
          outs      (a1*kpan*kenv)/12136, (a1*(1-kpan)*kenv)/12136
          endin

          instr     7
iatt      =         4
idec      =         1
islev     =         1
irel      =         4
kpan      line      p6, p7, p8
kenv      adsr      iatt, idec, islev, irel
a1        oscil     p4, p5, 1
          outs      (a1 *kpan*kenv)/12136, (a1*(1-kpan)*kenv)/12136
          endin

          instr     8
iatt      =         5
idec      =         1
islev     =         1
irel      =         5
kpan      line      p6, p7, p8
kenv      adsr      iatt, idec, islev, irel
a1        oscili    p4, p5 * kenv, 1
          outs      (a1 *kpan*kenv)/12136, (a1*(1-kpan)*kenv)/12136
          endin

          instr     9
kaverageamp init      1500
kaveragefreq init      4
krandamountamp init      0.2
krandamountfreq init      0.3
kampminrate init      3
kampmaxrate init      4
kcpsminrate init      3
kcpsmaxrate init      4
ifn       =         2
iatt      =         3
idec      =         1
islev     =         1
irel      =         4
kpan      line      p6, p7, p8
kvamp     vibrato   kaverageamp, kaveragefreq, krandamountamp, krandamountfreq, kampminrate, kampmaxrate, kcpsminrate, kcpsmaxrate, ifn
kenv      adsr      iatt, idec, islev, irel
a1        vco       p4 + kvamp, p5, 2
          outs      (a1 *kpan*kenv)/12136, (a1*(1-kpan)*kenv)/12136
          endin

; this creates vibrato. The kenv makes the sound fade out smoothly and not cut off abruptly.
          instr     10
kaverageamp init      1000
kaveragefreq init      6
krandamountamp init      0.1
krandamountfreq init      0.2
kampminrate init      3
kampmaxrate init      4
kcpsminrate init      3
kcpsmaxrate init      4
ifn       =         2
iatt      =         6
idec      =         1
islev     =         1
irel      =         4
kvamp     vibrato   kaverageamp, kaveragefreq, krandamountamp, krandamountfreq, kampminrate, kampmaxrate, kcpsminrate, kcpsmaxrate, ifn
kpan      line      p6, p7, p8
kenv      adsr      iatt, idec, islev, irel
a1        vco       p4 + kvamp, p5, 2
          outs      (a1 *kpan*kenv)/12136, (a1*(1-kpan)*kenv)/12136
          endin

          instr     11
kaverageamp init      2500
kaveragefreq init      8
krandamountamp init      0.3
krandamountfreq init      0.5
kampminrate init      3
kampmaxrate init      4
kcpsminrate init      3
kcpsmaxrate init      4
ifn       =         2
iatt      =         2
idec      =         1
islev     =         1
irel      =         3
kvamp     vibrato   kaverageamp, kaveragefreq, krandamountamp, krandamountfreq, kampminrate, kampmaxrate, kcpsminrate, kcpsmaxrate, ifn
kpan      line      p6, p7, p8
kenv      adsr      iatt, idec, islev, irel
a1        vco       p4 + kvamp, p5, 2
          outs      (a1 *kpan*kenv)/12136, (a1*(1-kpan)*kenv)/12136
          endin

          instr     12
kaverageamp init      2500
kaveragefreq init      12
krandamountamp init      0.3
krandamountfreq init      0.5
kampminrate init      3
kampmaxrate init      4
kcpsminrate init      3
kcpsmaxrate init      4
ifn       =         2
iatt      =         2
idec      =         1
islev     =         1
irel      =         3
kvamp     vibrato   kaverageamp, kaveragefreq, krandamountamp, krandamountfreq, kampminrate, kampmaxrate, kcpsminrate, kcpsmaxrate, ifn
kpan      line      p6, p7, p8
kenv      adsr      iatt, idec, islev, irel
a1        oscil     p4 + kvamp, p5, 2
          outs      (a1 *kpan*kenv)/12136, (a1*(1-kpan)*kenv)/12136
          endin

          instr     13
kaverageamp init      2500
kaveragefreq init      4
krandamountamp init      0.3
krandamountfreq init      0.5
kampminrate init      3
kampmaxrate init      4
kcpsminrate init      3
kcpsmaxrate init      4
ifn       =         2
iatt      =         2
idec      =         1
islev     =         1
irel      =         2
kvamp     vibrato   kaverageamp, kaveragefreq, krandamountamp, krandamountfreq, kampminrate, kampmaxrate, kcpsminrate, kcpsmaxrate, ifn
kpan      line      p8, p9, p10
kenv      adsr      iatt, idec, islev, irel
kamp      line      p4, p3, p5
kcps      line      p6, p3, p7
a1        oscil     kamp + kvamp, kcps, 1
          outs      (a1 *kpan*kenv)/12136, (a1*(1-kpan)*kenv)/12136
          endin

; instruments 13, 14, 15, and 16 use the glissando effect from instrument 1 and combine it with the vibrato of instrument 9.
          instr     14
kaverageamp init      2500
kaveragefreq init      6
krandamountamp init      0.3
krandamountfreq init      0.5
kampminrate init      3
kampmaxrate init      4
kcpsminrate init      3
kcpsmaxrate init      4
ifn       =         2
iatt      =         3
idec      =         1
islev     =         1
irel      =         3
kvamp     vibrato   kaverageamp, kaveragefreq, krandamountamp, krandamountfreq, kampminrate, kampmaxrate, kcpsminrate, kcpsmaxrate, ifn
kpan      line      p8, p9, p10
kenv      adsr      iatt, idec, islev, irel
kamp      line      p4, p3, p5
kcps      line      p6, p3, p7
a1        oscil     kamp + kvamp, kcps, 1
          outs      (a1 *kpan*kenv)/12136, (a1*(1-kpan)*kenv)/12136
          endin

          instr     15
kaverageamp init      2500
kaveragefreq init      8
krandamountamp init      0.3
krandamountfreq init      0.5
kampminrate init      3
kampmaxrate init      4
kcpsminrate init      3
kcpsmaxrate init      4
ifn       =         2
iatt      =         2
idec      =         1
islev     =         1
irel      =         2
kvamp     vibrato   kaverageamp, kaveragefreq, krandamountamp, krandamountfreq, kampminrate, kampmaxrate, kcpsminrate, kcpsmaxrate, ifn
kpan      line      p8, p9, p10
kenv      adsr      iatt, idec, islev, irel
kamp      line      p4, p3, p5
kcps      line      p6, p3, p7
a1        oscil     kamp + kvamp, kcps, 1
          outs      (a1 *kpan*kenv)/12136, (a1*(1-kpan)*kenv)/12136
          endin

          instr     16
kaverageamp init      2500
kaveragefreq init      12
krandamountamp init      0.3
krandamountfreq init      0.5
kampminrate init      3
kampmaxrate init      4
kcpsminrate init      3
kcpsmaxrate init      4
ifn       =         2
iatt      =         3
idec      =         1
islev     =         1
irel      =         3
kvamp     vibrato   kaverageamp, kaveragefreq, krandamountamp, krandamountfreq, kampminrate, kampmaxrate, kcpsminrate, kcpsmaxrate, ifn
kpan      line      p8, p9, p10
kenv      adsr      iatt, idec, islev, irel
kamp      line      p4, p3, p5
kcps      line      p6, p3, p7
a1        vco       kamp + kvamp, kcps, 1
          outs      (a1 *kpan*kenv)/12136, (a1*(1-kpan)*kenv)/12136
          endin
</CsInstruments>
<CsScore>
f 1 0 16384 10 1

f 2 0 256 10 1

; a 0 0 94

i 1 0 24 2300 50 8000 200 .2 12 .8

i 8 1 19 1500 1000 .4 19 .6

i 4 2 22 1700 50 4000 100 .8 14 .2

i 2 4 20 1500 50 2000 50 .3 10 .7

i 1 7 10 2000 50 6000 300 .5 5 .4

i 4 9 10 1700 50 3000 150 .6 5 .3

i 2 11 10 1500 50 1500 75 .7 8 .5

i 5 12 6 1500 700 .5 6 .5

i 5 13 5 1300 350 .6 5 .6

i 5 14 4 1100 175 .4 4 .4

i 9 15 9 800 1600 .8 7 .3

i 3 15 20 50 1000 40 800 .4 20 .4

i 3 17 20 50 1000 80 1600 .7 20 .7

i 3 20 20 100 1000 60 2400 .5 20 .5

i 1 20 24 2400 50 7500 50 .3 5 .5

i 2 22 22 2000 50 5000 100 .6 15 .8

i 2 24 20 1800 50 2500 50 .3 11 .4

i 10 25 14 400 100 .5 10 .6

i 5 27 7 1500 900 .6 3 .5

i 5 28 6 1500 600 .8 2 .2

i 5 29 5 1500 300 .3 2 .7

i 4 30 6 1700 50 10000 1000 .5 6 .5

i 4 31 5 1700 50 7000 500 .5 5 .2

i 2 32 4 1700 50 5000 2000 .4 4 .6

i 1 33 6 2000 50 11000 3000 .5 6 .5

i 4 34 10 800 50 250 40 .8 7 .2

i 1 34 5 2000 50 13000 4000 .6 5 .3

i 2 36 6 2000 50 500 80 .4 3 .8

i 11 38 5 1200 5500 .6 2 .8

i 1 39 3 2000 50 750 20 .5 3 .2

i 12 40 7 1400 100 .5 5 .4

i 1 41 10 1600 50 4000 50 .6 10 .8

i 3 42 9 50 1000 50 750 .2 7 .4

i 2 43 8 1600 50 3000 100 .5 6 .3

i 3 44 7 50 1200 100 1125 .7 6 .6

i 4 45 6 1600 50 2000 200 .4 3 .5

i 13 46 6 1200 50 2500 500 .8 6 .2

i 14 47 5 1500 50 5000 100 .3 2 .7

i 3 48 4 300 1800 200 4000 .5 4 .5

i 3 49 5 100 2000 4500 4500 .2 5 .5

i 1 52 6 1600 200 4500 50 .7 3 .5

i 4 53 5 1200 50 2250 50 .4 5 .8

i 2 54 4 1000 50 1175 50 .6 4 .5

i 9 55 14 40 120 .3 12 .6

i 3 57 4 50 1200 50 800 .4 3 .2

i 3 58 4 50 1200 60 900 .6 3 .8

i 3 59 4 50 1200 75 1000 .7 3 .4

i 5 60 5 600 1200 .5 5 .5

i 4 61 4 1000 50 1100 1100 .7 4 .7

i 1 62 7 2700 50 14000 800 .2 2 .5

i 6 63 7 2500 7500 .5 7 .5

i 1 64 7 1800 20 9000 50 .6 1 .8

i 2 64 7 1800 20 7500 50 .4 1 .2

i 4 65 7 1800 20 8250 50 .5 1 .7

i 1 65 7 1800 20 7000 50 .5 1 .3

i 3 66 4 50 1500 40 1000 .8 4 .4

i 3 67 4 50 1500 50 1200 .6 2 .3

i 3 68 4 50 1500 60 1450 .4 1 .7

i 15 69 7 1400 50 3000 300 .2 2 .8

i 16 70 6 1400 50 6000 500 .5 6 .5

i 15 71 3 1400 50 1500 300 .5 1 .2

i 16 72 2 1400 50 3000 500 .6 1 .3

i 3 73 4 50 2000 50 1500 .7 1 .4

i 3 74 4 50 2000 75 2000 .2 4 .8

i 3 75 4 50 2000 90 3000 .3 4 .7

i 1 75 7 2000 50 15000 1000 .4 7 .4

i 5 76 5 1800 1100 .5 5 .8

i 4 77 7 1800 50 1000 1000 .5 3 .2

i 1 79 20 2000 50 10000 100 .6 16 .4

i 4 79 20 2000 50 8000 50 .4 16 .6

i 2 79 10 2000 50 7000 40 .5 10 .8

i 8 80 19 1500 2000 .2 15 .7

i 4 81 18 1700 50 6000 100 .3 15 .6

i 2 81 18 1700 50 5000 50 .7 15 .4

i 1 82 17 1700 50 4000 40 .5 16 .5

i 1 83 10 2000 50 6000 300 .8 7 .5

i 4 84 10 1700 50 3000 150 .6 7 .4

i 16 85 6 1500 50 9000 100 .5 3 .2

i 5 86 6 1800 5500 .4 4 .5

i 6 87 6 1800 4500 .6 6 .7

i 7 88 6 1800 3500 .3 5 .2

i 8 89 6 1800 2500 .7 3 .4

i 4 92 10 2000 50 1800 1800 .8 8 .2

i 1 92 10 2000 50 1750 1750 .2 8 .8

i 2 93 10 2000 50 1700 1700 .5 6 .8

i 1 93 10 2000 50 1650 1650 .5 6 .2

i 9 94 6 40 70 .7 4 .3

i 13 95 5 1500 50 400 40 .4 4 .5

i 5 96 6 1500 900 .3 4 .7

i 5 96 5 1300 750 .6 3 .4

i 4 97 3 2000 50 2000 50 .5 3 .5

i 5 98 4 1500 675 .7 4 .6

i 5 98 4 1500 600 .3 4 .4

i 9 99 9 800 1600 .2 2 .5

i 3 99 20 50 1000 40 800 .8 18 .2

i 3 99 20 50 1000 80 1600 .2 18 .8

i 3 100 20 100 1000 60 2400 .5 17 .6

i 1 100 24 2400 50 7500 50 .4 16 .3

i 2 102 22 2000 50 5000 100 .7 19 .4

i 2 104 20 1800 50 2500 50 .3 18 .5

i 10 105 11 400 100 .5 7 .6

i 5 107 9 1500 1000 .6 8 .7

i 5 108 8 1500 700 .8 6 .3

i 5 109 7 1500 400 .2 5 .5

i 6 110 6 1500 900 .3 6 .6

i 4 110 6 1700 50 10000 1000 .6 1 .4

i 6 111 5 1500 600 .4 1 .7

i 6 112 4 1500 500 .7 1 .3

i 13 113 6 1500 50 800 100 .2 3 .7

i 1 114 5 2000 50 1000 40 .3 3 .6

i 1 115 4 2000 50 900 40 .4 3 .5

i 1 116 3 2000 50 800 40 .6 3 .4

i 1 117 2 2000 50 700 40 .7 2 .3

i 1 118 1 2000 50 600 40 .8 1 .2

i 4 119 1 2000 50 1000 50 .4 1 .4

i 2 120 1 2000 50 1500 60 .6 1 .6

i 1 121 1 2000 50 2000 70 .7 1 .7

i 4 122 1 2000 50 3000 60 .3 1 .3

i 2 123 1 2000 50 1000 50 .8 1 .2

i 1 123 1 2000 50 4000 100 .2 1 .8

i 4 123 3 2000 50 2500 80 .7 1 .3

i 16 124 6 1500 50 10000 50 .3 1 .7

i 5 125 5 1700 200 .5 5 .5

i 5 126 4 1700 500 .6 2 .8

i 10 126 12 400 100 .4 7 .2

i 6 127 3 1500 900 .3 3 .3

i 6 127 3 1500 1100 .6 3 .5

i 1 127 1 2000 50 1500 50 .8 1 .5

i 7 128 2 1500 800 .3 1 .2

i 7 128 2 1500 1300 .6 1 .7

i 2 128 1 2000 50 2500 50 .5 1 .5

i 4 129 1 2000 50 3500 50 .6 1 .6

i 1 130 1 2000 50 5000 50 .4 1 .4

i 15 130 6 1500 50 7000 100 .3 1 .7

i 1 131 1 2000 50 6000 50 .8 1 .8

i 4 132 1 2000 50 7500 60 .7 1 .7

i 2 133 1 2000 50 8000 70 .6 1 .6

i 1 134 20 1500 50 880 220 .5 20 .5

i 4 134 20 1500 50 660 330 .6 19 .4

i 2 134 20 1500 50 440 110 .4 19 .6

i 5 134 10 1500 1750 .2 7 .7

i 6 135 10 1500 2000 .3 7 .8

i 9 136 10 1800 3500 .6 7 .2

i 10 136 10 1800 4000 .7 7 .3

i 6 137 8 1500 500 .5 8 .5

i 2 138 1 2000 50 5500 50 .8 1 .8

i 4 138 1 2000 50 8000 50 .2 1 .2

i 11 139 5 1500 150 .4 4 .6

i 12 139 5 1800 3000 .7 4 .3

i 1 139 7 1600 50 6000 100 .5 3 .2

i 3 140 10 100 1800 100 3500 .5 4 .8

i 1 140 1 2000 50 7000 60 .6 1 .6

i 4 141 1 1750 50 7600 50 .7 1 .7

i 5 141 6 1600 4000 .3 4 .2

i 7 141 5 1700 2875 .3 4 .8

i 13 142 10 2000 320 .8 6 .4

i 3 143 7 100 1800 70 4000 .2 5 .6

i 8 143 10 2000 1600 .3 5 .7

i 8 143 10 2000 1700 .7 5 .3

i 1 144 2 1700 50 8600 100 .6 2 .6

i 7 144 9 1575 2727 .4 7 .2

i 7 144 9 1575 2343 .4 7 .8

i 3 145 6 100 1500 100 5300 .6 3 .5

i 2 145 1 2000 50 7700 70 .8 1 .2

i 1 146 1 2000 50 5500 100 .2 1 .8

i 4 147 1 2000 50 4400 120 .5 1 .5

i 11 147 11 1800 6600 .5 8 .7

i 14 148 7 1500 50 3300 100 .2 6 .5

i 15 149 6 1500 50 2200 80 .8 5 .5

i 5 150 10 1500 2500 .3 8 .7

i 5 150 10 1500 1200 .7 8 .3

i 6 150 10 1500 600 .5 8 .2

i 7 150 10 1500 70 .5 8 .8

i 16 150 10 1500 50 500 50 .5 10 .5

i 15 151 9 1500 50 1200 60 .4 7 .7

i 14 152 8 1500 50 2275 90 .3 7 .6

i 13 153 7 1500 50 3800 100 .2 7 .8

i 1 153 1 1700 50 4800 100 .6 1 .6

i 2 154 1 1700 50 5800 80 .7 1 .3

i 4 155 1 1700 50 6800 70 .8 1 .2

i 1 155 25 1750 50 1800 100 .5 25 .5

i 3 155 10 2000 50 50 500 .3 9 .7

i 2 156 24 1750 50 2300 90 .6 24 .4

i 5 156 10 2000 760 .7 8 .3

i 4 157 23 1750 50 2800 80 .4 23 .6

i 9 157 10 1825 440 .4 8 .8

i 3 157 10 1500 50 60 4000 .2 7 .4

i 1 158 22 1790 50 11800 100 .5 22 .5

i 10 158 6 1800 5100 .3 4 .6

i 12 158 6 1800 3500 .7 4 .4

i 2 159 21 2000 50 9500 90 .5 21 .5

i 4 159 1 1695 50 8800 60 .3 1 .3

i 1 159 2 1700 50 10100 70 .2 1 .8

i 6 160 10 1500 80 .7 8 .2

i 4 160 20 1850 50 8900 85 .8 19 .4

i 2 161 19 1700 50 7850 90 .2 18 .6

i 16 161 6 1500 40 450 45 .5 6 .5

i 1 162 18 1800 50 7250 75 .7 17 .5

i 3 162 1 1670 50 40 4000 .4 1 .6

i 15 162 5 1500 40 300 30 .5 4 .8

i 14 163 4 1500 50 250 25 .3 3 .7

i 4 163 17 1750 50 6875 65 .3 15 .4

i 13 164 3 1500 40 200 25 .6 3 .2

i 2 164 16 1800 50 6350 60 .8 15 .5

i 1 165 15 1800 50 5850 50 .2 14 .5

i 11 165 6 1500 2100 .5 4 .3

i 13 166 5 1500 900 .5 4 .7

i 4 166 14 1800 50 4600 80 .4 14 .3

i 1 167 13 1800 50 4050 70 .6 13 .7

i 3 167 6 1500 50 90 1300 .5 6 .5

i 16 167 4 1800 40 900 80 .7 1 .2

i 2 168 12 1800 50 3650 75 .4 11 .6

i 12 168 3 1500 750 .3 2 .4

i 14 168 1 1800 50 2200 40 .4 1 .8

i 7 169 3 1500 2000 .8 3 .5

i 2 169 11 1800 50 3150 70 .2 10 .5

i 4 170 10 1800 50 2600 65 .8 9 .5

i 3 170 4 1650 50 50 1200 .5 3 .3

i 8 170 3 1500 1850 .5 3 .5

i 1 171 9 1700 50 2100 50 .6 9 .8

i 15 171 1 1400 50 1500 60 .8 1 .2

i 2 172 8 1600 50 1850 70 .4 8 .2

i 9 172 3 1300 1250 .7 3 .3

i 13 172 1 1200 50 950 50 .5 1 .5

i 4 173 7 1200 50 1300 75 .7 7 .3

i 3 173 3 1150 50 70 850 .4 3 .6

i 12 173 1 1000 1050 .5 1 .5

i 1 174 6 1050 50 1200 60 .3 6 .7

i 3 174 2 950 50 80 990 .6 2 .4

i 5 174 3 900 900 .5 3 .5

i 2 175 5 875 50 1100 55 .4 5 .6

i 10 175 1 850 850 .8 1 .2

i 4 176 4 800 50 800 50 .6 4 .4

i 11 176 1 775 700 .2 1 .8

i 4 177 3 700 50 700 50 .6 3 .5

i 16 177 1 700 50 600 60 .3 1 .7

i 1 178 2 600 50 500 55 .4 2 .6

i 15 178 1 550 50 400 40 .7 1 .3

i 14 179 1 450 50 300 40 .6 1 .5

i 2 179 1 500 50 200 40 .4 1 .5

e
</CsScore>
</CsoundSynthesizer>
