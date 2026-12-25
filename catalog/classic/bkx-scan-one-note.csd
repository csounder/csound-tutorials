<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; bkx-scan-one-note.csd: Scanned Toot: Slow and Low
; Unknown author. From The Csound Catalog: Books, Concerts and Workshops. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          instr     1

a0        =         0
; scanu init, irate, ifnvel, ifnmass, ifnstif, ifncentr, ifndamp, kmass, kstif, kcentr, kdamp, ileft, iright, kpos, kstrngth, ain, idisp, id
          scanu     1, .01, 6, 2, 3, 4, 5, 2, .1, .1, -.01, .1, .5, 0, 0, a0, 1, 2
; ar scans kamp,      kfreq,      ifntraj, id
asig      scans     ampdb(p4), cpsmidinn(p5), 7, 2
asig      dcblock2  asig
asig      lowpass2  asig, 5000, 1
asig      clip      asig, 0, .5
          outall    asig*2.3
          endin
</CsInstruments>
<CsScore>
; Initial condition
f 1 0 128 -7 0 64 1 64 0

; Masses
f 2 0 128 -7 1 128 .1

; Spring matrices
f 3 0 16384 -23 "string-128.matrix"

; Centering force
f 4 0 128 -7 .001 128 .1

; Damping
f 5 0 128 -7 10 128 .1

; Initial velocity
f 6 0 128 -7 .01 128 .001

; Trajectories
f 7 0 128 -5 .001 64 127 64 .001

; Note list
i 1 0 4 -6 24
i 1 4 4 -6 48
i 1 8 6 -6 60
e
</CsScore>
</CsoundSynthesizer>
