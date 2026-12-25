<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; mv3-quad-scans.csd: Four Scans of One String
; Giorgio Zucco. From The Csound Catalog: Catalog 3.0: Models. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; Esempio Cap.10.9_quadra scans

          instr     1

iamp      =         1*p5/127
ifrq      =         cpsmidinn(p4)
irate     =         0.01    ; controller 1, .01 to .2
kmass     init      12.5    ; controller 2, 5 to 20
kstif     init      0.505   ; controller 3, .01 to 1
kcentr    init      0.5     ; controller 4, 0 to 1
kdamp     init      -0.495  ; controller 5, -1 to .01
ifnvel    =         6
ifnmass   =         2
ifnstif   =         3
ifnctr    =         4
ifndamp   =         5
ileft     =         .5
iright    =         .5
kpos      =         0
ky        =         0
ain       =         0
idisp     =         1
id        =         2

          scanu     1, irate, ifnvel, ifnmass, ifnstif, ifnctr, ifndamp, kmass, kstif, kcentr, kdamp, ileft, iright, kpos, ky, ain, idisp, id

a1        scans     iamp, ifrq, 7, id
a2        scans     iamp, ifrq*2, 8, id
a3        scans     iamp, ifrq, 9, id
a4        scans     iamp, ifrq*1.5, 10, id

asum1     sum       a2, a3
asum2     sum       a4, a1

kadsr     mxadsr    1, 1, .2, 1
          outs      asum1*kadsr, asum2*kadsr

          endin
</CsInstruments>
<CsScore>
f 1 0 128 10 1
; Initial condition
; f1 0 128 7 0 64 1 64 0
; Masses
f 2 0 128 -7 1 128 1
; Spring matrices
f 3 0 16384 -23 "cylinder-128x8"
; Centering force
f 4 0 128 -7 0 128 2
; Damping
f 5 0 128 -7 1 128 1
; Initial velocity
f 6 0 128 -7 0 128 0
; Trajectories
f 7 0 128 -5 .001 128 128
f 8 0 128 -7 0 128 128
f 9 0 128 -5 1 32 127 32 64 32 127 32 1
f 10 0 128 -7 0 64 127 64 0

; a phrase for the keyboard: p4 = MIDI key, p5 = velocity
i 1 0   0.66 48 100
i 1 0.6 0.66 55 80
i 1 1.2 0.66 60 90
i 1 1.8 0.66 63 85
i 1 2.4 0.66 67 95
i 1 3   0.66 72 110
i 1 3.6 0.66 70 90
i 1 4.2 1.32 67 80
i 1 5.4 3    48 85
i 1 5.4 3    60 85
i 1 5.4 3    63 85
i 1 5.4 3    67 85
e
</CsScore>
</CsoundSynthesizer>
