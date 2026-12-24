<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; man-xscans.csd: A Voice Shakes a Net of Springs
; Csound Reference Manual. From The Csound Catalog: Csound Reference Manual. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; the matrices can be found in /manual/examples

          instr     1                   ; Plain scanned syntnesis

a0        =         0
          xscanu    1, .01, 6, 2, "128x8-cylinder.XmatrxT", 4, 5, 2, .1, .1, -.01, .1, .5, 0, 0, a0, 0, 0
a1        xscans    .7, cpspch(p4), 7, 0, 1
          outs      a1*.002, a1*.002
          endin

          instr     2                   ; Scan synthesis with audio injection and dual scan paths
; tap the mic or sing to inject audio into the resonators

a0        diskin2   "fox.wav", 1, 0, 1  ; the live input
aa        =         a0
a0        =         a0/.8
          xscanu    1, .01, 6, 2, "128x8-grid.XmatrxT", 14, 5, 2, .01, .05, -.05, .1, .5, 0, 0, a0, 0, 0
a1        xscans    .5, cpspch(7.00), 7, 0, 1
a2        xscans    .5, cpspch(7.001), 77, 0, 1
          outs      (a1+a2)*.002, (a1+a2)*.002
          endin

          instr     3                   ; Vibrating structure with audio injection
; Tap the MIC - to inject audio into the resonators

a0        diskin2   "fox.wav", 1, 0, 1  ; the live input
aa        =         a0
a0        =         a0/.8
          xscanu    1, .01, 6, 2, "128-stringcircular.XmatrxT", 14, 5, 2, .01, .05, -.05, .25, .75, 0, 0, a0, 0, 1
          endin

          instr     4                   ; Modulated scanners

i1        bexprnd   5
i2        bexprnd   1
ko        oscil     i1, i2, 9
ka1       oscili    .5, .15*8, p7
ka2       oscili    .5, .15*8, p8
kf        oscili    1, .15, p4
kf        =         2^(kf/12)*p6*440+ko
a1        xscans    p9*ka1, kf+i1, 777, 1, 1
a2        xscans    p9*ka2, (kf+i1)*2.1, 77, 1, 1
          outs      (a1+a2)*.002, (a1+a2)*.002
          endin
</CsInstruments>
<CsScore>
; Initial condition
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
f 777 0 128 -23 "128-stringcircular"  ; ??
f 77 0 128 -23 "128-spiral-8x16x128x2x1over2.traj"
; Sine
f 9 0 16384 10 1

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

; Note list
i 1 0 10 6.00
s
i 2 1 10
s
i 3 1 23
i 4 1 23 101 1 .5  200 202 1.5
i 4 . .  102 0 .5  200 201 1
i 4 . .  103 0 .5  200 201 1
i 4 . .  100 0 .25 200 200 2
e
</CsScore>
</CsoundSynthesizer>
