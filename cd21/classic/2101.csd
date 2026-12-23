<CsoundSynthesizer>
<CsOptions>
-odac -d
</CsOptions>
<CsInstruments>
; 2101.csd: An Inclined Plane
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
iafno     ftgen     iftnum, 0, gisize , 3, 0, 1, 0, 1 ; Y=X
krow      =         krow + 1
if        krow      >= gisize + 2 goto end ; 2 EXTRA TABLES...
          reinit    loop
end:
          endin

          instr     2                 ; ORBIT AND WAVEFORM GENERATOR
inote     =         p4
iamp      =         .5
; SET A CIRCULAR ORBIT TO INDEX THE SURFACE
kx        oscili    .5, inote, 1      ; SINE
ky        oscili    .5, inote, 1, 1/4 ; COSINE
; NOTICE THE ORBIT IS CENTERED AT (.5,.5)
; ALSO, THE FINAL AMPLITUDE MUST BE MULTIPLIED BY 2
; MAP THE ORBIT THROUGH THE SURFACE
; TABLE INDEXES
kfn       =         int(ky*gisize) + gifn0
kndx      =         int(kx*gisize)
; TABLE READ
az        tablera   kfn, kndx, 0
; FINAL OUTPUT & ENDIN
          outall    2*iamp*az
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
