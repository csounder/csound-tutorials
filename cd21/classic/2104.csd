<CsoundSynthesizer>
<CsOptions>
-odac -d
</CsOptions>
<CsInstruments>
; 2104.csd: The Same Surface with tableikt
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
iafno     ftgen     iftnum, 0, gisize+1 , 9, 1, 1, 90 ; X=COS()
krow      =         krow + 1
if        krow      >= gisize + 2 goto end
          reinit    loop
end:
          endin

          instr     2                 ; ORBIT AND WAVEFORM GENERATOR
inote     =         p4
iamp      =         .5
; SET A CIRCULAR ORBIT TO INDEX THE SURFACE
kradius   linseg    .05, p3/2, .5, p3/2, .05
kx        oscili    kradius, inote, 1 ; SINE (-1 TO 1 COMPENSATED WITH TABLE XOFF)
ky        oscili    kradius, inote, 2, 1/4 ; COSINE (0 TO 1 HERE)
; MAP THE ORBIT THROUGH THE SURFACE
; TABLE INDEXES
kfn       =         int(ky*gisize/2) + gifn0
kndx      =         kx
; TABLE READ
az        tableikt  kndx,kfn, 1,.5, 1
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
