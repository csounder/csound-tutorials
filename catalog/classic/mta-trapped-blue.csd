<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; mta-trapped-blue.csd: Trapped, Now with Knobs: Blue
; Richard Boulanger. From The Csound Catalog: CsoundMeta: Worlds and Instruments. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

gkMasterLvl init      0.7  ; Level, 0 to 1
gkDur     init      3      ; Length of the gesture in seconds, 2 to 9
gkAmp     init      0.5    ; Synth level, 0 to 1
gkRndNote init      0      ; Random step in semitones, -4 to 4
gkShakeRate init      6    ; Speed of the shake, 0 to 15
gkNumHarmonics init      10 ; Harmonics, 5 to 15
gkSweepRate init      0.3  ; Length of the sweep, 0.015 to 0.75
gkRvbSend init      0.15   ; Reverb: Send, 0 to 1
gkRvbPan  init      0.9    ; Reverb: Speed of the panning, 0.001 to 9
gkMacro1  init      1      ; Ratio, 0.5 to 2

garvb     init      0

giSine    ftgen     1, 0, 8192, 10, 1
giFun15   ftgen     15, 0, 8192, 9, 1, 1, 90

          instr     1      ; p4 = MIDI key, p5 = velocity

iDur      =         i(gkDur)
iAmp      =         i(gkAmp)*p5/100

iNote     =         p4+rnd(i(gkRndNote))

kShakeRate =         gkShakeRate

iNumHarmonics =         i(gkNumHarmonics)

iSweepRate =         i(gkSweepRate)

k1        randi     1, 30
k2        linseg    0, iDur * .5, 1, iDur * .5, 0
k3        linseg    .005, iDur * .71, .015, iDur * .29, .01
k4        oscil     k2, kShakeRate, 1, .2
k5        =         k4 + 2
icut      init      5000
ksweep    linseg    iNumHarmonics, iDur * iSweepRate, 1, iDur * (iDur - (iDur * iSweepRate)), 1

kenv      expseg    .001, iDur * .01, iAmp, iDur * .99, .001
aSig      gbuzz     kenv, (cpsmidinn(iNote) * gkMacro1) + k3, k5, ksweep, k1, 15
kgate     transeg   1, iDur, 0, 0
amix      =         aSig * kgate

          outs      aSig * gkMasterLvl, aSig * gkMasterLvl

garvb     =         garvb + (amix * gkRvbSend)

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
i 1  0    5    60 100
i 1  3.5  5    67 100
i 1  7    5    58 100
i 1  10.5 5    65 100
i 90 0    19.5
e
</CsScore>
</CsoundSynthesizer>
