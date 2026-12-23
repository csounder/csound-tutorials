<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; 702.csd: The Logistic Map
; Michael Gogins. From The Csound Book, CD-ROM chapter 7. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          instr     100               ; THE LOGISTIC MAP
ic        =         p4
icinc     =         (p5-p4)/p6
istep     =         0
nextc:
iy        =         .5                ; START EACH STEP AT THE SAME VALUE OF y
icount    =         0
attractor:                            ; ITERATE 100 TIMES TO FIND THE ATTRACTOR
iy        =         iy*ic*4*(1-iy)
          loop_lt   icount, 1, 100, attractor
icount    =         0
music:                                ; MAKE NOTES ONLY FROM THE ATTRACTOR
iy        =         iy*ic*4*(1-iy)
          event_i   "i", 1, (istep*p7+icount)*p8, .25, 6+iy*4, 60, 0
          loop_lt   icount, 1, p7, music
ic        =         ic+icinc          ; ITERATE c TO EXPLORE CHAOS
          loop_lt   istep, 1, p6, nextc
          endin

          instr     1                 ; FM INSTRUMENT. p4 IS A LINEAR OCTAVE, p5 IS IN DECIBELS
iattack   =         .02
irelease  =         .05
isustain  =         p3-(iattack+irelease)
          if        isustain > 0 goto longenvelope
isustain  =         .001
p3        =         iattack+isustain+irelease
longenvelope:
ifreq     =         cpsoct(p4)
iamp      =         ampdb(p5-80)*0.45
kindenv   expseg    .000001, iattack, 1, isustain, .125, irelease, .000001
aouta     foscili   iamp, ifreq, 1, 1.25, 5.4, 1
aoutb     foscili   iamp, ifreq*1.003, 1.004, 1.25, 5.4, 1
aout      =         (aouta+aoutb)*kindenv
          outch     1, aout*(1-p6)/2, 2, aout*(1+p6)/2
          endin
</CsInstruments>
<CsScore>
f1   0  4096  10 1 ; sine wave

; ins  strt  dur  c1   c2  steps  notes  pulse
i 100  0     0    .66  1   120    10     .03

e 38 ; time for the last notes
</CsScore>
</CsoundSynthesizer>
