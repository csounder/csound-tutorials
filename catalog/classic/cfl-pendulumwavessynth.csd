<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; cfl-pendulumwavessynth.csd: Pendulum Waves Synth
; Takahiko Tsuchiya. From The Csound Catalog: Csound for Live. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          seed      0

          turnon    2

gisine    ftgen     1, 0, 4096, 10, 1
gisaw     ftgen     2, 0, 32, 10, 1
          instr     1999   ; the end
          event_i   "e", 0, 7
          endin

          instr     1

kgain_    init      -18    ; Amplitude: Gain, -96 to 0
kgain     =         kgain_
kgain     =         ampdbfs(kgain)

iampvel   =         1*p5/127

iatk      =         3      ; Amplitude: Attack, 0.002 to 8
idcy      =         0.002  ; Amplitude: Decay, 0.002 to 8
isus      =         1      ; Amplitude: Sustain, 0 to 1
irel      =         2      ; Amplitude: Release, 0.008 to 8
kampenv   madsr     iatk, idcy, isus, irel

kamp      =         kgain * iampvel * kampenv

ifrq      =         cpsmidinn(p4)

kpb       init      0

ipbrng    =         2      ; Pitchbend range, 0 to 12
kpb       =         powoftwo(kpb * ipbrng / 12)

kfrq      =         ifrq * kpb

ivoices   =         2      ; Voice: Layer, 1 to 4
kdetune_  init      0.047245 ; Voice: Detune, 0 to 1
kdetune   =         kdetune_
kdetune   =         kdetune * 0.05
kspread_  init      1      ; Voice: Spread, 0 to 1
kspread   =         kspread_
kspread   =         kspread * 0.5

          if ivoices == 1 then
asig      oscilikt  kamp, kfrq, 2
asigL     =         asig * 0.75
asigR     =         asig * 0.75

          elseif ivoices == 2 then
kfrq1     =         kfrq * (1 + kdetune)
asig1     oscilikt  kamp, kfrq1, 2
asig1L    =         asig1 * (0.5 + kspread)
asig1R    =         asig1 * (0.5 - kspread)

kfrq2     =         kfrq * (1 - kdetune)
asig2     oscilikt  kamp, kfrq2, 2
asig2L    =         asig2 * (0.5 - kspread)
asig2R    =         asig2 * (0.5 + kspread)

asigL     =         asig1L + asig2L
asigR     =         asig1R + asig2R

          elseif ivoices == 3 then
asig0     oscilikt  kamp, kfrq, 2
asig0     =         asig0 * 0.5

kfrq1     =         kfrq * (1 + kdetune)
asig1     oscilikt  kamp, kfrq1, 2
asig1L    =         asig1 * (0.5 + kspread)
asig1R    =         asig1 * (0.5 - kspread)

kfrq2     =         kfrq * (1 - kdetune)
asig2     oscilikt  kamp, kfrq2, 2
asig2L    =         asig2 * (0.5 - kspread)
asig2R    =         asig2 * (0.5 + kspread)

asigL     =         asig0 + asig1L + asig2L
asigR     =         asig0 + asig1R + asig2R

          elseif ivoices == 4 then
kfrq1     =         kfrq * (1 + kdetune / 2)
asig1     oscilikt  kamp, kfrq1, 2
asig1L    =         asig1 * (0.5 + kspread / 2)
asig1R    =         asig1 * (0.5 - kspread / 2)

kfrq2     =         kfrq * (1 - kdetune / 2)
asig2     oscilikt  kamp, kfrq2, 2
asig2L    =         asig2 * (0.5 - kspread / 2)
asig2R    =         asig2 * (0.5 + kspread / 2)

kfrq3     =         kfrq * (1 + kdetune)
asig3     oscilikt  kamp, kfrq3, 2
asig3L    =         asig3 * (0.5 + kspread)
asig3R    =         asig3 * (0.5 - kspread)

kfrq4     =         kfrq * (1 - kdetune)
asig4     oscilikt  kamp, kfrq4, 2
asig4L    =         asig4 * (0.5 - kspread)
asig4R    =         asig4 * (0.5 + kspread)

asigL     =         asig1L + asig2L + asig3L + asig4L
asigR     =         asig1R + asig2R + asig3R + asig4R
          endif

kLPFfrq_  init      2200   ; Lowpass frequency, 200 to 22000
kLPFfrq   =         kLPFfrq_
kLPFfrq   port      kLPFfrq, .01, -1
asigL     butlp     asigL, kLPFfrq
asigR     butlp     asigR, kLPFfrq

asigL     clip      asigL, 1, .95
asigR     clip      asigR, 1, .95
          outs      asigL*16, asigR*16

          endin

          instr     2

krate     init      0.5    ; Speed, 0.1 to 20

; write sine values at continuously changing freq into f-table 2

k0        oscil     1, krate * 0 / 64 + .01, 1
          tablew    k0, 0, 2
k1        oscil     1, krate * 1 / 64 + .01, 1
          tablew    k1, 1, 2
k2        oscil     1, krate * 2 / 64 + .01, 1
          tablew    k2, 2, 2
k3        oscil     1, krate * 3 / 64 + .01, 1
          tablew    k3, 3, 2
k4        oscil     1, krate * 4 / 64 + .01, 1
          tablew    k4, 4, 2
k5        oscil     1, krate * 5 / 64 + .01, 1
          tablew    k5, 5, 2
k6        oscil     1, krate * 6 / 64 + .01, 1
          tablew    k6, 6, 2
k7        oscil     1, krate * 7 / 64 + .01, 1
          tablew    k7, 7, 2
k8        oscil     1, krate * 8 / 64 + .01, 1
          tablew    k8, 8, 2
k9        oscil     1, krate * 9 / 64 + .01, 1
          tablew    k9, 9, 2
k10       oscil     1, krate * 10 / 64 + .01, 1
          tablew    k10, 10, 2
k11       oscil     1, krate * 11 / 64 + .01, 1
          tablew    k11, 11, 2
k12       oscil     1, krate * 12 / 64 + .01, 1
          tablew    k12, 12, 2
k13       oscil     1, krate * 13 / 64 + .01, 1
          tablew    k13, 13, 2
k14       oscil     1, krate * 14 / 64 + .01, 1
          tablew    k14, 14, 2
k15       oscil     1, krate * 15 / 64 + .01, 1
          tablew    k15, 15, 2

; fold back

k16       oscil     1, krate * (32-16) / 64 + .01, 1
          tablew    k16, 16, 2
k17       oscil     1, krate * (32-17) / 64 + .01, 1
          tablew    k17, 17, 2
k18       oscil     1, krate * (32-18) / 64 + .01, 1
          tablew    k18, 18, 2
k19       oscil     1, krate * (32-19) / 64 + .01, 1
          tablew    k19, 19, 2
k20       oscil     1, krate * (32-20) / 64 + .01, 1
          tablew    k20, 20, 2
k21       oscil     1, krate * (32-21) / 64 + .01, 1
          tablew    k21, 21, 2
k22       oscil     1, krate * (32-22) / 64 + .01, 1
          tablew    k22, 22, 2
k23       oscil     1, krate * (32-23) / 64 + .01, 1
          tablew    k23, 23, 2
k24       oscil     1, krate * (32-24) / 64 + .01, 1
          tablew    k24, 24, 2
k25       oscil     1, krate * (32-25) / 64 + .01, 1
          tablew    k25, 25, 2
k26       oscil     1, krate * (32-26) / 64 + .01, 1
          tablew    k26, 26, 2
k27       oscil     1, krate * (32-27) / 64 + .01, 1
          tablew    k27, 27, 2
k28       oscil     1, krate * (32-28) / 64 + .01, 1
          tablew    k28, 28, 2
k29       oscil     1, krate * (32-29) / 64 + .01, 1
          tablew    k29, 29, 2
k30       oscil     1, krate * (32-30) / 64 + .01, 1
          tablew    k30, 30, 2
k31       oscil     1, krate * (32-31) / 64 + .01, 1
          tablew    k31, 31, 2

          endin
</CsInstruments>
<CsScore>
i 1999 0 7  ; stops after 7 seconds
t 0 120  ; BPM

; a phrase for the keyboard: p4 = MIDI key, p5 = velocity
i 1 0   0.57 48 100
i 1 0.6 0.57 55 80
i 1 1.2 0.57 60 90
i 1 1.8 0.57 63 85
i 1 2.4 0.57 67 95
i 1 3   0.57 72 110
i 1 3.6 0.57 70 90
i 1 4.2 1.14 67 80
</CsScore>
</CsoundSynthesizer>
