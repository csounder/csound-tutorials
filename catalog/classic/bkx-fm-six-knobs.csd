<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; bkx-fm-six-knobs.csd: FM with Six Knobs
; Unknown author. From The Csound Catalog: Books, Concerts and Workshops. Classic style.

sr        =         44100
ksmps     =         10
nchnls    =         2
0dbfs     =         1

; turn default MIDI routing off

; route note events on channel 1 to instr 1

; Define MIDI controllers

; Initialize MIDI controllers

          instr     1

icps      =         cpsmidinn(p4)
iamp      =         1*p5/127

kgain     init      0.5             ; controller 21, 0 to 1
kcarRatio init      5.5             ; controller 22, 1 to 10
kmodRatio init      5.25            ; controller 23, .5 to 10
kmodIndex init      15.5            ; controller 24, 1 to 30
kmodIndex port      kmodIndex, .01  ; smoothing the controller
iatk      =         0.2505          ; controller 25, .001 to .5
irel      =         1.0005          ; controller 26, .001 to 2

asig      foscil    iamp, icps, kcarRatio, kmodRatio, kmodIndex, 1

kmgate    mxadsr    iatk, .001, .7, irel

          outs      (asig*kmgate*kgain)*.79, (asig*kmgate*kgain)*.79

          endin
</CsInstruments>
<CsScore>
f 1 0 8192 10 1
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
e
</CsScore>
</CsoundSynthesizer>
