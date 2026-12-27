<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; mta-trapped-steps.csd: Trapped, Now with Knobs: Accelerating Steps
; Richard Boulanger. From The Csound Catalog: CsoundMeta: Worlds and Instruments. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

gkDur     init      1     ; Length of the gesture in seconds, 0.005 to 2
gkMasterLvl init      0.7 ; Level, 0 to 1
gkSynthLvl init      0.7  ; Synth level, 0 to 1
gkNoiseLvl init      0.2  ; Noise level, 0 to 1
gkVerbLvl init      0.5   ; Reverb level, 0 to 1
gkFrq     init      1300  ; Frequency in Hz, 100 to 4000
gkRndFrq  init      2     ; Random frequency, 1 to 4
gkFltStrt init      100   ; Filter: Start in Hz, 50 to 2000
gkFltPeak init      500   ; Filter: Peak in Hz, 50 to 2000
gkFltBW   init      0.07  ; Filter: Bandwidth, 0.01 to 0.5
gkRvbSend init      0.15  ; Reverb: Send, 0 to 1
gkRvbPan  init      6     ; Reverb: Speed of the panning, 0.001 to 6

garvb     init      0

giFun01   ftgen     01, 0, 8192, 10, 1
giFun22   ftgen     22, 0, 8, -2, .001, .004, .007, .003, .002, .005, .009, .006

          instr     1     ; p4 = MIDI key, p5 = velocity

ip3       =         i(gkDur)
ip5       =         i(gkSynthLvl)*p5/100
ip4       =         i(gkFrq)*semitone(p4-60)*rnd(i(gkRndFrq))

iFltStrt  =         i(gkFltStrt)+rnd(30)
iFltPeak  =         i(gkFltPeak)+rnd(100)
iFltBW    =         i(gkFltBW)+rnd(.1)

ifuncl    =         8

k1        linseg    0, ip3 * .8, 8, ip3 * .2, 0
k2        phasor    k1
k3        table     k2 * ifuncl, 22

kGate     transeg   1, ip3, 0, 0
kCut      transeg   iFltStrt, ip3 * .7, 1, iFltPeak, ip3 * .3, iFltStrt * .9, 6

anoise    rand      10
aFlt      butterbp  anoise * gkNoiseLvl * .6, 20 + (kCut + ip4), 20 + (kCut * iFltBW), 1
aSig      oscil     kGate * ip5, ip4 + k3, 1
aMix      =         kGate * (aSig + aFlt) * .5
          outs      (aMix * gkMasterLvl)*2.5, (aMix * gkMasterLvl)*2.5
garvb     =         garvb + (aMix * gkRvbSend)
          endin

          instr     90
          denorm    garvb
k1        oscil     .5, gkRvbPan, 1
k2        =         .5 + k1
k3        =         1 - k2
aSig      reverb    garvb, 3.1
          outs      ((aSig * k2) * gkVerbLvl * gkMasterLvl)*2.5, (((aSig * k3) * (-1)) * gkVerbLvl * gkMasterLvl)*2.5
garvb     =         0
          endin
</CsInstruments>
<CsScore>
; a phrase for the keyboard: p4 = MIDI key, p5 = velocity
i 1  0 1  60 100
i 1  1 1  62 100
i 1  2 1  67 100
i 1  3 1  55 100
i 1  4 1  72 100
i 1  5 1  48 100
i 90 0 10
e
</CsScore>
</CsoundSynthesizer>
