<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; mta-trapped-shaking-reverb.csd: Trapped, Now with Knobs: Four Rates, Four Depths
; Richard Boulanger. From The Csound Catalog: CsoundMeta: Worlds and Instruments. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

gkDur     init      4      ; Length of the gesture in seconds, 1 to 10
gkMasterLvl init      0.5  ; Level, 0 to 1
gkVerbLvl init      0.6    ; Reverb level, 0 to 1
gkAmp     init      0.5    ; Synth level, 0 to 1
gkFrq     init      396    ; Frequency in Hz, 20 to 1000
gkRndFrq  init      130    ; Random frequency, 0 to 400
gkMasterRate init      1   ; Random: All rates, 0.5 to 2
gkRndRate1 init      200   ; Random: Rate 1, 0 to 200
gkRndRate2 init      180   ; Random: Rate 2, 0 to 200
gkRndRate3 init      120   ; Random: Rate 3, 0 to 200
gkRndRate4 init      160   ; Random: Rate 4, 0 to 200
gkMasterDepth init      1  ; Random: All depths, 0.5 to 2
gkRndDepth1 init      50   ; Random: Depth 1, 0 to 100
gkRndDepth2 init      45   ; Random: Depth 2, 0 to 100
gkRndDepth3 init      40   ; Random: Depth 3, 0 to 100
gkRndDepth4 init      60   ; Random: Depth 4, 0 to 100
gkRvbSend init      0.45   ; Reverb: Send, 0 to 1
gkRvbPan  init      0.5    ; Reverb: Speed of the panning, 0.001 to 3

garvb     init      0

giFun1    ftgen     1, 0, 8192, 10, 1
giFun2    ftgen     2, 0, 8192, 10, 1, .8, 0, .6, 0, .4, 0, .01
giFun3    ftgen     3, 0, 8192, 10, 1, 0, .5, .2, 0, .4, .3, 0, .01
giFun4    ftgen     4, 0, 8192, 10, 1, 0, .9, 0, 0, .8, 0, .7, 0, .4, 0, .2, 0, .01

          instr     1      ; p4 = MIDI key, p5 = velocity

iDur      =         i(gkDur)
iAmp      =         i(gkAmp)*p5/100
iFrq      =         i(gkFrq)*semitone(p4-60) + rnd(i(gkRndFrq))

kMstrRate =         gkMasterRate
kRndRate1 =         gkRndRate1
kRndRate2 =         gkRndRate2
kRndRate3 =         gkRndRate3
kRndRate4 =         gkRndRate4

kMstrDpth =         gkMasterDepth
kRndDpth1 =         gkRndDepth1
kRndDpth2 =         gkRndDepth2
kRndDpth3 =         gkRndDepth3
kRndDpth4 =         gkRndDepth4

kRnd1     randh     kMstrDpth * kRndDpth1, kMstrRate * kRndRate1, .1
kRnd2     randh     kMstrDpth * kRndDpth2, kMstrRate * kRndRate2, .2
kRnd3     randh     kMstrDpth * kRndDpth3, kMstrRate * kRndRate3, .3
kRnd4     randh     kMstrDpth * kRndDpth4, kMstrRate * kRndRate4, .4

kEnv      linen     iAmp, iDur * .1, iDur, iDur * .8

a1        oscil     kEnv, iFrq + kRnd1, 1, .2
a2        oscil     kEnv * .91, (iFrq + .04) + kRnd2, 2, .3
a3        oscil     kEnv * .85, (iFrq + .06) + kRnd3, 3, .5
a4        oscil     kEnv * .95, (iFrq + .09) + kRnd4, 4, .8

aL        =         a1 + a3
aR        =         a2 + a4
amix      =         aL + aR

          outs      (aL * gkMasterLvl)*.68, (aR * gkMasterLvl)*.68
garvb     =         garvb + (amix * gkRvbSend)
          endin

          instr     90
          denorm    garvb
k1        oscil     .5, gkRvbPan, 1
k2        =         .5 + k1
k3        =         1 - k2
asig      reverb2   garvb, 4.1, .7
          outs      ((asig * k2) * gkVerbLvl * gkMasterLvl)*.68, (((asig * k3) * (-1)) * gkVerbLvl * gkMasterLvl)*.68
garvb     =         0
          endin
</CsInstruments>
<CsScore>
; a phrase for the keyboard: p4 = MIDI key, p5 = velocity
i 1  0   4    60 100
i 1  2.8 4    55 100
i 1  5.6 4    64 100
i 90 0   13.6
e
</CsScore>
</CsoundSynthesizer>
