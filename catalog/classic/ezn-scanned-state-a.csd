<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; ezn-scanned-state-a.csd: A State: Scanned Strings
; Matthew J. Thies. From The Csound Catalog: The Csound Ezine. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; a state
; based on the scanned toots by Dr. Richard Boulanger
; matthew j thies 5/4/00
; example of readable orc/sco format

gacmb     init      0

          instr     1
icondfn   =         p6
imasf     =         p7
a0        =         0
itrj      =         p8
ivelf     =         p9
icntrf    =         p10
idampf    =         p11
ispgmtrxf =         p14
iscnrat   =         p15
icmbsnd   =         p16
irvbsnd   =         0
ipan      =         p17

kspgstf   linseg    p12, p3, p13
kenv      expseg    .01, p3*.1, 1, p3*.6, 1, p3*.3, .001
kfcenv    linseg    5000, p3, 1000

; scanu  icondfn, iscnrat, ivelf, imasf, ispgmtrxf, icntrf, idampf, kmasf, kspgstf, kcntr, kdamp, ilplkpos, irplkpos, kpos, kstrngth, ain, disp, id
          scanu     icondfn, iscnrat, ivelf, imasf, ispgmtrxf, icntrf, idampf, 2, kspgstf, .2, -.05, .1, .5, .5, 0, a0, 0, 1
; scans   kamp,      kfreq, itrj, iid
a1        scans     ampdb(p4), cpspch(p5), itrj, 1

; ar   rezzy   asig, xfco, xres[, imode]
afilt     rezzy     a1, kfcenv, 20  ; RESONANT FILTER
abal      balance   afilt, a1       ; BALANCE LEVEL
a1        dcblock   abal
asig      =         a1*kenv
          outs      (asig*ipan)/32768, (asig*(1-ipan))/32768

gacmb     =         gacmb+(a1*icmbsnd)

          endin

          instr     198             ; global comb
idur      =         p3
itime     =         p4
iloop     =         p5
kenv      linen     1, .01, idur, .01
ktime     linseg    10, 78, 10, 12, 12, 20, 11, 2, 10
acomb     comb      gacmb, ktime, iloop, 0
          outs      (acomb*kenv)/32768, (acomb*kenv)/32768
gacmb     =         0
          endin
</CsInstruments>
<CsScore>
; Initial Condition/State
f 10 0 128 7 0 60 0 2 1 2 0 60 0
f 11 0 128 7 0 30 0 2 1 2 0 30 0 30 0 2 -1 2 0 30 0
f 12 0 128 10 1 0 0 0 1 0 0 0 1
f 13 0 128 10 1

; Initial Masses
f 20 0 128 -7 1 128 1
f 21 0 128 -7 .3 128 1
f 22 0 128 -7 1 128 .1
f 23 0 128 -7 .5 128 .5
f 24 0 128 -7 .3 64 1 64 .3
f 25 0 128 -7 .1 64 1 64 .1
f 26 0 128 -7 1 64 .3 64 1

; Spring matrix
f 30 0 0 -23 "string-128"
f 31 0 16384 -23 "torus-128x8"
f 32 0 16384 -23 "full-128"
f 33 0 16384 -23 "circularstring-128"

; Centering force
f 40 0 128 -7 0 64 1 64 0
f 41 0 128 -7 1 128 1
f 42 0 128 -7 0 128 2
f 43 0 128 -7 1 64 2 64 1

; Damping
f 50 0 128 -7 1 128 1
f 51 0 128 -7 1 128 .9
f 52 0 128 -7 .01 64 1 64 .01
f 53 0 128 -7 1 128 .0001
f 54 0 128 -7 1 64 .01 64 1

; Initial velocity
f 60 0 128 -7 0 128 0
f 61 0 128 -7 -.1 128 .1
f 62 0 128 -7 0 128 .02
f 63 0 128 -7 .02 128 0
f 64 0 128 -7 .01 128 .01

; Trajectory
f 70 0 128 -7 0 128 127
f 71 0 128 -7 0 64 127 64 0
f 72 0 128 -7 0 32 32 32 64 32 127 32 0
f 73 0 128 -5 1 32 64 32 1 32 127 32 1
f 74 0 128 -5 1 32 127 32 64 32 127 32 1
f 75 0 128 -7 127 64 0 64 127

; Pluck
f 8 0 128 7 0 60 0 2 1 2 0 60 0

; Sine wave
f 9 0 1024 10 1

; tempo
;    t1  b1  t2  b2  t3  b3  t4  b4  t5  b5  t6  b6
t 0 90 50 90 78 92 92 93 120 90 128 87

; advance
a 0 0 8

; SCANNED
; P1 p2  p3  p4   p5     p6   p7    p8  p9     p10     p11     p12     p13    p14        p15     p16
;            amp  pch    cond masf  traj  velf  icntrf  idampf  spstf1  spstf2 ispgmtrxf  scnrat  icmbsnd
; I1  0   3   86   7.00   13   20   71    64    41      50      .01     .6     31         .01    0
; I1  1   .   .    7.07   .    20    .     .     .       .       .6      .01    .          .      0
; I1  2   5   .    8.00   .    20    .     .     .       .       .9      .1     .          .      0

; P1 p2  p3  p4   p5     p6   p7    p8  p9     p10     p11     p12     p13    p14        p15     p16      p17
;            amp  pch    cond masf  traj  velf  icntrf  idampf  spstf1  spstf2 ispgmtrxf  scnrat  icmbsnd  pan
i 1 8  5 81 8.00 12 20 71 60 41 50 .01 .1  30 .1 .3 .5
i 1 9  . .  8.04 .  20 .  .  .  .  .01 .06 .  .  .  .
i 1 10 5 .  8.05 .  20 .  .  .  .  .01 .1  .  .  .  .
i 1 15 5 75 7.00 12 20 71 60 41 50 .01 .06 .  .1 .  .
i 1 16 . .  7.02 .  20 .  .  .  .  .01 .1  .  .  .  .
i 1 17 5 .  7.05 .  20 .  .  .  .  .01 .1  .  .  .  .

i 1 22 5 83 8.00 12 20 71 60 41 50 .01 .1  . .1 . .
i 1 23 . .  8.04 .  20 .  .  .  .  .01 .06 . .  . .
i 1 24 5 .  8.05 .  20 .  .  .  .  .01 .1  . .  . .
i 1 29 5 80 7.00 12 20 71 60 41 50 .01 .06 . .1 . .
i 1 30 . .  7.02 .  20 .  .  .  .  .01 .1  . .  . .
i 1 31 5 .  7.05 .  20 .  .  .  .  .01 .1  . .  . .

i 1 36 5 86 8.00 12 20 71 60 41 50 .01 .1  . .01 .3 .
i 1 37 . .  8.04 .  20 .  .  .  .  .01 .06 . .   .  .
i 1 38 5 .  8.05 .  20 .  .  .  .  .01 .1  . .   .  .
i 1 43 5 83 7.00 12 20 71 .  41 50 .01 .06 . .01 .  .
i 1 44 . .  7.02 .  20 .  .  .  .  .01 .1  . .   .  .
i 1 45 5 .  7.05 .  20 .  .  .  .  .01 .1  . .   .  .

i 1 50 5 86 8.00 12 20 71 60 41 50 .01 .1  . .01 .6 .6
i 1 51 . .  8.04 .  20 .  .  .  .  .01 .06 . .   <  .4
i 1 52 5 .  8.05 .  20 .  .  .  .  .01 .1  . .   .  .7
i 1 57 5 83 7.00 12 20 71 .  41 50 .01 .06 . .01 .  .3
i 1 58 . .  7.02 .  20 .  .  .  .  .01 .1  . .   .  .8
i 1 59 5 .  7.05 .  20 .  .  .  .  .01 .1  . .   .8 .2

; GLOBAL COMB
; p1   p2    p3    p4    p5
; ins strt dur time loop
i 198 0    36  10   .5

e
</CsScore>
</CsoundSynthesizer>
