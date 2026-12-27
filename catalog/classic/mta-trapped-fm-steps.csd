<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; mta-trapped-fm-steps.csd: Trapped, Now with Knobs: FM in Motion
; Richard Boulanger. From The Csound Catalog: CsoundMeta: Worlds and Instruments. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

gkDur     init      5      ; Length of the gesture in seconds, 2 to 10
gkMasterLvl init      0.7  ; Level, 0 to 1
gkAmp     init      0.7    ; Synth level, 0 to 1
gkFrq     init      150    ; Frequency in Hz, 20 to 500
gkRndFrq  init      2      ; Random frequency, 1 to 5
gkPan     init      1      ; Place, 0.1 to 1
gkModFrq  init      10     ; Modulation: Frequency in Hz, 10 to 100
gkModAmp  init      500    ; Modulation: Depth, 100 to 1000
gkModNdx  init      12     ; Modulation: Index, 1 to 20
gkMstrModRat init      12  ; Modulation: Rate of the steps, 1 to 20
gkMstrModDpth init      1  ; Modulation: Depth of the steps, 1 to 20
gkCarRat  init      1      ; Carrier: Ratio, 1 to 10
gkModRat  init      1      ; Modulation: Ratio, 1 to 10
gkRvbSend init      0.5    ; Reverb: Send, 0 to 1
gkRvbPan  init      25     ; Reverb: Speed of the panning, 0.01 to 34

garvb     init      0

giFn1     ftgen     1, 0, 8192, 10, 1

          instr     1      ; p4 = MIDI key, p5 = velocity

iDur      =         i(gkDur)
iAmp      =         i(gkAmp)*p5/100
iFrq      =         i(gkFrq)*semitone(p4-60)*rnd(i(gkRndFrq))
iPan      =         i(gkPan)
iModFrq   =         i(gkModFrq)
iModAmp   =         i(gkModAmp)
iCarRat   =         i(gkCarRat)
iModRat   =         i(gkModRat)
kModNdx   =         gkModNdx
kMstrRndDp =         gkMstrModDpth
kMastRndRt =         gkMstrModRat

kCarRat   line      iCarRat, iDur, 1
kModRat   line      1, iDur, iModRat
kModAmp   expon     2, iDur, iModAmp
kModFrq   linseg    0, iDur * .8, 8, iDur * .2, 8
kIndx     randh     kModAmp * kMstrRndDp, kModFrq * kMastRndRt
kMod      oscil     kModAmp, kModFrq, 1, .3

kEnv      linen     iAmp, .03, iDur, .2
aSig      foscil    kEnv, iFrq + kMod, kCarRat, kModRat, kIndx, 1

kpan      linseg    int(iPan), iDur * .7, frac(iPan), iDur * .3, int(iPan)

          outs      (aSig * kpan * gkMasterLvl)*.16, (aSig *  (1 - kpan) * gkMasterLvl)*.16

garvb     =         garvb + (aSig * gkRvbSend)
          endin

          instr     90
          denorm    garvb
k1        oscil     .5, gkRvbPan, 1
k2        =         .5 + k1
k3        =         1 - k2
asig      reverb    garvb, 3.1
          outs      ((asig * k2) * gkMasterLvl)*.16, (((asig * k3) * (-1)) * gkMasterLvl)*.16
garvb     =         0
          endin
</CsInstruments>
<CsScore>
; a phrase for the keyboard: p4 = MIDI key, p5 = velocity
i 1  0   5  60 100
i 1  3.5 5  67 100
i 1  7   5  53 100
i 90 0   16
e
</CsScore>
</CsoundSynthesizer>
