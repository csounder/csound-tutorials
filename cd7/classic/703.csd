<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; 703.csd: On the Border of Chaos: c = .965
; Michael Gogins. From The Csound Book, CD-ROM chapter 7. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          instr     100
ic        =         p4
imax      =         ic                ; THE HIGHEST VALUE OF THE ATTRACTOR...
imin      =         4*ic*ic*(1-ic)    ; ...AND THE LOWEST
iy        =         .5
icount    =         0
attractor:
iy        =         iy*ic*4*(1-iy)
          loop_lt   icount, 1, 100, attractor
icount    =         0
music:
iy        =         iy*ic*4*(1-iy)
ioctave   =         6+(iy-imin)/(imax-imin)*6 ; SIX OCTAVES...
ioctave   =         round(ioctave*12)/12 ; ...IN TWELVE-TONE EQUAL TEMPERAMENT
          event_i   "i", 1, icount*p6, .75, ioctave, 70, 0
          loop_lt   icount, 1, p5, music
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

; ins  strt  dur  c     notes  pulse
i 100  0     0    .965  1000   .25

e 252 ; time for the last notes
</CsScore>
</CsoundSynthesizer>
