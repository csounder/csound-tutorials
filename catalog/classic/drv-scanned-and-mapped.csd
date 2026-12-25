<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; drv-scanned-and-mapped.csd: One String, Two Ways to Listen
; Richard Boulanger. From The Csound Catalog: The External Drive: One Last Pass. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          instr     scan
a0        init      0
irate     =         .1

kp[]      init      128
kv[]      init      128

giTableKP ftgen     100, 0, -128, 2, 0
giTableKV ftgen     101, 0, -128, 2, 0

; scanu init, irate, ifndisplace, ifnmass, ifnmatrix, ifncentr, ifndamp, kmass,
; kmtrxstiff, kcentr, kdamp, ileft, iright, kpos, kdisplace, ain, idisp, id
          scanu2    1, irate, 6, 2, 3, 4, 5, 2, 9, .01, .01, .1, .9, 0, 0, a0, 1, 2

kp, kv    scanmap   2, 3000, 20

          copya2ftab kp, giTableKP
          copya2ftab kv, giTableKV

; ar scans kamp, kfreq, ifntraj, id
a1        scans     ampdbfs(p4), cpsmidinn(p5), 7, 2
; a1 oscil ampdbfs(p4)*kv[34], (cpsmidinn(p5))+portk(kp[34],.3)
a2        oscil     ampdbfs(p4)*kv[64], (cpsmidinn(p5))+portk(kp[64], .3)

          outs      a1*3, a2*3
          endin
</CsInstruments>
<CsScore>
; Initial displacement condition
; f1 0 128 -7 0 64 1 64 0 ; ramp
f 1 0 128 10 1  ; sine hammer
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

; Initial velocity - (displacement, vel, and acceleration
; Acceleration is from stiffness matrix pos effect - increases acceleration
f 6 0 128 -7 .01 128 .01  ; uniform initial velocity

; Trajectories
f 7 0 128 -5 .001 128 128

i "scan" 0 14 -12 60
</CsScore>
</CsoundSynthesizer>
