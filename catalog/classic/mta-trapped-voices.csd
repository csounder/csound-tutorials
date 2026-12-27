<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; mta-trapped-voices.csd: Trapped, Now with Knobs: Nervous Voices
; Richard Boulanger. From The Csound Catalog: CsoundMeta: Worlds and Instruments. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

gkDur     init      6      ; Length of the gesture in seconds, 4 to 12
gkMasterLvl init      0.6  ; Level, 0 to 1
gkAmp     init      0.6    ; Synth level, 0 to 1
gkFrq     init      800    ; Frequency in Hz, 30 to 1000
gkRndFrq  init      100    ; Random frequency, 2 to 100
gkGliss   init      0.9    ; Glide to this ratio, 0.25 to 4
gkMasterRate init      1   ; Random: All rates, 0.15 to 8
gkRndRate1 init      20    ; Random: Rate 1, 10 to 100
gkRndRate2 init      30    ; Random: Rate 2, 10 to 100
gkRndRate3 init      40    ; Random: Rate 3, 10 to 100
gkMasterDepth init      1  ; Random: All depths, 0.15 to 8
gkRndDep1 init      123    ; Random: Depth 1, 1 to 150
gkRndDep2 init      234    ; Random: Depth 2, 5 to 260
gkRndDep3 init      145    ; Random: Depth 3, 6 to 390
gkRvbSend init      0.24   ; Reverb: Send, 0 to 0.7
gkRvbPan  init      10     ; Reverb: Speed of the panning, 0.1 to 24

garvb     init      0

giFn01    ftgen     1, 0, 8192, 10, 1
giFn16    ftgen     16, 0, 2048, 9, 1, 3, 0, 3, 1, 0, 6, 1, 0

          instr     1      ; p4 = MIDI key, p5 = velocity

iDur      =         i(gkDur)
iAmp      =         i(gkAmp)*p5/100
iAmp      =         iAmp * .3
kFrq      =         gkFrq*semitone(p4-60) + rnd(i(gkRndFrq))

kMstrRate =         gkMasterRate
iRndRate1 =         i(gkRndRate1)
iRndRate2 =         i(gkRndRate2)
iRndRate3 =         i(gkRndRate3)
kMstrDpth =         gkMasterDepth
iRndDep1  =         i(gkRndDep1)
iRndDep2  =         i(gkRndDep2)
iRndDep3  =         i(gkRndDep3)

iGlis     =         i(gkGliss)

kRvbSnd   =         gkRvbSend

kRndDp1   transeg   10, iDur, iRndDep1, 1
kRate1    transeg   20, iDur, iRndRate1, 1

kRndDp2   transeg   20, iDur, iRndDep2, 2
kRate2    transeg   80, iDur, iRndRate2, 2

kRndDp3   transeg   40, iDur, iRndDep3, 3
kRate3    transeg   50, iDur, iRndRate3, 3

kGlis     transeg   1, iDur, 0, iGlis

kEnv1     transeg   0, iDur * .2, 0, iAmp, iDur * .8, 0, 0
kRndH1    randh     kRndDp1 * kMstrDpth, kRate1 * kMstrRate, .5
aSig1     buzz      kEnv1, (kFrq + kRndH1) * kGlis, kRndH1, 1

kEnv2     transeg   0, iDur * .4, 0, iAmp, iDur * .6, 0, 0
kRndH2    randh     kRndDp2 * kMstrDpth, kRate2 * kMstrRate
aSig2     buzz      kEnv2, ((kFrq * 1.1) + kRndH2) * kGlis, kRndH2, 1

kEnv3     transeg   0, iDur * .6, 0, iAmp, iDur * .4, 0, 0
kRndH3    randh     kRndDp3 * kMstrDpth, kRate3 * kMstrRate, .2
aSig3     buzz      kEnv3, ((kFrq * .99) + kRndH3) * kGlis, kRndH3, 1

kgate     transeg   1, iDur, 0, 1

aL        =         (aSig2 + aSig3) * kgate
aR        =         (aSig1 + aSig2) * kgate

amix      =         (aL + aR)

          outs      (aL * gkMasterLvl)*3, (aR * gkMasterLvl)*3

garvb     =         garvb + (amix * kRvbSnd)

          endin

          instr     90
          denorm    garvb
iRvbTime  =         4
kSpeed    =         1
k1        oscil     .5, gkRvbPan * kSpeed, 1
k2        =         .5 + k1
k3        =         1 - k2
asig      reverb    garvb, iRvbTime
          outs      (.5 * (asig * k2) * gkMasterLvl)*3, (.5 * ((asig * k3) * (-1)) * gkMasterLvl)*3
garvb     =         0
          endin
</CsInstruments>
<CsScore>
; a phrase for the keyboard: p4 = MIDI key, p5 = velocity
i 1  0   6    60 100
i 1  4.2 6    55 100
i 1  8.4 6    63 100
i 90 0   18.4
e
</CsScore>
</CsoundSynthesizer>
