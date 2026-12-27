<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; mta-trapped-noise-tone.csd: Trapped, Now with Knobs: Noise and Tone
; Richard Boulanger. From The Csound Catalog: CsoundMeta: Worlds and Instruments. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

gkDur     init      1           ; Length of the gesture in seconds, 0.5 to 4
gkMasterLvl init      0.7       ; Level, 0 to 1
gkSynthNoiseMix init      0.8   ; Synth to noise, 0 to 1
gkAmp     init      0.5         ; Synth level, 0 to 1
gkRvbLvl  init      0.5         ; Reverb level, 0 to 1
gkRvbSend init      0.15        ; Reverb: Send, 0 to 1
gkRvbPanRate init      0.9      ; Reverb: Speed of the panning, 0.001 to 9
gkRvbRndRate init      1        ; Reverb: Random speed, 1 to 3
gkCarFrq  init      1100        ; Carrier: Frequency in Hz, 20 to 3000
gkCarRndFrq init      1         ; Carrier: Random factor, 1 to 4
gkModFrq  init      13          ; Modulation: Frequency in Hz, 1 to 3000
gkModRndFrq init      1         ; Modulation: Random factor, 1 to 4
gkModAmp  init      0.6         ; Modulation: Depth, 0.2 to 500
gkFltSweepStart init      3000  ; Filter: Start in Hz, 40 to 7000
gkFltRndStart init      1       ; Filter: Random start, 1 to 2
gkFltSweepEnd init      1000    ; Filter: End in Hz, 40 to 7000
gkFltRndEnd init      1         ; Filter: Random end, 1 to 2
gkFltBW   init      35          ; Filter: Bandwidth, 20 to 40

gaRvb     init      0

giFn01    ftgen     1, 0, 8192, 10, 1
giFn15    ftgen     15, 0, 8192, 9, 1, 1, 90

          instr     1           ; p4 = MIDI key, p5 = velocity

iDur      =         i(gkDur)
iAmp      =         i(gkAmp)*p5/100
kCarFrq   =         gkCarFrq*semitone(p4-60)*rnd(i(gkCarRndFrq))
kModFrq   =         gkModFrq*rnd(i(gkModRndFrq))
kModAmp   =         gkModAmp*rnd(10)

iFltSwpStrt =         i(gkFltSweepStart)*rnd(i(gkFltRndStart))
iFltSwpEnd =         i(gkFltSweepEnd)*rnd(i(gkFltRndEnd))
kFltBW    =         gkFltBW

kSweep    expon     iFltSwpStrt, iDur, iFltSwpEnd
aNoise    rand      .4
aFltNoise reson     aNoise, kSweep, kSweep / kFltBW, 1

aMod      oscil     kModAmp, kModFrq, 1, .1
kEnv      expon     iAmp, iDur, .001
aCar      oscil     kEnv, kCarFrq + aMod, 15

aMix      ntrpol    aCar, aFltNoise, gkSynthNoiseMix ; synth-noise mix

          outs      (aMix * gkMasterLvl)*8.8, (aMix * gkMasterLvl)*8.8

gaRvb     =         gaRvb + (aMix * gkRvbSend)

          endin

          instr     90
          denorm    gaRvb
k1        oscil     .5, gkRvbPanRate*rnd(gkRvbRndRate), 1
k2        =         .5 + k1
k3        =         1 - k2
aSig      reverb    gaRvb, 2.5
          outs      ((aSig * k2) * gkRvbLvl * gkMasterLvl)*8.8, (((aSig * k3) * (-1)) * gkRvbLvl * gkMasterLvl)*8.8
gaRvb     =         0
          endin
</CsInstruments>
<CsScore>
; a phrase for the keyboard: p4 = MIDI key, p5 = velocity
i 1  0    1.2 60 100
i 1  0.84 1.2 64 100
i 1  1.68 1.2 55 100
i 1  2.52 1.2 67 100
i 1  3.36 1.2 72 100
i 1  4.2  1.2 48 100
i 90 0    9.4
e
</CsScore>
</CsoundSynthesizer>
