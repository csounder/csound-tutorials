<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; c4x-spectral-freeze-steps.csd: Spectral Freeze
; Colman O'Reilly. From The Csound Catalog: Csound for Live: More Devices. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          instr     10
ktrig     metro     100
          if (ktrig == 1) then

gkfreezea =         int(phasor:k(.37)*2)  ; 0 lets the sound pass, 1 holds it
gkfreezef =         int(phasor:k(.29)*2)  ; 0 lets the sound pass, 1 holds it
          endif

          endin

          instr     1
iampfix   =         .9
ainL      diskin2   "fox.wav", 1, 0, 1    ; the live input
ainR      =         ainL

kfftsize  init      1024

koverlap  =         kfftsize/8

ikeepform =         0
igain     =         1

kSwitch   changed   kfftsize, gkfreezef, gkfreezea
          if kSwitch=1 then
          reinit    START
          endif

START:
iwinsize  =         i(kfftsize)
fsigL1    pvsanal   ainL, i(kfftsize), i(koverlap), iwinsize, 1
fsigR1    pvsanal   ainR, i(kfftsize), i(koverlap), iwinsize, 1
fsigL2    pvsfreeze fsigL1, gkfreezea, gkfreezef
fsigR2    pvsfreeze fsigR1, gkfreezea, gkfreezef
aoutL     pvsynth   fsigL2
aoutR     pvsynth   fsigR2
          rireturn

          outch     1, aoutL*iampfix, 2, aoutR*iampfix
          endin
</CsInstruments>
<CsScore>
i 10 0 12
i 1  0 12
e
</CsScore>
</CsoundSynthesizer>
