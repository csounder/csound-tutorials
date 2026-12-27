<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; mta-trapped-table-rhythm.csd: Trapped, Now with Knobs: Rhythm from a Table
; Richard Boulanger. From The Csound Catalog: CsoundMeta: Worlds and Instruments. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

gkDur     init      4     ; Length of the gesture in seconds, 1 to 9
gkMasterLvl init      0.8 ; Level, 0 to 1
gkVerbLvl init      0.4   ; Reverb level, 0 to 1
gkAmp     init      0.7   ; Synth level, 0 to 1
gkStrtFrq init      400   ; Filter: Start in Hz, 20 to 3000
gkEndFrq  init      1200  ; Filter: End in Hz, 22 to 4000
gkRndFrq  init      300   ; Random frequency, 0 to 1000
gkBw      init      0.03  ; Filter: Bandwidth, 0.001 to 0.1
gkRate    init      10    ; Speed, 0.6 to 17
gkRvbSend init      0.8   ; Reverb: Send, 0 to 1
gkRvbPan  init      4     ; Reverb: Speed of the panning, 0.01 to 9

gaRvb     init      0

giFn01    ftgen     1, 0, 8192, 10, 1
giFn19    ftgen     19, 0, 8, 2, 1, 7, 10, 7, 6, 5, 4, 2

          instr     1     ; p4 = MIDI key, p5 = velocity

iFnLen    =         8

iDur      =         i(gkDur)

iAmp      =         i(gkAmp)*p5/100

iStFltFrq =         i(gkStrtFrq)*semitone(p4-60)+rnd(i(gkRndFrq))
iEndFltFrq =         i(gkEndFrq)*semitone(p4-60)+rnd(i(gkRndFrq))

kRate     =         gkRate

kBW       =         gkBw

kPhase    phasor    kRate
k2        table     kPhase * iFnLen, 19
aNoise    rand      .4
k3        expon     iStFltFrq, iDur, iEndFltFrq
aSig      butterbp  aNoise*iAmp, k3 * k2, k3 * kBW, 1

          outs      (aSig * gkMasterLvl)*5.9, (aSig * gkMasterLvl)*5.9
gaRvb     =         gaRvb + (aSig * gkRvbSend)
          endin

          instr     90
          denorm    gaRvb
k1        oscil     .5, gkRvbPan, 1
k2        =         .5 + k1
k3        =         1 - k2
aSig      reverb    gaRvb, 2.1
          outs      ((aSig * k2) * gkVerbLvl * gkMasterLvl)*5.9, (((aSig * k3) * (-1)) * gkVerbLvl * gkMasterLvl)*5.9
gaRvb     =         0
          endin
</CsInstruments>
<CsScore>
; a phrase for the keyboard: p4 = MIDI key, p5 = velocity
i 1  0   4    60 100
i 1  2.8 4    67 100
i 1  5.6 4    55 100
i 90 0   13.6
e
</CsScore>
</CsoundSynthesizer>
