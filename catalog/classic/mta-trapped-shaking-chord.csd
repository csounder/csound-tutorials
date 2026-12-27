<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; mta-trapped-shaking-chord.csd: Trapped, Now with Knobs: Shaking Chord
; Richard Boulanger. From The Csound Catalog: CsoundMeta: Worlds and Instruments. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

gkDur     init      4       ; Length of the gesture in seconds, 2 to 9
gkRndNote init      3       ; Random step in semitones, 0 to 8
gkAmp     init      0.6     ; Synth level, 0 to 1
gkRndRate init      185     ; Random: Rate, 100 to 400
gkRndAmp  init      3.3     ; Random: Depth, 0 to 10
gkDelaySend init      0.76  ; Delay: Send, 0 to 1
gkDelayTime init      0.08  ; Delay: Time in seconds, 0.001 to 5
gkRvbSend init      0.45    ; Reverb: Send, 0 to 1
gkRvbPan  init      4       ; Reverb: Speed of the panning, 0 to 6
gkMasterLvl init      0.9   ; Level, 0 to 1

garvb     init      0
gadel     init      0

giSine    ftgen     1, 0, 8192, 10, 1
giWav2    ftgen     2, 0, 8192, 10, 10, 8, 0, 6, 0, 4, 0, 1
giWav3    ftgen     3, 0, 8192, 10, 10, 0, 5, 5, 0, 4, 3, 0, 1
giWav4    ftgen     4, 0, 8192, 10, 10, 0, 9, 0, 0, 8, 0, 7, 0, 4, 0, 2, 0, 1

gkRevPan  init      4

          instr     1       ; p4 = MIDI key, p5 = velocity

ip3       =         i(gkDur)

iamp      =         i(gkAmp)*p5/100*.2

kNote     =         p4+rnd(i(gkRndNote))
kFrq      =         cpsmidinn(kNote)*.25

kRndAmp   =         gkRndAmp
kRndFrq   =         gkRndRate

k2        randh     kRndAmp, kRndFrq, .1
k3        randh     kRndAmp * .98, kRndFrq * .91, .2
k4        randh     kRndAmp * 1.2, kRndFrq * .96, .3
k5        randh     kRndAmp * .9, kRndFrq * 1.3

kenv      linen     iamp, ip3 *.2, ip3, ip3 * .8

a1        oscil     kenv, kFrq + k2, giSine, .2
a2        oscil     kenv * .91, (kFrq + .004) + k3, giWav2, .3
a3        oscil     kenv * .85, (kFrq + .006) + k4, giWav3, .5
a4        oscil     kenv * .95, (kFrq + .009) + k5, giWav4, .8

kgate     transeg   1, ip3, 0, 0
amix      =         (a1 + a2 + a3 + a4) * kgate
aL        =         a1 + a3
aR        =         a2 + a4

          outs      aL * gkMasterLvl, aR * gkMasterLvl

garvb     =         garvb + (amix * gkRvbSend)
gadel     =         gadel + (amix * gkDelaySend)

          endin

          instr     80
          denorm    gadel
asig      vdelay    gadel, a(gkDelayTime)*1000, 5010
          outs      asig*gkMasterLvl, asig*gkMasterLvl
gadel     =         0
          endin

          instr     90
          denorm    garvb
k1        oscil     .5, gkRvbPan, 1
k2        =         .5 + k1
k3        =         1 - k2
asig      reverb    garvb, 3.1
          outs      (asig * k2) * gkMasterLvl, ((asig * k3) * (-1)) * gkMasterLvl
garvb     =         0
          endin
</CsInstruments>
<CsScore>
; a phrase for the keyboard: p4 = MIDI key, p5 = velocity
i 1  0   4    50 100
i 1  2.8 4    57 100
i 1  5.6 4    62 100
i 80 0   13.6
i 90 0   13.6
e
</CsScore>
</CsoundSynthesizer>
