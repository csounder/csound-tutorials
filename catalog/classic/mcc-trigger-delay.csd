<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; mcc-trigger-delay.csd: Each Attack Gets a New Echo
; Iain McCurdy. From The Csound Catalog: Iain McCurdy Collection. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; Author: Iain McCurdy (2012)

          instr     1
kthreshold init      0.1               ; Threshold, 0 to 1
kdly1     init      0.001              ; Delay 1, 0.0001 to 2
kdly2     init      0.1                ; Delay 2, 0.0001 to 2
kfback1   init      0.5                ; Feedback 1, 0 to 1.2
kfback2   init      0.9                ; Feedback 2, 0 to 1.2
kwidth    init      1                  ; Width, 0 to 1
kmix      init      0.5                ; Mix, 0 to 1
klevel    init      1                  ; Level, 0 to 1
kporttime init      0                  ; Portamento, 0 to 5
kcf       =         5000               ; Cutoff, 50 to 10000
kbw       =         4000               ; Bandwidth, 600 to 22050
ainL      diskin2   "fox.wav", 1, 0, 1 ; the live input
ainR      =         ainL

krms      rms       (ainL+ainR)*0.5

ktrig     trigger   krms, kthreshold, 0

kdly      trandom   ktrig, 0, 1
kdly      expcurve  kdly, 8
kMinDly   min       kdly1, kdly2
kdly      =         (kdly * abs(kdly2 - kdly1) ) + kMinDly

kramp     linseg    0, 0.001, 1

kcf       portk     kcf, kramp * 0.05
kbw       portk     kbw, kramp * 0.05

kdly      portk     kdly, kporttime*kramp
atime     interp    kdly

kfback    trandom   ktrig, kfback1, kfback2

; offset delay (no feedback)
abuf      delayr    5
afirst    deltap3   atime
afirst    butbp     afirst, kcf, kbw
          delayw    ainL

; left channel delay (note that 'atime' is doubled)
abuf      delayr    10                 ;
atapL     deltap3   atime*2
atapL     clip      atapL, 0, 0.9
atapL     butbp     atapL, kcf, kbw
          delayw    afirst+(atapL*kfback)

; right channel delay (note that 'atime' is doubled)
abuf      delayr    10
atapR     deltap3   atime*2
atapR     clip      atapR, 0, 0.9
atapR     butbp     atapR, kcf, kbw
          delayw    ainR+(atapR*kfback)

; create width control. note that if width is zero the result is the same as 'simple' mode
atapL     =         afirst+atapL+(atapR*(1-kwidth))
atapR     =         atapR+(atapL*(1-kwidth))

amixL     ntrpol    ainL, atapL, kmix  ; CREATE A DRY/WET MIX BETWEEN THE DRY AND THE EFFECT SIGNAL
amixR     ntrpol    ainR, atapR, kmix  ; CREATE A DRY/WET MIX BETWEEN THE DRY AND THE EFFECT SIGNAL
          outs      amixL * klevel, amixR * klevel
          endin
</CsInstruments>
<CsScore>
i 1 0 40
</CsScore>
</CsoundSynthesizer>
