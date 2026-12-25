<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; rcb-scanned-partials.csd: Partials Drive a Scanned String
; Unknown author. From The Csound Catalog: Processing Studies. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; scans.orc

          instr     1
a0        =         0
; scanu init, irate, ifnvel, ifnmass, ifnstif, ifncentr, ifndamp, kmass, kstif, kcentr, kdamp, ileft, iright, kpos, kstrngth, ain, idisp, id
          scanu     1, .01, 6, 2, 3, 4, 5, 2, .1, .1, -.01, .1, .5, 0, 0, a0, 1, 2
; ar scans kamp,      kfreq,      ifntraj, id

ktimpnt   line      0, p3, 1.15
kfreq, kamp pvread    ktimpnt, "hamlet.pvc", p4
; a1  scans ampdb(p4), cpspch(p5), 7,       2
a1        scans     kamp*1500, kfreq, 7, 2
          outall    a1*.0098
          endin

; scans.orc
</CsInstruments>
<CsScore>
; scans.sco
; Initial condition
f 1 0 128 7 0 64 .5 64 .2

; Masses
f 2 0 128 -7 .2 128 5

; Spring matrices
f 3 0 16384 -23 "string-128"

; Centering force
f 4 0 128 -7 0 16 2 56 0 56 2

; Damping
f 5 0 128 -7 1 128 6

; Initial velocity
f 6 0 128 -7 0 128 0

; Trajectories
f 7 0 128 -5 .001 128 128

; Note list
i 1 0 4 8
i . . . 11
i . . . 6
i . . . 20
i . + 2 3
i . . . 6
i . . . 10

i 1 0 8 6.00
i 1 6 7 7.00

e
; scans.sco
</CsScore>
</CsoundSynthesizer>
