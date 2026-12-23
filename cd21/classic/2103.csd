<CsoundSynthesizer>
<CsOptions>
-odac -d
</CsOptions>
<CsInstruments>
; 2103.csd: A Sinusoidal Surface
; Josep M. Comajuncosas. From The Csound Book, CD-ROM chapter 21. Classic style.

sr        =         44100
ksmps     =         1
nchnls    =         2
0dbfs     =         1

gisize    =         256               ; NUMBER AND SIZE OF THE TABLES
gifn0     =         301               ; THE FIRST TABLE OF THE SURFACE
          instr     1                 ; SURFACE GENERATOR
p3        =         .01
krow      init      0
; FILL ISIZE TABLES OF SIZE ISIZE TO CREATE THE SURFACE
loop:
iftnum    =         gifn0+i(krow)
iafno     ftgen     iftnum, 0, gisize , 9, 1, 1, 90 ; X=COS()
krow      =         krow + 1
if        krow      >= gisize + 2 goto end
          reinit    loop
end:
          endin

          instr     2                 ; ORBIT AND WAVEFORM GENERATOR
inote     =         p4
iamp      =         .5
; SET A SPIRAL OF KRADIUS TO INDEX THE SURFACE
kradius   linseg    .05, p3/2, .45, p3/2, .05
kx        oscili    kradius, inote, 1 ; SINE
ky        oscili    kradius, inote, 1, 1/4 ; COSINE
; NOTICE THAT THE SPIRAL IS CENTERED AT (.5,.5)
; BECAUSE FN1 GOES FROM 0 TO 1
; MAP THE ORBIT THROUGH THE SURFACE
; TABLE INDEXES
kfnup     =         int(1+ky*gisize) + gifn0
kfndown   =         int(ky*gisize) + gifn0
kndxleft  =         int(kx*gisize)
kndxright =         int(1+kx*gisize)
; TABLE READ
azuplf    tablera   kfnup, kndxleft, 0
azdownlf  tablera   kfndown, kndxleft, 0
azuprg    tablera   kfnup, kndxright, 0
azdownrg  tablera   kfndown, kndxright, 0
; 2D LINEAR INTERPOLATION
ax        upsamp    frac(kx*gisize)
ay        upsamp    frac(ky*gisize)
az        =         (1-ax)*ay*azuplf+(1-ax)*(1-ay)*azdownlf+ax*ay*azuprg+ax*(1-ay)*azdownrg
; FINAL OUTPUT & ENDIN
          outall    iamp*az
          endin
</CsInstruments>
<CsScore>
f1   0  8193  19 1 1 0 1 ; sine wave from 0 to 1

; ins  strt  dur
i 1    0     .01
; ins  strt  dur  freq
i 2    .1    2    100
i 2    2.1   2    200
i 2    4.1   4    400
</CsScore>
</CsoundSynthesizer>
