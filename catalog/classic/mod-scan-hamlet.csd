<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; mod-scan-hamlet.csd: Hamlet Shakes the String
; Richard Boulanger, after Paris Smaragdis. From The Csound Catalog: Dr.B's Models: Synthesis and Generative. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          instr     2
iamp      =         ampdb(p4)
iamp      =         iamp*.5
a0        soundin   "sp_hamlet.aif"
a0        =         a0*32768
; a0    in
a1        =         a0/20000
          scanu     1, .01, 6, 2, 33, 44, 5, 2, .01, .05, -.05, .1, .5, 0, 0, a1, 1, 0
a2        scans     iamp, cpspch(p5), 7, 0
a3        scans     iamp, cpspch(p5)*1.01, 77, 0
          outall    (a3+a2+(a0*.26))/32768
          endin
</CsInstruments>
<CsScore>
; Initial condition
f 1 0 128 7 0 64 1 64 0
; Masses
f 2 0 128 -7 1 128 1
; Spring matrices
f 33 0 16384 -23 "cylinder-128x8"
; Centering force
f 44 0 128 -7 2 64 0 64 2
; Damping
f 5 0 128 -7 1 128 1
; Initial velocity
f 6 0 128 -7 -.0 128 .0
; Trajectories
f 7 0 128 -5 .001 128 128
f 77 0 128 -23 "spiral-8x16x128x2x1over2"

; Note list
i 2 0  5 63 6.00
i 2 6  5 60 7.00
i 2 10 5 60 8.00
i 2 14 7 60 5.00
</CsScore>
</CsoundSynthesizer>
