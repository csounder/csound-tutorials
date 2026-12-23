<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; 3307.csd: Three Lines: Pitch, Dynamics, Timbre
; Brian Evans. From The Csound Book, CD-ROM chapter 33. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          instr     1                 ; CALCULATE A LINE, AND KEEP IT IN A TABLE
icount    =         0
while icount < p7 do
ireal     =         p4-.5*p6+icount*p6/p7
ix        =         0
iy        =         0
in        =         0
while (in < 255) && (ix*ix+iy*iy < 4) do
ixnew     =         ix*ix-iy*iy+ireal
iy        =         2*ix*iy+p5
ix        =         ixnew
if ix*ix+iy*iy < 4 then
in        =         in+1
endif
od
          tableiw   in, icount, p8
icount    =         icount+1
od
          endin

          instr     2                 ; PLAY THREE LINES AS NOTES
icount    =         0
iprevious =         1000
while icount < p4 do
in        table     icount, 2         ; THE FIRST LINE: PITCH
idyn      table     icount, 3         ; THE SECOND: DYNAMICS, 18 STEPS OF 1.5 DB
indx      table     icount, 4         ; THE THIRD: FM INDEX, 0 TO 7
if in != iprevious then
          event_i   "i", 3, icount*p5, 3, p6-(idyn%18)*1.5, in%28, (indx%15)*.5, icount/p4
iprevious =         in
endif
icount    =         icount+1
od
          endin

          instr     3                 ; FREQUENCY MODULATION
ipitch    table     p5, 1
kenv      expseg    .001, .01, 1, p3-.01, .001
kindx     expseg    p6+.01, p3, .01
asig      foscili   ampdb(p4-90)*kenv, cpspch(ipitch+1), 1, 1.4, kindx, 5
          outch     1, asig*sqrt(1-p7), 2, asig*sqrt(p7)
          endin
</CsInstruments>
<CsScore>
f1   0  32    -2 6.07 6.09 6.11 7.00 7.02 7.04 7.06 7.07 7.09 7.11 8.00 8.02 8.04 8.06 8.07 8.09 8.11 9.00 9.02 9.04 9.06 10.07 10.09 10.11 11.00 11.02 11.04 11.06 ; FOUR OCTAVES OF G MAJOR
f2   0  512   -2 0                                                                       ; THREE EMPTY TABLES FOR THE LINES
f3   0  512   -2 0
f4   0  512   -2 0
f5   0  8192  10 1                                                                       ; SINE

; ins  strt  dur  xmid   ypoint  size  points  table
i 1    0     .1   .3515  .42057  .001  360     2
i 1    0     .1   .3515  .42073  .001  360     3
i 1    0     .1   .3515  .42023  .001  360     4
; ins  strt  dur  points  time  db
i 2    .1    1    360     .1    79
f0 40
</CsScore>
</CsoundSynthesizer>
