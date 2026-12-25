<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; bkx-scan-mask.csd: Scanned Strings Mask a Spectrum
; Unknown author. From The Csound Catalog: Books, Concerts and Workshops. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

giTableKP2 ftgen     100, 0, -128, 2, 0
giTableKV2 ftgen     101, 0, -128, 2, 0

giTableKP3 ftgen     1000, 0, -128, 2, 0
giTableKV3 ftgen     1001, 0, -128, 2, 0

giTableMorf ftgen     2001, 0, -128, 2, 0

          instr     1

imod      =         p4                                          ; degree of midification (0-1)
ifftsize  =         128
ioverlap  =         ifftsize / 4
iwinsize  =         ifftsize
iwinshape =         1                                           ; von-Hann window

Sfile     =         "sp_hamletM.aif"
; ain       soundin Sfile

ain       pinker

a0        init      0
irate     =         .1

kp2[]     init      128
kv2[]     init      128

kp3[]     init      128
kv3[]     init      128

; scanu2 init,irate,ifndisplace,ifnmass,ifnmatrix,ifncentr,ifndamp, kmass,kmtrxstiff,kcentr,kdamp,ileft,iright,kpos,kdisplace,ain,idisp,id
          scanu2    1, irate*1, 6, 2, 3, 4, 5, 2, 9, .01, .01, .1, .9, 0, 0, a0, 0, 2

          scanu2    1, irate/5, 6, 2, 3, 4, 5, 1, 6, .03, .09, .4, .5, 0, 0, a0, 0, 3

; ar scans kamp, kfreq, ifntraj, id
; a1 scans ampdbfs(p4), cpsmidinn(p5), 7, 2

kp2, kv2  scanmap   2, 8, 2
kp3, kv3  scanmap   3, 2, 2

; printks "kp[64] = %5.2f, kv[14] = %5.2f, kv[44] = %5.2f, kv[74] = %5.2f, kv[104] = %5.2f\n", .1,kp[64],kv[14],kv[44],kv[74],kv[104]

km[]      init      128

kmorf     linseg    0, p3*.2, 0, p3*.2, 1, p3*.2, 1, p3*.2, 0, p3*.2, 0 ; mixing the two surfaces
; when 0 we get kp3 - when 1 we get kp2

km        =         (kmorf * abs(kp2)) + ((1 - kmorf) * abs(kp3))

          copya2ftab km, giTableMorf

fftin     pvsanal   ain, ifftsize, ioverlap, iwinsize, iwinshape ; fft-analysis of file
fmask     pvsmaska  fftin, giTableMorf, imod
aout      pvsynth   fmask                                       ; resynthesize
          outs      aout*.68, aout*.68
          endin
</CsInstruments>
<CsScore>
; Initial displacement condition
f 1 0 128 10 1  ; sine hammer
; f1 0 128 -7 0 64 1 64 0 ; ramp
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

; Initial velocity - (displacement, vel, and acceleration)
; Acceleration is from stiffness matrix pos effect - increases acceleration
f 6 0 128 -7 .01 128 .01  ; uniform initial velocity

; Trajectories
f 7 0 128 -5 .001 128 128

i 1 0 20 .3
</CsScore>
</CsoundSynthesizer>
