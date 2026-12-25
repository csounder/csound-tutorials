<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; rcb-choir-scanned.csd: Two Ways to Scan a Choir
; Paris Smaragdis. From The Csound Catalog: Processing Studies. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; Paris Smaragdis Models
; Plain scanned syntnesis
          instr     1
a0        soundin   "perotin.aif"
a0        =         a0*32768
a0        =         a0/30000
          scanu     1, .01, 6, 2, 3, 4, 5, 2, .1, .1, -.01, .1, .5, 0, 0, a0, 1, 0
a1        scans     ampdb(p4), cpspch(p5), 7, 0
          outall    a1/273067
          endin

; Scan synthesis with audio injection and dual scan paths
          instr     2
iamp      =         ampdb(p4)
iamp      =         iamp*.5
a0        soundin   "perotin.aif"
a0        =         a0*32768
a0        =         a0/30000
          scanu     1, .01, 6, 2, 13, 14, 5, 2, .01, .05, -.05, .1, .5, 0, 0, a0, 1, 0
a1        scans     iamp, cpspch(p5), 7, 0
a2        scans     iamp, cpspch(p5)*1.01, 17, 0
          outall    (a1+a2+(a0*.1))/273067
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
f 17 0 128 -23 "spiral-8x16x128x2x1over2"
; Spring matrices
f 3 0 16384 -23 "string-128"
f 13 0 16384 -23 "cylinder-128x8"

; Note list
i 1 0 6  86 6.00
i 1 7 10 86 7.00
s
i 2 0 6  63 6.00
i 2 7 10 63 7.00
e
</CsScore>
</CsoundSynthesizer>
