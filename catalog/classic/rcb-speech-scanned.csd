<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; rcb-speech-scanned.csd: A Voice Shakes a Scanned String
; Unknown author. From The Csound Catalog: Processing Studies. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

garvb     init      0
          instr     2
iamp      =         ampdb(p4)
iamp      =         iamp*.5
irvbsnd   =         10
ipan      =         p5
a0        soundin   "hamlet.aif"
a0        =         a0*32768
a1        =         a0/30000
; scanu init,irate,ifnvel,ifnmass,ifnstif,ifncentr,ifndamp,kmass,kstif,kcentr,kdamp,ileft,iright,kx,ky,ain,idisp,id

          scanu     1, .01, 6, 2, 33, 44, 5, 2, .01, .05, -.05, .1, .5, 0, 0, a1, 1, 0
; ar   scans kamp, kfreq,ifntraj,id[, korder]
kenv      linen     iamp, 1, p3, 1
a2        scans     kenv, cpspch(p5), 7, 0
a3        scans     kenv, cpspch(p5)*1.01, 77, 0
aout      =         a3+a2+(a0*.1)
          outs      (aout*ipan)/93623, (aout*(1-ipan))/93623
garvb     =         garvb+(aout*irvbsnd)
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

i 2 0 5 63 6.00 .1

i 2 4 7 60 7.00 .5

i 2 6 15 50 6.00 .1

i 2 10 5 60 8.00 .3

i 2 12 6 60 6.00 .4

i 2 15 7 60 5.50 .9

i 2 17 7 60 5.00 .7
</CsScore>
</CsoundSynthesizer>
