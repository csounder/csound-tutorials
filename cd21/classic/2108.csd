<CsoundSynthesizer>
<CsOptions>
-odac -d
</CsOptions>
<CsInstruments>
; 2108.csd: A Surface of Cosine Series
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
iafno     ftgen     3, 0, gisize+1 , 19, .5, 1, 0, 1
loop:
irow      =         i(krow)
imult     tablei    irow, 3
iftnum    =         gifn0+i(krow)
iafno     ftgen     iftnum, 0, gisize+1 , 11, 50, 1, imult
krow      =         krow + 1
if        krow      >= gisize + 2 goto end
          reinit    loop
end:
          endin

          instr     2                 ; ORBIT AND WAVEFORM GENERATOR
inote     =         p4
iamp      =         .5
; SET A SPIRAL OF KRADIUS TO INDEX THE SURFACE
kradius   linen     .5, .5, p3, p3-1
kx        oscili    kradius, inote, 1 ; SINE
ky        oscili    kradius, inote, 2, 1/4 ; COSINE
; MAP THE ORBIT THROUGH THE SURFACE
; TABLE INDEXES
kfndown   =         int(ky*gisize) + gifn0
kfnup     =         int(1+ky*gisize) + gifn0
kndx      =         kx                ; NORMALIZED 0 TO 1
; TABLE READ
azdown    tableikt  kndx,kfndown, 1, .5, 1
azup      tableikt  kndx,kfnup, 1, .5, 1
; LINEAR INTERPOLATION
ay        upsamp    frac(ky*gisize)
az        =         (1-ay)*azdown + ay*azup
; FINAL OUTPUT & ENDIN
          outall    iamp*az
          endin
</CsInstruments>
<CsScore>
f1   0  8193  10 1       ; sine wave from -1 to 1, for the index
f2   0  8193  19 1 1 0 1 ; sine wave from 0 to 1, for the table number

; ins  strt  dur
i 1    0     .01
; ins  strt  dur  freq
i 2    .1    2    100
i 2    2.1   2    200
i 2    4.1   4    400
</CsScore>
</CsoundSynthesizer>
