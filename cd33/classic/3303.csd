<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; 3303.csd: Score 2: Chromatic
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
f1   0  64    -2 6.07 6.08 6.09 6.10 6.11 7.00 7.01 7.02 7.03 7.04 7.05 7.06 7.07 7.08 7.09 7.10 7.11 8.00 8.01 8.02 8.03 8.04 8.05 8.06 8.07 8.08 8.09 8.10 8.11 9.00 9.01 9.02 9.03 9.04 9.05 9.06 9.07 9.08 9.09 9.10 9.11 10.00 10.01 10.02 10.03 10.04 10.05 10.06 ; THE PITCHES

; ins  strt  dur  xmid   ypoint  size  max  points  pitches  time    db  pan
i 1    0     1    .3515  .42073  .001  255  240     48       .25     76  .1
i 1    0     1    .3515  .42057  .001  255  300     48       .2      76  .37
i 1    0     1    .3515  .42023  .001  255  360     48       .16667  76  .63
i 1    0     1    .3515  .42007  .001  255  420     48       .1428   76  .9
f0 72
</CsScore>
</CsoundSynthesizer>
