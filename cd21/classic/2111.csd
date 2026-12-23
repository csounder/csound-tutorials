<CsoundSynthesizer>
<CsOptions>
-odac -d
</CsOptions>
<CsInstruments>
; 2111.csd: A Dense Drone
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
iafno     ftgen     3, 0, gisize+1 , 9, 1, 1, 270
loop:
irow      =         i(krow)
imult     tablei    irow, 3
iftnum    =         gifn0+i(krow)
iafno     ftgen     iftnum, 0, gisize+1 , 11, 30, 1, imult*1.15
krow      =         krow + 1
if        krow      >= gisize + 2 goto end
          reinit    loop
end:
          endin

          instr     2                 ; ORBIT AND WAVEFORM GENERATOR
inote     =         cpspch(p4)
iamp      =         .3
ixcenter  =         p5
iycenter  =         p6
; SET A SPIRAL OF KRADIUS AND CENTER (P5,P6) TO INDEX THE SURFACE
kamp      linen     1, p3/3, p3, p3/3
kradius   oscil     .3, .2, 2
kx        oscili    kradius, inote*.999, 1 ; SINE
ky        oscili    kradius, inote*1.001, 2, 1/4 ; COSINE
ky        =         ky+(1-2*kradius)/2+ (iycenter-.5)
; MAP THE ORBIT THROUGH THE SURFACE
; TABLE INDEXES
kfndown   =         int(ky*gisize) + gifn0
kfnup     =         int(1+ky*gisize) + gifn0
kndx      =         kx                ; NORMALIZED 0 TO 1
; TABLE READ
azdown    tableikt  kndx,kfndown, 1, ixcenter, 1
azup      tableikt  kndx,kfnup, 1, ixcenter, 1
; LINEAR INTERPOLATION
ay        upsamp    frac(ky*gisize)
az        =         (1-ay)*azdown + ay*azup
; FINAL OUTPUT & ENDIN
          outall    iamp*az*kamp
          endin
</CsInstruments>
<CsScore>
f1   0  8193  10 1       ; sine wave from -1 to 1, for the index
f2   0  8193  19 1 1 0 1 ; sine wave from 0 to 1, for the table number

; ins  strt  dur
i 1    0     .01
; ins  strt  dur  pch   xcenter  ycenter
i 2    .1    2    5.07  .5       .5
i 2    2.1   4    6.01  .5       .5

; THE SAME SURFACE WITH SIX DIFFERENT ORBITS
; ins  strt  dur  pch   xcenter  ycenter
i 2    6.5   18   6.00  0.5      0.5
i 2    8     18   5.00  0.45     0.48
i 2    8.9   18   6.00  0.63     0.6
i 2    9.8   18   5.00  0.21     0.59
i 2    11.3  18   6.00  0.12     0.64
i 2    11.5  18   6.00  0.94     0.4
</CsScore>
</CsoundSynthesizer>
