<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; 3306.csd: Create a Score
; Brian Evans. From The Csound Book, CD-ROM chapter 33. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          instr     1                 ; ONE LINE THROUGH THE MANDELBROT SET
ixmid     =         p4                ; THE MIDDLE OF THE LINE
iypoint   =         p5
isize     =         p6                ; ITS LENGTH
imax      =         p7                ; MAXIMUM ITERATION
ires      =         p8                ; NUMBER OF POINTS
ipcount   =         p9                ; PITCHES IN THE TABLE
itime     =         p10               ; SECONDS FOR EACH POINT
iprevious =         1000
istart    =         0
icount    =         0
while icount < ires do
ireal     =         ixmid-.5*isize+icount*isize/ires
ix        =         0
iy        =         0
in        =         0
; Z = Z^2 + LAMBDA, UNTIL Z ESCAPES
while (in < imax) && (ix*ix+iy*iy < 4) do
ixnew     =         ix*ix-iy*iy+ireal
iy        =         2*ix*iy+iypoint
ix        =         ixnew
if ix*ix+iy*iy < 4 then
in        =         in+1
endif
od
; A NEW NOTE ONLY WHEN THE NUMBER CHANGES
if in != iprevious then
          prints    "i 2 %7.3f 12 %g %d\n", istart, p11, in%ipcount
          event_i   "i", 2, istart, 12, p11, in%ipcount, p12
iprevious =         in
endif
istart    =         istart+itime
icount    =         icount+1
od
          endin

          instr     2                 ; ONE PLUCKED STRING
ipitch    table     p5, 1             ; PITCH FROM THE TABLE
kenv      expseg    1, 1, 1, 11.5, .0001
asig      pluck     ampdb(p4-90)*kenv, cpspch(ipitch), cpspch(ipitch), 0, 1
          outch     1, asig*(1-p6), 2, asig*p6
          endin
</CsInstruments>
<CsScore>
f1   0  32    -2 6.00 6.02 6.04 6.05 6.07 6.09 6.11 7.00 7.02 7.04 7.05 7.07 7.09 7.11 8.00 8.02 8.04 8.05 8.07 8.09 8.11 9.00 9.02 9.04 9.05 9.07 9.09 9.11 ; FOUR OCTAVES OF C MAJOR

; ACROSS THE WHOLE SET
; ins  strt  dur  xmid    ypoint  size   max  points  pitches  time  db  pan
i 1    0     1    -.5     .3      3      255  100     28       .15   81  .5
i 1    0     1    -.5     -.65    3      255  50      28       .3    81  .2

; A SMALL REGION, NEAR THE VALLEY BETWEEN THE TWO LARGEST PARTS
; ins  strt  dur  xmid    ypoint  size   max  points  pitches  time  db  pan
i 1    22    1    -.7453  .1127   .0065  255  100     28       .15   81  .5
i 1    22    1    -.7453  .1131   .0065  255  50      28       .3    81  .8
f0 50
</CsScore>
</CsoundSynthesizer>
