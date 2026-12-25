<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; bkx-fm-random-pan.csd: FM that Jumps from Side to Side
; Shradha Ganesh and Richard Boulanger. From The Csound Catalog: Books, Concerts and Workshops. Classic style.

sr        =         44100
ksmps     =         10
nchnls    =         2
0dbfs     =         1

garvb     init      0

; turn default MIDI routing off

; route note events on channel 1 to instr 1

; Define MIDI controllers

          instr     1

icps      =         cpsmidinn(p4)
iamp      =         1*p5/127

ipan      =         rnd(1)

kgain     init      0.5             ; controller 21, 0 to 1

kcarRatio init      5.5             ; controller 22, 1 to 10
kmodRatio init      5.5             ; controller 23, 1 to 10

kmodIndex =         15.5            ; controller 24, 1 to 30
kmodIndex port      kmodIndex, .01  ; smoothing the controller

iatk      =         0.505           ; controller 25, .01 to 1
klfodepth init      4               ; controller 26, 1 to 7

klforate  init      5.05            ; controller 27, .1 to 10

krev      init      0.25            ; controller 28, 0 to .5

klfo      lfo       5, klforate, 1

kmgate    linsegr   0, iatk, 1, 1, 0
asig      foscil    iamp*kmgate*kgain, icps, int(kcarRatio), int(kmodRatio), kmodIndex+klfo, 1

          outs      (asig*ipan)*.34, (asig*(1-ipan))*.34

garvb     =         garvb+(asig*krev)

          endin

          instr     2

arev      nreverb   garvb, 2.1, 0.1
          outs      arev*.34, arev*.34
garvb     =         0

          endin
</CsInstruments>
<CsScore>
f 1 0 8192 10 1
i 2 0 14
; a phrase for the keyboard: p4 = MIDI key, p5 = velocity
i 1 0   0.66 48 100
i 1 0.6 0.66 55 80
i 1 1.2 0.66 60 90
i 1 1.8 0.66 63 85
i 1 2.4 0.66 67 95
i 1 3   0.66 72 110
i 1 3.6 0.66 70 90
i 1 4.2 1.32 67 80
i 1 5.4 3    48 85
i 1 5.4 3    60 85
i 1 5.4 3    63 85
i 1 5.4 3    67 85
</CsScore>
</CsoundSynthesizer>
