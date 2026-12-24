<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; mod-scan-toot13b.csd: Scanned Toot 13: One String, Two Readers
; Richard Boulanger, after Paris Smaragdis. From The Csound Catalog: Dr.B's Models: Synthesis and Generative. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; Plain scan synthesis
          instr     1
a0        =         0
          scanu     1, .01, 6, 2, 3, 4, 5, 2, .1, .1, -.01, .1, .5, 0, 0, a0, 0, 0
a1        scans     ampdb(p4), cpspch(p5), 7, 0
          outall    a1/48188
          endin

; Scan synthesis with audio injection and dual scan paths
          instr     2
iamp      =         ampdb(p4)
iamp      =         iamp*.5
a0        soundin   "samp_hellorcb.aif"
a0        =         a0*32768
a1        =         a0/20000
          scanu     1, .01, 6, 2, 13, 14, 5, 2, .01, .05, -.05, .1, .5, 0, 0, a1, 0, 0
a1        scans     iamp, cpspch(p5), 7, 0
a2        scans     iamp, cpspch(p5)*1.01, 17, 0
          outall    (a1+a2+(a0*.3))/48188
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
f 17 0 128 -23 "128-spiral-8x16x128x2x1over2"
; Spring matrices
f 3 0 16384 -23 "128-string"
f 13 0 16384 -23 "128x8-cylinder"

; Note list
i 2 0 6  63 6.00
i 2 7 10 63 7.00
s
i 1 0 6  86 6.00
i 1 7 10 86 7.00
e
</CsScore>
</CsoundSynthesizer>
