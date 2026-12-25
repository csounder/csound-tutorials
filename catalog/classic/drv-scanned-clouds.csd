<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; drv-scanned-clouds.csd: Clouds from a Scanned String
; Richard Boulanger. From The Csound Catalog: The External Drive: One Last Pass. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          instr     scanUnison
a0        init      0
irate     =         .1

kp[]      init      128
kv[]      init      128

giTableKP ftgen     100, 0, -128, 2, 0
giTableKV ftgen     101, 0, -128, 2, 0

; scanu init,irate,ifndisplace,ifnmass,ifnmatrix,ifncentr,ifndamp, kmass,kmtrxstiff,kcentr,kdamp,ileft,iright,kpos,kdisplace,ain,idisp,id
          scanu2    1, irate, 6, 2, 3, 4, 5, 2, 9, .01, .01, .1, .9, 0, 0, a0, 1, 2

; ar scans kamp, kfreq, ifntraj, id
; a1 scans ampdbfs(p4), cpsmidinn(p5), 7, 2

kp, kv    scanmap   2, 1000, 2

          copya2ftab kp, giTableKP
          copya2ftab kv, giTableKV

a2        oscil     ampdbfs(p4)*kv[14], cpsmidinn(p5)+kp[14]
a3        oscil     ampdbfs(p4)*kv[24], cpsmidinn(p5)+kp[24]
a4        oscil     ampdbfs(p4)*kv[34], cpsmidinn(p5)+kp[34]
a5        oscil     ampdbfs(p4)*kv[44], cpsmidinn(p5)+kp[44]
a6        oscil     ampdbfs(p4)*kv[54], cpsmidinn(p5)+kp[54]
a7        oscil     ampdbfs(p4)*kv[64], cpsmidinn(p5)+kp[64]

a8        oscil     ampdbfs(p4)*kv[74], cpsmidinn(p5)+kp[74]
a9        oscil     ampdbfs(p4)*kv[84], cpsmidinn(p5)+kp[84]
a10       oscil     ampdbfs(p4)*kv[94], cpsmidinn(p5)+kp[94]
a11       oscil     ampdbfs(p4)*kv[104], cpsmidinn(p5)+kp[104]
a12       oscil     ampdbfs(p4)*kv[114], cpsmidinn(p5)+kp[114]
a13       oscil     ampdbfs(p4)*kv[124], cpsmidinn(p5)+kp[124]

amixL     sum       a2, a3, a4, a5, a6, a7
amixR     sum       a8, a9, a10, a11, a12, a13

          outs      amixL, amixR
          endin

          instr     scanChord1
a0        init      0
irate     =         .1

kp[]      init      128
kv[]      init      128

giTableKP ftgen     100, 0, -128, 2, 0
giTableKV ftgen     101, 0, -128, 2, 0

; scanu init,irate,ifndisplace,ifnmass,ifnmatrix,ifncentr,ifndamp, kmass,kmtrxstiff,kcentr,kdamp,ileft,iright,kpos,kdisplace,ain,idisp,id
          scanu2    1, irate, 6, 2, 3, 4, 5, 2, 9, .01, .01, .1, .9, 0, 0, a0, 1, 2

; ar scans kamp, kfreq, ifntraj, id
; a1 scans ampdbfs(p4), cpsmidinn(p5), 7, 2

kp, kv    scanmap   2, 100, 2

          copya2ftab kp, giTableKP
          copya2ftab kv, giTableKV

a2        oscil     ampdbfs(p4)*kv[14], cpsmidinn(p5)+kp[14]
a3        oscil     ampdbfs(p4)*kv[24], cpsmidinn(p6)+kp[24]
a4        oscil     ampdbfs(p4)*kv[34], cpsmidinn(p7)+kp[34]
a5        oscil     ampdbfs(p4)*kv[44], cpsmidinn(p8)+kp[44]
a6        oscil     ampdbfs(p4)*kv[54], cpsmidinn(p9)+kp[54]
a7        oscil     ampdbfs(p4)*kv[64], cpsmidinn(p10)+kp[64]

a8        oscil     ampdbfs(p4)*kv[74], cpsmidinn(p5)+kp[74]
a9        oscil     ampdbfs(p4)*kv[84], cpsmidinn(p6)+kp[84]
a10       oscil     ampdbfs(p4)*kv[94], cpsmidinn(p7)+kp[94]
a11       oscil     ampdbfs(p4)*kv[104], cpsmidinn(p8)+kp[104]
a12       oscil     ampdbfs(p4)*kv[114], cpsmidinn(p9)+kp[114]
a13       oscil     ampdbfs(p4)*kv[124], cpsmidinn(p10)+kp[124]

amixL     sum       a2, a3, a4, a5, a6, a7
amixR     sum       a8, a9, a10, a11, a12, a13

          outs      amixL, amixR
          endin

          instr     scanChord2
a0        init      0
irate     =         .04

kp[]      init      128
kv[]      init      128

giTableKP ftgen     100, 0, -128, 2, 0
giTableKV ftgen     101, 0, -128, 2, 0

; scanu2 init,irate,ifndisplace,ifnmass,ifnmatrix,ifncentr,ifndamp, kmass,kmtrxstiff,kcentr,kdamp,ileft,iright,kpos,kdisplace,ain,idisp,id
          scanu2    1, irate, 6, 2, 3, 4, 5, 2, 9, .01, .01, .1, .9, 0, 0, a0, 1, 2

; ar scans kamp, kfreq, ifntraj, id
; a1 scans ampdbfs(p4), cpsmidinn(p5), 7, 2

kp, kv    scanmap   2, 18, 2

          copya2ftab kp, giTableKP
          copya2ftab kv, giTableKV

a2        oscil     ampdbfs(p4)*kv[14], rnd(100)+(cpsmidinn(p5)+kp[14])
a3        oscil     ampdbfs(p4)*kv[24], rnd(200)+(cpsmidinn(p6)+kp[24])
a4        oscil     ampdbfs(p4)*kv[34], rnd(300)+(cpsmidinn(p7)+kp[34])
a5        oscil     ampdbfs(p4)*kv[44], rnd(400)+(cpsmidinn(p8)+kp[44])
a6        oscil     ampdbfs(p4)*kv[54], rnd(500)+(cpsmidinn(p9)+kp[54])
a7        oscil     ampdbfs(p4)*kv[64], rnd(600)+(cpsmidinn(p10)+kp[64])

a8        oscil     ampdbfs(p4)*kv[74], rnd(10)+(cpsmidinn(p5)+kp[74])
a9        oscil     ampdbfs(p4)*kv[84], rnd(20)+(cpsmidinn(p6)+kp[84])
a10       oscil     ampdbfs(p4)*kv[94], rnd(30)+(cpsmidinn(p7)+kp[94])
a11       oscil     ampdbfs(p4)*kv[104], rnd(40)+(cpsmidinn(p8)+kp[104])
a12       oscil     ampdbfs(p4)*kv[114], rnd(50)+(cpsmidinn(p9)+kp[114])
a13       oscil     ampdbfs(p4)*kv[124], rnd(60)+(cpsmidinn(p10)+kp[124])

amixL     sum       a2, a3, a4, a5, a6, a7
amixR     sum       a8, a9, a10, a11, a12, a13

kEnv      adsr      .1, .01, .6, .4

          outs      amixL*kEnv, amixR*kEnv
          endin

          instr     scanChord3
a0        init      0
irate     =         .1

kp[]      init      128
kv[]      init      128

giTableKP ftgen     100, 0, -128, 2, 0
giTableKV ftgen     101, 0, -128, 2, 0

; scanu2 init,irate,ifndisplace,ifnmass,ifnmatrix,ifncentr,ifndamp, kmass,kmtrxstiff,kcentr,kdamp,ileft,iright,kpos,kdisplace,ain,idisp,id
          scanu2    1, irate, 6, 2, 3, 4, 5, 2, 9, .01, .01, .1, .9, 0, 0, a0, 1, 2

; ar scans kamp, kfreq, ifntraj, id
; a1 scans ampdbfs(p4), cpsmidinn(p5), 7, 2

kp, kv    scanmap   2, 1000, 1

ir1       =         int(rnd(128))
ir2       =         int(rnd(128))
ir3       =         int(rnd(128))
ir4       =         int(rnd(128))
ir5       =         int(rnd(128))
ir6       =         int(rnd(128))
ir7       =         int(rnd(128))
ir8       =         int(rnd(128))

          copya2ftab kp, giTableKP
          copya2ftab kv, giTableKV

a2        oscil     ampdbfs(p4)*kv[ir1], (cpsmidinn(p5)+kp[ir1])
a3        oscil     ampdbfs(p4)*kv[ir2], (cpsmidinn(p6)+kp[ir2])
a4        oscil     ampdbfs(p4)*kv[ir3], (cpsmidinn(p7)+kp[ir3])
a5        oscil     ampdbfs(p4)*kv[ir4], (cpsmidinn(p8)+kp[ir4])

a6        oscil     ampdbfs(p4)*kv[ir5], (cpsmidinn(p5)+kp[ir5])
a7        oscil     ampdbfs(p4)*kv[ir6], (cpsmidinn(p6)+kp[ir6])
a8        oscil     ampdbfs(p4)*kv[ir7], (cpsmidinn(p7)+kp[ir7])
a9        oscil     ampdbfs(p4)*kv[ir8], (cpsmidinn(p8)+kp[ir8])

amixL     sum       a2, a3, a4, a5
amixR     sum       a6, a7, a8, a9

kEnv      adsr      .1, .01, .6, .4

          outs      amixL*kEnv, amixR*kEnv
          endin

          instr     scanSweep1
a0        init      0
irate     =         p6

; kposL line 0, p3, 128
; kposR line 128, p3, 0
kposL     linseg    0, p3/2, 128, p3/2, 0     ; sweep across the nodes
kposR     linseg    128, p3/2, 0, p3/2, 128   ; sweep across the nodes
; kposL randh abs(128), .1; randomly chooses nodes
; kposR randh abs(128), .11; randomly chooses nodes

kp[]      init      128
kv[]      init      128

giTableKP1 ftgen     101, 0, -128, 2, 0
giTableKV1 ftgen     1011, 0, -128, 2, 0

; scanu init,irate,ifndisplace,ifnmass,ifnmatrix,ifncentr,ifndamp, kmass,kmtrxstiff,kcentr,kdamp,ileft,iright,kpos,kdisplace,ain,idisp,id
          scanu2    1, irate, 6, 2, 3, 4, 5, 2, 9, .01, .01, .1, .9, 0, 0, a0, 1, 2

; ar scans kamp, kfreq, ifntraj, id
; a1 scans ampdbfs(p4), cpsmidinn(p5), 7, 2

kp, kv    scanmap   2, p7, p8

          copya2ftab kp, giTableKP1
          copya2ftab kv, giTableKV1
; printks "kp[64]= %f,kv[14]= %f,kv[44]= %f,kv[74]= %f,kv[104]= %f\n", .1,kp[64],kv[14],kv[44],kv[74],kv[104]

a2        oscil     ampdbfs(p4)*kv[(0+kposL)%128], cpsmidinn(p5)+kp[(0+kposL)%128]
a8        oscil     ampdbfs(p4)*kv[(10+kposR)%128], cpsmidinn(p5)+kp[(10+kposR)%128]

kEnv      xadsr     .01, .01, .68, .8

          outs      a2*kEnv, a8*kEnv
          endin

          instr     scanSweep2
a0        init      0
irate     =         p6

; kposL line 0, p3, 128
; kposR line 128, p3, 0
kposL     linseg    64, p3/2, 128, p3/2, 64   ; sweep across the nodes
kposR     linseg    128, p3/2, 64, p3/2, 128  ; sweep across the nodes
; kposL randh abs(128), .1; randomly chooses nodes
; kposR randh abs(128), .11; randomly chooses nodes

kp[]      init      128
kv[]      init      128

giTableKP2 ftgen     102, 0, -128, 2, 0
giTableKV2 ftgen     1022, 0, -128, 2, 0

; scanu init,irate,ifndisplace,ifnmass,ifnmatrix,ifncentr,ifndamp, kmass,kmtrxstiff,kcentr,kdamp,ileft,iright,kpos,kdisplace,ain,idisp,id
          scanu2    1, irate, 6, 2, 3, 4, 5, .5, 6, .03, .03, .2, .8, 0, 0, a0, 1, 2

; ar scans kamp, kfreq, ifntraj, id
; a1 scans ampdbfs(p4), cpsmidinn(p5), 7, 2

kp, kv    scanmap   2, p7, p8

          copya2ftab kp, giTableKP2
          copya2ftab kv, giTableKV2
; printks "kp[64]= %f,kv[14]= %f,kv[44]= %f,kv[74]= %f,kv[104]= %f\n", .1,kp[64],kv[14],kv[44],kv[74],kv[104]

a2        oscil     ampdbfs(p4)*kv[(14+kposL)%128], cpsmidinn(p5)+kp[(14+kposL)%128]
a8        oscil     ampdbfs(p4)*kv[(18+kposR)%128], rnd(100)+cpsmidinn(p5)+kp[(18+kposR)%128]

kEnv      xadsr     .01, .01, .68, .8

          outs      a2*kEnv, a8*kEnv
          endin

          instr     scanSweep3
a0        init      0
irate     =         p6

; kposL line 0, p3, 128
; kposR line 128, p3, 0
kposL     linseg    0, p3/2, 64, p3/2, 0      ; sweep across the nodes
kposR     linseg    64, p3/2, 0, p3/2, 64     ; sweep across the nodes
; kposL randh abs(128), .1; randomly chooses nodes
; kposR randh abs(128), .11; randomly chooses nodes

kp[]      init      128
kv[]      init      128

giTableKP3 ftgen     103, 0, -128, 2, 0
giTableKV3 ftgen     1033, 0, -128, 2, 0

; scanu init,irate,ifndisplace,ifnmass,ifnmatrix,ifncentr,ifndamp, kmass,kmtrxstiff,kcentr,kdamp,ileft,iright,kpos,kdisplace,ain,idisp,id
          scanu2    1, irate, 6, 2, 3, 4, 5, 3, 7, .04, .04, .3, .7, 0, 0, a0, 1, 2

; ar scans kamp, kfreq, ifntraj, id
; a1 scans ampdbfs(p4), cpsmidinn(p5), 7, 2

kp, kv    scanmap   2, p7, p8

          copya2ftab kp, giTableKP3
          copya2ftab kv, giTableKV3
; printks "kp[64]= %f,kv[14]= %f,kv[44]= %f,kv[74]= %f,kv[104]= %f\n", .1,kp[64],kv[14],kv[44],kv[74],kv[104]

a2        oscil     ampdbfs(p4)*kv[(24+kposL)%128], cpsmidinn(p5)+kp[(24+kposL)%128]
a8        oscil     ampdbfs(p4)*kv[(28+kposR)%128], rnd(100)+cpsmidinn(p5)+kp[(28+kposR)%128]

kEnv      xadsr     .01, .01, .68, .8

          outs      a2*kEnv, a8*kEnv
          endin

          instr     scanSweep4
a0        init      0
irate     =         p6

; kposL line 0, p3, 128
; kposR line 128, p3, 0
kposL     linseg    33, p3/2, 100, p3/2, 33   ; sweep across the nodes
kposR     linseg    100, p3/2, 33, p3/2, 100  ; sweep across the nodes
; kposL randh abs(128), .1; randomly chooses nodes
; kposR randh abs(128), .11; randomly chooses nodes

kp[]      init      128
kv[]      init      128

giTableKP4 ftgen     104, 0, -128, 2, 0
giTableKV4 ftgen     1044, 0, -128, 2, 0

; scanu init,irate,ifndisplace,ifnmass,ifnmatrix,ifncentr,ifndamp, kmass,kmtrxstiff,kcentr,kdamp,ileft,iright,kpos,kdisplace,ain,idisp,id
          scanu2    1, irate, 6, 2, 3, 4, 5, 4, 6, .05, .05, .4, .6, 0, 0, a0, 1, 2

; ar scans kamp, kfreq, ifntraj, id
; a1 scans ampdbfs(p4), cpsmidinn(p5), 7, 2

kp, kv    scanmap   2, p7, p8

          copya2ftab kp, giTableKP4
          copya2ftab kv, giTableKV4
; printks "kp[64]= %f,kv[14]= %f,kv[44]= %f,kv[74]= %f,kv[104]= %f\n", .1,kp[64],kv[14],kv[44],kv[74],kv[104]

a2        oscil     ampdbfs(p4)*kv[(44+kposL)%128], cpsmidinn(p5)+kp[(44+kposL)%128]
a8        oscil     ampdbfs(p4)*kv[(48+kposR)%128], rnd(100)+cpsmidinn(p5)+kp[(48+kposR)%128]

kEnv      xadsr     .01, .01, .68, .8

          outs      a2*kEnv, a8*kEnv
          endin
</CsInstruments>
<CsScore>
; Initial displacement condition
f 1 0 128 10 1  ; sine hammer
; f1 0 128 -7 0 64 1 64 0 ; ramp
; f1 0 128 -7 0 28 0 2 1 2 0 96 0 ; a pluck that is 10 points wide on the surface

; Masses
f 2 0 128 -7 1 128 1

; Spring matrices
f 3 0 16384 -23 "string-128.matrxB"

; Centering force
f 4 0 128 -7 1 128 1  ; uniform initial centering
; f4 0 128 -7 .001 128 1 ; ramped centering

; Damping
f 5 0 128 -7 1 128 1  ; uniform damping
; f5 0 128 -7 .1 128 1 ; ramped damping

; Initial velocity - (displacement, vel, and acceleration)
; Acceleration is from stiffness matrix pos effect - increases acceleration
f 6 0 128 -7 .01 128 .01  ; uniform initial velocity

; Trajectories
f 7 0 128 -5 .001 128 128
; The full piece begins and ends with up to twenty scanned strings at once, more than a
;              browser can play live; these are the middle sections.
i "scanChord2" 0       6   -6   48    62    65  71  76     84
s

s
i "scanChord2" 0 3 -6 48 62 65 71 76 84
i "scanChord2" 3 3 -6 48 62 65 71 76 84
i "scanChord2" 6 8 -6 48 62 65 71 36 84
i "scanChord2" 6 8 -6 78 62 65 61 26 64
i "scanChord2" 6 8 -6 78 72 75 71 76 24
s

s  ; section 7
i "scanUnison" 0 8 -1 72

s

s
i "scanChord1" 0 8 -6 48 62 65 71 76 84
s

s
i "scanChord2" 0 8 -6 48 62 65 71 76 84
s

s
i "scanChord2" 0 3 -6 48 62 65 71 76 84
i "scanChord2" 3 3 -6 48 62 65 71 76 84
i "scanChord2" 6 8 -6 48 62 65 71 36 84
i "scanChord2" 6 8 -6 78 62 65 61 26 64
i "scanChord2" 6 8 -6 78 72 75 71 76 24

s

s
i "scanChord3" 0 9 -6 48 62 65 71
s

s
i "scanChord3" 0 2 -6 48 62 65 71
i "scanChord3" 2 2 -6 48 62 65 71
i "scanChord3" 4 2 -6 48 62 65 71
i "scanChord3" 6 9 -6 48 62 65 71
i "scanChord3" 6 9 -6 48 62 65 71
i "scanChord3" 6 9 -6 48 62 65 71

s

s
i "scanSweep1" 00.0 19 -4 38 .04 100 4
i "scanSweep2" 03.0 16 -7 44 .06 130 3
i "scanSweep2" 03.3 16 -7 49 .09 140 3
i "scanSweep3" 07.0 12 -8 53 .08 200 2
i "scanSweep3" 07.7 12 -8 57 .06 270 2
i "scanSweep4" 10.0 09 -9 61 .02 300 1
i "scanSweep4" 10.8 09 -9 65 .03 400 1
s

s
i "scanSweep1" 00.0 19 -4 38 .04 1000 4
i "scanSweep2" 03.0 16 -7 44 .06 1300 3
i "scanSweep2" 03.3 16 -7 49 .09 1400 3
i "scanSweep3" 07.0 12 -8 53 .08 2000 2
i "scanSweep3" 07.7 12 -8 57 .06 2700 2
i "scanSweep4" 10.0 09 -9 61 .02 3000 1
i "scanSweep4" 10.8 09 -9 65 .03 4000 1
s

s
i "scanSweep1" 1 18 -14 78 .06 30 5
i "scanSweep2" 2 17 -14 77 .09 40 6
i "scanSweep3" 3 16 -14 76 .08 50 7
i "scanSweep4" 0 19 -08 24 .05 60 8
s

s
i "scanSweep1" 1 18 -14 78 .06 300 5
i "scanSweep2" 2 17 -14 77 .09 400 6
i "scanSweep3" 3 16 -14 76 .08 500 7
i "scanSweep4" 0 19 -08 24 .05 016 8
</CsScore>
</CsoundSynthesizer>
