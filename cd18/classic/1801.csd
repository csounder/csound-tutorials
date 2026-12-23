<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; 1801.csd: Three Instruments of the Manipulator
; Michael A. Casey. From The Csound Book, CD-ROM chapter 18. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

gabuss1   init      0
gabuss2   init      0
gabuss3   init      0

          instr     1                 ; WAVETABLE DRUMS
inum      =         p4                ; NOTE NUMBER
iamp      =         p5
icps      =         cpsmidinn(inum)
ifno      table     inum, 1           ; LOOK UP THE SAMPLE
ibas      =         icps              ; EVERY DRUM PLAYS AT ITS OWN SPEED
ivol      table     ifno, 3           ; LOOK UP ITS VOLUME
ibal      =         ivol*iamp
a1        loscil    ibal, icps*p6, ifno, ibas, 0
gabuss1   =         gabuss1+a1
          endin

          instr     2                 ; WAVETABLE FILTER SWEEP
iamp      =         p5
icps      =         cpsmidinn(p4)
ibas      =         cpsoct(8)         ; ORIGINAL FREQUENCY OF THE SAMPLE
kbend     linseg    p6, p3, p7        ; THE PITCH BEND MOVES THE FILTER, IN OCTAVES
kres      =         cpsoct(octcps(220)+kbend+.5)
kamp      linenr    iamp, 1-iamp, 2*(1-iamp)+.01, .005
kpuls     oscil     .5, p8, 5         ; AMPLITUDE MODULATION
a0        loscil    kamp*(.5+kpuls), icps, 14, ibas, 0
a1        reson     a0, kres, 100
a2        balance2  a1, a0
gabuss2   =         gabuss2+a2
          endin

          instr     3                 ; WAVEGUIDE BASS GUITAR
iamp      =         p5
icps      =         cpsmidinn(p4)
iaw0      =         3                 ; DB LOSS FOR THE FUNDAMENTAL
iawpi     =         6                 ; DB LOSS FOR THE NYQUIST FREQUENCY
kpick     =         p6                ; PICK POSITION
ipickup   =         p7                ; PICKUP POSITION
axcite    =         0
aplk      wgpluck   icps, iamp, kpick, ipickup, iaw0, iawpi, axcite
kenv      linseg    1, p3-.02, 1, .02, 0
gabuss3   =         gabuss3+aplk*kenv
          endin

          instr     4                 ; MIXES THE THREE BUSES
aleft     =         gabuss1*.9+gabuss2*1.2+gabuss3
aright    =         gabuss1*.9+gabuss2*.6+gabuss3
          outch     1, aleft, 2, aright
gabuss1   =         0
gabuss2   =         0
gabuss3   =         0
          endin
</CsInstruments>
<CsScore>
f1   0  128   -2 0                  ; which sample each note plays
f3   0  32    -7 1 32 1             ; the volume of each sample
f11  0  0     1 "drum.wav" 0 0 0    ; bass drum
f12  0  0     1 "rimshot.aif" 0 0 0 ; rim shot
f13  0  0     1 "hat.wav" 0 0 0     ; hi-hat
f14  0  0     1 "gong.wav" 0 0 0    ; metal
f5   0  1024  10 1                  ; sine wave

; ins  strt  dur  note  amp  speed
i 1    0     .5   36    .8   1
i 1    0     .2   42    0.3  1
i 1    0.25  .2   42    0.5  1
i 1    0.5   .4   38    .7   1
i 1    0.5   .2   42    0.3  1
i 1    0.75  .5   36    .8   1
i 1    0.75  .2   42    0.5  1
i 1    1     .5   36    .8   1
i 1    1     .2   42    0.3  1
i 1    1.25  .2   42    0.5  1
i 1    1.5   .4   38    .7   1
i 1    1.5   .2   42    0.3  1
i 1    1.75  .5   36    .8   1
i 1    1.75  .2   42    0.5  1
i 1    2     .5   36    .8   1
i 1    2     .2   42    0.3  1
i 1    2.25  .2   42    0.5  1
i 1    2.5   .4   38    .7   1
i 1    2.5   .2   42    0.3  1
i 1    2.75  .5   36    .8   1
i 1    2.75  .2   42    0.5  1
i 1    3     .5   36    .8   1
i 1    3     .2   42    0.3  1
i 1    3.25  .2   42    0.5  1
i 1    3.5   .4   38    .7   1
i 1    3.5   .2   42    0.3  1
i 1    3.75  .5   36    .8   1
i 1    3.75  .2   42    0.5  1
i 1    4     .5   36    .8   1
i 1    4     .2   42    0.3  1
i 1    4.25  .2   42    0.5  1
i 1    4.5   .4   38    .7   1
i 1    4.5   .2   42    0.3  1
i 1    4.75  .5   36    .8   1
i 1    4.75  .2   42    0.5  1
i 1    5     .5   36    .8   1
i 1    5     .2   42    0.3  1
i 1    5.25  .2   42    0.5  1
i 1    5.5   .4   38    .7   1
i 1    5.5   .2   42    0.3  1
i 1    5.75  .5   36    .8   1
i 1    5.75  .2   42    0.5  1
i 1    6     .5   36    .8   1
i 1    6     .2   42    0.3  1
i 1    6.25  .2   42    0.5  1
i 1    6.5   .4   38    .7   1
i 1    6.5   .2   42    0.3  1
i 1    6.75  .5   36    .8   1
i 1    6.75  .2   42    0.5  1
i 1    7     .5   36    .8   1
i 1    7     .2   42    0.3  1.2
i 1    7.25  .2   42    0.5  1.2
i 1    7.5   .4   38    .7   1
i 1    7.5   .2   42    0.3  1.2
i 1    7.75  .5   36    .8   1
i 1    7.75  .2   42    0.5  1.2
; ins  strt  dur  note  amp  bend1  bend2  pulse
i 2    0     4    60    .5   0      3      8
i 2    4     4    55    .5   3      0      6
; ins  strt  dur    note  amp  pick  pickup
i 3    0     0.375  33    .5   0.15  .3
i 3    0.5   0.2    33    .5   0.15  .3
i 3    0.75  0.2    45    .5   0.15  .3
i 3    1     0.35   36    .5   0.15  .3
i 3    1.5   0.2    31    .5   0.15  .3
i 3    1.75  0.2    43    .5   0.15  .3
i 3    2     0.375  33    .5   0.3   .3
i 3    2.5   0.2    33    .5   0.3   .3
i 3    2.75  0.2    45    .5   0.3   .3
i 3    3     0.35   36    .5   0.3   .3
i 3    3.5   0.2    31    .5   0.3   .3
i 3    3.75  0.2    43    .5   0.3   .3
i 3    4     0.375  33    .5   0.45  .3
i 3    4.5   0.2    33    .5   0.45  .3
i 3    4.75  0.2    45    .5   0.45  .3
i 3    5     0.35   36    .5   0.45  .3
i 3    5.5   0.2    31    .5   0.45  .3
i 3    5.75  0.2    43    .5   0.45  .3
i 3    6     0.375  33    .5   0.6   .3
i 3    6.5   0.2    33    .5   0.6   .3
i 3    6.75  0.2    45    .5   0.6   .3
i 3    7     0.35   36    .5   0.6   .3
i 3    7.5   0.2    31    .5   0.6   .3
i 3    7.75  0.2    43    .5   0.6   .3
; ins  strt  dur
i 4    0     9
</CsScore>
</CsoundSynthesizer>
