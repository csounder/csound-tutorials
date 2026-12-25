<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; c4x-grains-from-a-delay.csd: Granular Delay
; Giorgio Zucco. From The Csound Catalog: Csound for Live: More Devices. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; GranularDelay by Giorgio Zucco (2012)
; Csound5 plugin M4L
; Copyright (c) 2012 Giorgio Zucco,some rights reserved.
; www.csoundforlive.com

; Header

gifun1    ftgen     0, 0, 131072, 7, 0, 131072, 0
gifun2    ftgen     0, 0, 131072, 7, 0, 36, 1, 131000, 1, 36, 0

; Udo grain delay

          opcode    Grain_delay, a, akkkkkiiiki

ain, kamp, kfreq, kpitch, kgrsize, ktimescale, ienv, ifun1, ifun2, kdelay, ifback xin

abuf1     delayr    1
adel1     deltap3   kdelay
afeed1    =         ifback * adel1 + ain
          delayw    afeed1

awp       phasor    sr/ftlen(ifun1)
awin      tablei    awp, ifun2, 1
          tablew    adel1*awin, awp, gifun1, 1

aout      syncgrain kamp, kfreq, kpitch, kgrsize+ rnd(0.5), ktimescale, ifun1, ienv, 100

          xout      aout

          endop

; instruments

          instr     10
ktrig     metro     100
          if (ktrig == 1) then
gkdel1    init      0.3                 ; Delay left, 0.02 to 0.9
gkdel2    init      0.45                ; Delay right, 0.02 to 0.9
gkfback1  init      0.4
gkfback2  init      0.4
gkdrywet  init      0.7                 ; Mix, 0 to 1

; granular

gkfreq    init      20                  ; Grains per second, 2 to 80
gkpitch   init      1.5                 ; Pitch of the grains, 0.25 to 4
gksize    init      0.1                 ; Size of a grain, 0.02 to 0.5
gktime    init      0.5                 ; Speed through the sound, -2 to 2
gkselEnv  init      0
          endif
          endin

          instr     1

; outputs
aleft     diskin2   "fox.wav", 1, 0, 1  ; the live input
aright    =         aleft

kamp      =         1

kfreq     portk     gkfreq, .1
kpitch    portk     gkpitch, .1
ksize     portk     gksize, .1
ktime     portk     gktime, .1

; kchange changed gkselEnv
; if kchange=1 then
; reinit play
; endif
; play:

; fx processor
al        Grain_delay aleft, kamp, kfreq, kpitch, ksize, ktime, 1+i(gkselEnv), gifun1, gifun2, gkdel1, i(gkfback1)
ar        Grain_delay aright, kamp, kfreq, kpitch, ksize, ktime, 1+i(gkselEnv), gifun1, gifun2, gkdel2, i(gkfback2)

amasterL  clip      al, 0, 0dbfs
amasterR  clip      ar, 0, 0dbfs

afxL      =         aleft*(1-gkdrywet)+amasterL*gkdrywet
afxR      =         aright*(1-gkdrywet)+amasterR*gkdrywet

          outs      afxL, afxR

          endin
</CsInstruments>
<CsScore>
f 1 0 8192 20 1 1  ; Hamming
f 2 0 8192 20 3 1  ; Bartlett
f 3 0 8192 20 4 1  ; Blackman
f 4 0 8192 20 5 1  ; Blackman-Harris
f 5 0 8192 20 6 1  ; Gaussian
f 6 0 8192 -20 8 .1  ; Rectangle
f 7 0 4096 -20 9 .75  ; sync

i 10 0   12
i 1  .01 11.99
e
</CsScore>
</CsoundSynthesizer>
