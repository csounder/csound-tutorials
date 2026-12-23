<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; 3302.csd: Score 1: Quarter Tones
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
f1   0  128   -2 6.070 6.075 6.080 6.085 6.090 6.095 6.100 6.105 6.110 6.115 7.000 7.005 7.010 7.015 7.020 7.025 7.030 7.035 7.040 7.045 7.050 7.055 7.060 7.065 7.070 7.075 7.080 7.085 7.090 7.095 7.100 7.105 7.110 7.115 8.000 8.005 8.010 8.015 8.020 8.025 8.030 8.035 8.040 8.045 8.050 8.055 8.060 8.065 8.070 8.075 8.080 8.085 8.090 8.095 8.100 8.105 8.110 8.115 9.000 9.005 9.010 9.015 9.020 9.025 9.030 9.035 9.040 9.045 9.050 9.055 9.060 9.065 9.070 9.075 9.080 9.085 9.090 9.095 9.100 9.105 9.110 9.115 10.000 10.005 10.010 10.015 10.020 10.025 10.030 10.035 10.040 10.045 10.050 10.055 10.060 10.065 ; THE PITCHES

; ins  strt  dur  xmid   ypoint  size  max  points  pitches  time   db  pan
i 1    0     1    .3515  .42073  .001  255  500     96       .12    74  .1
i 1    0     1    .3515  .42057  .001  255  600     96       .1     74  .37
i 1    0     1    .3515  .42023  .001  255  700     96       .0857  74  .63
i 1    0     1    .3515  .42007  .001  255  800     96       .075   74  .9
f0 72
</CsScore>
</CsoundSynthesizer>
