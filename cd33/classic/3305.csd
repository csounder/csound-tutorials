<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; 3305.csd: Score 4: Six Notes, Pythagorean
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
asig      pluck     ampdb(p4-90)*kenv, ipitch, ipitch, 0, 1
          outch     1, asig*(1-p6), 2, asig*p6
          endin
</CsInstruments>
<CsScore>
f1   0  32    -2 98.0 110.75 124.03 147.0 165.38 186.05 196.0 220.5 248.06 294.0 330.75 372.1 392.0 441.0 496.13 588.0 661.50 744.19 784.0 882.0 992.25 1176.0 1323.0 1488.38 ; THE PITCHES

; ins  strt  dur  xmid   ypoint  size  max  points  pitches  time  db  pan
i 1    0     1    .3515  .42073  .001  255  480     24       .125  75  .1
i 1    0     1    .3515  .42057  .001  255  480     24       .125  75  .37
i 1    0     1    .3515  .42023  .001  255  480     24       .125  75  .63
i 1    0     1    .3515  .42007  .001  255  480     24       .125  75  .9
f0 72
</CsScore>
</CsoundSynthesizer>
