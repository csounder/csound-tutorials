<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; 701.csd: The Logistic Equation
; Michael Gogins. From The Csound Book, CD-ROM chapter 7. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          instr     100               ; THE SCORE GENERATOR
ic        =         p4                ; THE PARAMETER OF THE LOGISTIC EQUATION
iy        =         .5
icount    =         0
loop:
; GENERATE
iy1       =         iy*ic*4*(1-iy)
; MAP TO MUSIC: pulse = .25, bass = 6, range = 4
istart    =         icount*.25
ioctave   =         6+iy1*4
; RENDER THE SCORE
          event_i   "i", 1, istart, 1, ioctave, 70, 0
; ITERATE
iy        =         iy1
          loop_lt   icount, 1, p5, loop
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

; SCORES 1 TO 4: c IS .5, .75, .9 AND .95
; ins  strt  dur  c     notes
i 100  0     0    0.5   32
i 100  8     0    0.75  32
i 100  16    0    0.9   32
i 100  24    0    0.95  32

e 34 ; time for the last notes
</CsScore>
</CsoundSynthesizer>
