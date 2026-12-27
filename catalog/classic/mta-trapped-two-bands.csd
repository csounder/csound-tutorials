<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; mta-trapped-two-bands.csd: Trapped, Now with Knobs: Two Bands of Noise
; Richard Boulanger. From The Csound Catalog: CsoundMeta: Worlds and Instruments. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

gkReTrigRate init      10  ; reTrigRate, 0.2 to 20
gkDur     init      0.5    ; Length of the gesture in seconds, 0.1 to 2
gkMasterLvl init      0.7  ; Level, 0 to 1
gkVerbLvl init      0.5    ; Reverb level, 0 to 1
gkAmp     init      0.7    ; Synth level, 0 to 1
gkFrq     init      1000   ; Frequency in Hz, 100 to 2000
gkRndFrq  init      1      ; Random frequency, 0.5 to 2
gkFltRange init      0.5   ; Filter: Range, 0.1 to 1
gkFltCF   init      1000   ; Filter: Center in Hz, 500 to 2000
gkFltBW   init      0.03   ; Filter: Bandwidth, 0.01 to 0.05
gkMasterRate init      1   ; Random: All rates, 0.5 to 2
gkRndRate1 init      13    ; Random: Rate 1, 0.1 to 32
gkRndRate2 init      10    ; Random: Rate 2, 0.1 to 32
gkRvbSend init      0.15   ; Reverb: Send, 0 to 1
gkRvbPan  init      0.9    ; Reverb: Speed of the panning, 0.001 to 9

          maxalloc  1, 6
          maxalloc  "Trapped08", 6
          maxalloc  "Reverb", 6

garvb     init      0

giSine    ftgen     1, 0, 8192, 10, 1
giFun20   ftgen     20, 0, 16, -2, 0, 30, 40, 45, 50, 40, 30, 20, 10, 5, 4, 3, 2, 1, 0, 0, 0
giFun21   ftgen     21, 0, 16, -2, 0, 20, 15, 10, 9, 8, 7, 6, 5, 4, 3, 2, 1, 0, 0

gkRevPan  init      6

          instr     1      ; p4 = MIDI key, p5 = velocity

iFunLen   =         16

iDur      =         i(gkDur)

iAmp      =         i(gkAmp)*p5/100

iFrq      =         i(gkFrq)*semitone(p4-60)*rnd(i(gkRndFrq))

kMastrRat =         gkMasterRate
iRndRate1 =         i(gkRndRate1)
iRndRate2 =         i(gkRndRate2)

kFltRange =         gkFltRange
iFltCF    =         i(gkFltCF)
kFltBW    =         gkFltBW

anoise    rand      .4

k1        transeg   iFrq, iDur, 0, iFltCF
k2        transeg   iRndRate1, iDur, 0, iRndRate1 * .93
k3        phasor    k2 * kMastrRat
k4        table     k3 * iFunLen, giFun20
aflt1     butterbp  anoise, k1 * kFltRange, 20 + (k4 * k1 * kFltBW), 1

k5        linsegr   iFltCF * .9, iDur * .8, iFrq * 1.4, iDur * .2, iFrq * 1.4
k6        transeg   iRndRate2 * .97, iDur, 0, iRndRate2
k7        phasor    k6 * kMastrRat
k8        tablei    k7 * iFunLen, giFun21
aflt2     butterbp  anoise, k5 * kFltRange, 30 + (k8 * k5 * (kFltBW * .9)), 1

k11       linenr    iAmp, .015, iDur, .85
a3        =         aflt1 * k11
a5        =         aflt2 * k11

k9        randh     1, k2
aL        =         ((a3 * k9) * .7) + ((a5 * k9) * .3)
k10       randh     1, k6
aR        =         ((a3 * k10) * .3) + ((a5 * k10) * .7)

kgate     transeg   1, iDur, 0, 0
amix      =         (aL + aR) * kgate

          outs      (aL * gkMasterLvl)*3.2, (aR * gkMasterLvl)*3.2
garvb     =         garvb + (a3 * gkRvbSend) ; (optional)

          endin

          instr     90
          denorm    garvb
k1        oscil     .5, gkRvbPan, 1
k2        =         .5 + k1
k3        =         1 - k2
asig      reverb    garvb, 3.1
          outs      ((asig * k2) * gkVerbLvl * gkMasterLvl)*3.2, (((asig * k3) * (-1)) * gkVerbLvl * gkMasterLvl)*3.2
garvb     =         0
          endin
</CsInstruments>
<CsScore>
; a phrase for the keyboard: p4 = MIDI key, p5 = velocity
i 1  0    3.5   60 100
i 1  2.45 3.5   64 100
i 1  4.9  3.5   55 100
i 1  7.35 3.5   67 100
i 90 0    14.85
e
</CsScore>
</CsoundSynthesizer>
