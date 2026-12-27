<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; mta-trapped-restless-four.csd: Trapped, Now with Knobs: Four Restless Oscillators
; Richard Boulanger. From The Csound Catalog: CsoundMeta: Worlds and Instruments. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

gkDur     init      5      ; Length of the gesture in seconds, 3 to 8
gkRndNote init      3      ; Random step in semitones, 0 to 8
gkAmp     init      0.6    ; Synth level, 0 to 1
gkMstrRate init      185   ; Random: Rate, 10 to 4000
gkMstrDpth init      3     ; Random: Depth, 0 to 40
gkDelaySend init      0.76 ; Delay: Send, 0 to 1
gkLoopTime init      0.78  ; Delay: Time in seconds, 0.0005 to 3.65
gkFeedback init      3     ; Delay: Ring time in seconds, 0.5 to 5.65
gkRvbSend init      0.35   ; Reverb: Send, 0 to 1
gkRvbPan  init      0.2    ; Reverb: Speed of the panning, 0 to 11
gkMasterLvl init      0.7  ; Level, 0 to 1

garvb     init      0
gadel     init      0

giFn01    ftgen     1, 0, 8192, 10, 1
giFn14    ftgen     14, 0, 512, 9, 1, 3, 0, 3, 1, 0, 9, .333, 180

          instr     1      ; p4 = MIDI key, p5 = velocity

ip3       =         i(gkDur)
ip6       =         i(gkAmp)*p5/100*.2

kNote     =         p4+rnd(i(gkRndNote))
kFrq      =         cpsmidinn(kNote)

kDepth    =         gkMstrDpth
kRate     =         gkMstrRate

k1        expseg    1, ip3 * .5, 40, ip3 * .5, 2
k2        expseg    10, ip3 * .72, 35, ip3 * .28, 6
k3        linen     ip6, ip3 * .333, ip3, ip3 * .333
k4        randh     k1*kDepth, (k2*kRate)+rnd(12), .5
a4        oscil     k3, kFrq + (kFrq * .05) + k4, 1, .1

k5        linseg    .4, ip3 * .9, 26, ip3 * .1, 0
k6        linseg    8, ip3 * .24, 20, ip3 * .76, 2
k7        linen     ip6, ip3 * .5, ip3, ip3 * .46
k8        randh     k5*kDepth, (k6*kRate)+rnd(10), .4
a3        oscil     k7, kFrq + (kFrq * .03) + k8, 14, .3

k9        expseg    1, ip3 * .7, 50, ip3 * .3, 2
k10       expseg    10, ip3 * .3, 45, ip3 * .7, 6
k11       linen     ip6, ip3 * .25, ip3, ip3 * .25
k12       randh     k9*kDepth, (k10*kRate)+rnd(3), .5
a2        oscil     k11, kFrq + (kFrq * .02) + k12, 1, .1

k13       linseg    .4, ip3 * .6, 46, ip3 * .4, 0
k14       linseg    18, ip3 * .1, 50, ip3 * .9, 2
k15       linen     ip6, ip3 * .2, ip3, ip3 * .3
k16       randh     k13*kDepth, (k14*kRate)+rnd(4), .8
a1        oscil     k15, kFrq + (kFrq * .01) + k16, 14, .3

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
kFeedback =         gkFeedback
iRt1      random    .5, 1
iRt2      random    .5, 1
iLoopTime =         i(gkLoopTime)
aL        comb      gadel, kFeedback*rnd(1), iLoopTime+rnd(.8)
aR        comb      gadel, kFeedback*rnd(1), iLoopTime+rnd(.5)
          outs      aL*gkMasterLvl, aR*gkMasterLvl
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
i 1  0   5  60 100
i 1  3.5 5  67 100
i 1  7   5  55 100
i 80 0   16
i 90 0   16
e
</CsScore>
</CsoundSynthesizer>
