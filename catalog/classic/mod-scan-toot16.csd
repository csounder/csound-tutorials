<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; mod-scan-toot16.csd: Scanned Toot 16: Grid and Torus
; Richard Boulanger, after Paris Smaragdis. From The Csound Catalog: Dr.B's Models: Synthesis and Generative. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; xscanu     icondfn, scnrat, ivelf, imasf, ispgmtrxf, icntrf, idampf, kmas, kspgstf, kcntr, kdamp, ilplkpos, irplkpos, kpos, kstrngth, ain, disp, id
; asig         xscans   kamp, kfreq, itrj, iid[, iorder] CHECK ORDER 1=lin, 2=quadratic, 3=cubic, 4=quartic (default)
; kpos, kvel   xscanmap   id, kpamp, kvamp[, kwhich]

; Plain scanned syntnesis
          instr     1
a0        =         0
; icondfn, scnrat,  ivelf, imasf, ispgmtrxf, icntrf, idampf, kmas, kspgstf, kcntr, kdamp, ilplkpos, irplkpos, kpos, kstrngth, ain, disp, id
          xscanu    1, .01, 6, 2, "grid_128x8", 4, 5, 2, .1, .1, -.01, .1, .5, 0, 0, a0, p5, 0
; scans      kamp,   kfreq, itrj, iid
a1        xscans    30000, cpspch(p4), 333, 0, p6  ; NOTE LEFT RIGHT TRAJECTORY (f333) IS CLEAN!
a1        dcblock   a1
          outs      a1/348596, a1/348596           ; Note Also that I am using quadratic interpolation on these.
          endin

; Scan synthesis with audio injection and dual scan paths
          instr     2
a0        diskin2   "fox.wav", 1, 0, 1             ; the live input
a0        =         a0*32768
aa        =         a0
a0        =         a0/32767
          xscanu    1, .01, 6, 2, "tor_128x8", 14, 5, 2, .01, .05, -.05, .1, .5, 0, 0, a0, 1, 0
a1        xscans    1000, cpspch(5.00), 333, 0, 2  ; ; NOTE LEFT RIGHT TRAJECTORY (f333) IS CLEAN!
a2        xscans    1000, cpspch(6.00), 77, 0, 2
a1        dcblock   a1
a2        dcblock   a2

          outs      a1/348596, a2/348596
          endin

; Vibrating structure with audio injection
          instr     3
a0        diskin2   "fox.wav", 1, 0, 1             ; the live input
a0        =         a0*32768
aa        =         a0
a0        =         a0/32767
          xscanu    1, .01, 6, 2, "circstr_128", 14, 5, 2, .01, .05, -.05, .25, .75, 0, 0, a0, 1, 1
          endin

; Modulated scanners
          instr     4
i1        bexprnd   5
i2        bexprnd   1
ko        oscil     i1, i2, 9
ka1       oscili    1000, .15*8, p7
ka2       oscili    1000, .15*8, p8
kf        oscili    1, .15, p4
kf        =         2^(kf/12)*p6*440+ko
a1        xscans    p9*ka1, kf+i1, 777, 1, 2
a2        xscans    p9*ka2, (kf+i1)*2.1, 77, 1, 2
a1        dcblock   a1
a2        dcblock   a2
          outs      (a1+a2)/348596, (a1+a2)/348596
          endin
</CsInstruments>
<CsScore>
; Initial condition
; f1 0 16 7 0 8 1 8 0
f 1 0 128 7 0 64 1 64 0

; Masses
f 2 0 128 -7 1 128 1

; Centering force
f 4 0 128 -7 0 128 2
f 14 0 128 -7 2 64 0 64 2

; Damping
f 5 0 128 -7 1 128 1

; Initial velocity
f 6 0 128 -7 -.0 128 .0

; Trajectories
f 7 0 128 -5 .001 128 128
f 77 0 128 -23 "spiral-8x16x128x2x1over2"
f 777 0 128 -23 "tor_128x8"

; Spring matrices
f 3 0 128 -23 "str_128"
f 33 0 128 -23 "circstr_128"
f 333 0 128 -23 "left_right"
f 3333 0 128 -23 "tor_128x8"
f 33333 0 128 -23 "cyl_128x8"
f 333333 0 128 -23 "grid_128x8"
f 3333333 0 128 -23 "spiral-8x16x128x2x1over2"

; Sine
f 9 0 1024 10 1

; Pitch tables
f 100 0 1024 -7 +3 128 +3 128 -2 128 -2 128 +0 128 +0 128 -4 128 -4 128 +3
f 101 0 1024 -7 -2 128 -2 128 -2 128 -2 128 -5 128 -5 128 -4 128 -4 128 -2
f 102 0 1024 -7 +3 128 +3 128 +2 128 +2 128 +0 128 +0 128 +0 128 +0 128 +3
f 103 0 1024 -7 +7 128 +7 128 +5 128 +5 128 +3 128 +3 128 +3 128 +3 128 +7

; Amplitude tables
f 200 0 1024 7 1 128 0 128 0 127 0 1 1 128 0 128 0 127 0 1 1 128 0 127 0 1 1
f 201 0 1024 7 0 127 0 1 1 127 0 1 1 128 0 127 0 1 1 127 0 1 1 128 0 127 0 1 1 127 0 1 1
f 202 0 1024 7 1 127 0 1 1 127 0 1 1 127 0 1 1 127 0 1 1 127 0 1 1 127 0 1 1 127 0 1 1 127 0 1
f 203 0 1024 7 1 1024 0
; f204 0 1024 7 1 512 0 511 0 1 1

; Note list
i 1 0 10 6.00 1 2
s
i 2 0 10
s
i 3 0 13
i 4 0 13 101 1 .5  200 202 1.5
i 4 . .  102 0 .5  200 201 1
i 4 . .  103 0 .5  200 201 1
i 4 . .  100 0 .25 200 200 2
e
</CsScore>
</CsoundSynthesizer>
