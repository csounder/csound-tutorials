<CsoundSynthesizer>
<CsOptions>
-odac -d
</CsOptions>
<CsInstruments>
; 2112.csd: A Granular Texture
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
iafno     ftgen     3, 0, gisize, 5, .1, gisize, 1
loop:
irow      =         i(krow)
ip1       tablei    irow, 3
iftnum    =         gifn0+i(krow)
iraw      ftgen     6, 0, gisize+1, 21, 10, 1, ip1 ; RANDOM VALUES, WEIBULL DISTRIBUTION
iafno     ftgen     iftnum, 0, gisize+1, 18, 6, 1, 0, gisize-1 ; THE SAME, SCALED TO 1
krow      =         krow + 1
          if        krow>=gisize goto end
          reinit    loop
end:
          endin

          instr     2                 ; ORBIT AND WAVEFORM GENERATOR
inote     =         cpspch(p4)
iamp      =         .5
; SET AN ASCENDING ORBIT TO INDEX THE SURFACE
kamp1     expseg    .5, .5, .000001
kamp2     randi     .3, .4, p5
kamp      =         kamp1 + kamp2 + .3
kradius   expon     .4, p3, .3
kx        oscili    kradius+ .1*kamp2, inote, 1 ; SINE
ky        expseg    .99, .2, .3,p3-.2, .01
; MAP THE ORBIT THROUGH THE SURFACE
; TABLE INDEXES
kfndown   =         int(ky*gisize) + gifn0
kfnup     =         int(1+ky*gisize) + gifn0
kndx      =         kx                ; NORMALIZED 0 TO 1
; TABLE READ
azdown    tableikt  kndx,kfndown, 1, .5
azup      tableikt  kndx,kfnup, 1, .5
; LINEAR INTERPOLATION
ay        upsamp    frac(ky*gisize)
az        =         (1-ay)*azdown + ay*azup
az        tone      az, 500
; FINAL OUTPUT & ENDIN
          outall    iamp*az*kamp*3
          endin
</CsInstruments>
<CsScore>
f1   0  8193  10 1       ; sine wave from -1 to 1, for the index
f2   0  8193  19 1 1 0 1 ; sine wave from 0 to 1, for the table number

; ins  strt  dur
i 1    0     .01
; ins  strt   dur    pch   seed
i 2    0.1    1.667  5.00  0.24
i 2    1.433  1.667  5.00  0.43
i 2    1.767  1.667  5.00  0.23
i 2    2.767  1.667  5.00  0.96
i 2    3.767  1.667  5.00  0.01
i 2    4.1    1.667  5.00  0.27
i 2    4.767  1.667  5.00  0.72
i 2    6.1    10     5.00  0.54
i 2    6.14   10     5.00  0.73
</CsScore>
</CsoundSynthesizer>
