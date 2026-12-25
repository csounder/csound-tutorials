<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; lfx-echo.csd: LiveFX 1: Echo, String Resonator and Reverb
; Richard Boulanger. From The Csound Catalog: CsoundMeta: Live Effects. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

gaEchoL   init      0
gaEchoR   init      0
gaStresL  init      0
gaStresR  init      0
gaRevL    init      0
gaRevR    init      0

          instr     LiveFX1
kEchoLvl  init      0.75                       ; Echo, 0 to 1
kStresLvl init      0.75                       ; String resonator, 0 to 1
kVerbLvl  init      0.75                       ; Reverb, 0 to 1
kInputGainKnob init      1                     ; Input gain, 0 to 1

; audio input
aL        diskin2   "fox.wav", 1, 0, 1         ; in place of the live input
aR        =         aL

kInputGain =         kInputGainKnob

aL        =         aL * kInputGain
aR        =         aR * kInputGain

          vincr     gaEchoL, aL*kEchoLvl
          vincr     gaEchoR, aR*kEchoLvl
          vincr     gaStresL, aL*kStresLvl
          vincr     gaStresR, aR*kStresLvl
          vincr     gaRevL, aL*kVerbLvl
          vincr     gaRevR, aR*kVerbLvl

          endin

          instr     Echo                       ; MN3011 BBD Reverb from Steven Cook
kEchoModKnob init      1                       ; Echo change, 0.01 to 2
kDryWetKnob init      0.9                      ; Dry/wet, 0 to 1
          denorm    gaEchoL, gaEchoR

ifdbkL    init      .31
iEchoL    init      .34
afdbkL    init      0
idelayL   init      4.35

kEchoMOD  =         kEchoModKnob
kEchoMOD  portk     kEchoMOD, .2

gaEchoL   =         gaEchoL + afdbkL*ifdbkL

abufL     delayr    2
atap1L    deltapi   .0396*idelayL*kEchoMOD
atap2L    deltapi   .0662*idelayL
atap3L    deltapi   .1194*idelayL*kEchoMOD
atap4L    deltapi   .1726*idelayL
atap5L    deltapi   .2790*idelayL*kEchoMOD
atap6L    deltapi   .3328*idelayL
          delayw    gaEchoL

afdbkL    butterlp  atap6L, 7000
abbdL     sum       atap1L, atap2L, atap3L, atap4L, atap5L, atap6L
abbdL     butterlp  abbdL, 7000

aL        =         gaEchoL + (abbdL*iEchoL)

ifdbkR    init      .5
iEchoR    init      .5
afdbkR    init      .4
idelayR   init      4.6

gaEchoR   =         gaEchoR + afdbkR*ifdbkR

abufR     delayr    1
atap1R    deltapi   .0396*idelayR
atap2R    deltapi   .0662*idelayR*kEchoMOD
atap3R    deltapi   .1194*idelayR
atap4R    deltapi   .1726*idelayR*kEchoMOD
atap5R    deltapi   .2790*idelayR
atap6R    deltapi   .3328*idelayR*kEchoMOD
          delayw    gaEchoL

afdbkR    butterlp  atap6R, 7000
abbdR     sum       atap1R, atap2R, atap3R, atap4R, atap5R, atap6R

abbdR     butterlp  abbdR, 7000

aR        =         gaEchoR + (abbdR*iEchoR)

kDryWet   =         kDryWetKnob
amixL     ntrpol    gaEchoL, aL, kDryWet
amixR     ntrpol    gaEchoR, aR, kDryWet
          outs      amixL*.26, amixR*.26

          clear     gaEchoL, gaEchoR
          endin

          instr     Streson                    ; 'Streson' resonator bank after Steven Cook
kStresMod init      0.5                        ; Resonator change, 0.2 to 2
kDryWetKnob init      0.9                      ; Dry/wet, 0 to 1
          denorm    gaStresL, gaStresR

kMod      =         kStresMod
kMod      portk     kMod, .1

ifdbk     =         .989

ipitch1L  =         cpsmidinn(36)+int(rnd(6))  ; Filter 1 freq
ipitch2L  =         cpsmidinn(50)+int(rnd(5))  ; Filter 2 freq
ipitch3L  =         cpsmidinn(52)+int(rnd(4))  ; Filter 3 freq
ipitch4L  =         cpsmidinn(53)+int(rnd(3))  ; Filter 4 freq
ipitch5L  =         cpsmidinn(55)+int(rnd(5))  ; Filter 5 freq
ipitch6L  =         cpsmidinn(59)+int(rnd(8))  ; Filter 6 freq

ares1L    streson   gaStresL, ipitch1L*kMod, ifdbk
ares2L    streson   gaStresL, ipitch2L*kMod, ifdbk
ares3L    streson   gaStresL, ipitch3L*kMod, ifdbk
ares4L    streson   gaStresL, ipitch4L*kMod, ifdbk
ares5L    streson   gaStresL, ipitch5L*kMod, ifdbk
ares6L    streson   gaStresL, ipitch6L*kMod, ifdbk

aL        =         (ares1L + ares2L + ares3L + ares4L + ares5L + ares6L) * .5

ipitch1R  =         cpsmidinn(25)+rnd(3)       ; Filter 1 freq
ipitch2R  =         cpsmidinn(33)+rnd(3)       ; Filter 2 freq
ipitch3R  =         cpsmidinn(41)+rnd(3)       ; Filter 3 freq
ipitch4R  =         cpsmidinn(59)+rnd(3)       ; Filter 4 freq
ipitch5R  =         cpsmidinn(64)+rnd(3)       ; Filter 5 freq
ipitch6R  =         cpsmidinn(77)+rnd(3)       ; Filter 6 freq

ares1R    streson   gaStresR, ipitch1R*kMod, ifdbk
ares2R    streson   gaStresR, ipitch2R*kMod, ifdbk
ares3R    streson   gaStresR, ipitch3R*kMod, ifdbk
ares4R    streson   gaStresR, ipitch4R*kMod, ifdbk
ares5R    streson   gaStresR, ipitch5R*kMod, ifdbk
ares6R    streson   gaStresR, ipitch6R*kMod, ifdbk

aR        =         (ares1R + ares2R + ares3R + ares4R + ares5R + ares6R) * .5

kDryWet   =         kDryWetKnob
amixL     ntrpol    gaStresL, aL, kDryWet
amixR     ntrpol    gaStresR, aR, kDryWet
          outs      amixL*.26, amixR*.26

          clear     gaStresL, gaStresR
          endin

          instr     Reverb
kVerbModKnob init      0.8                     ; Reverb change, 0.1 to 0.98
kDryWetKnob init      0.9                      ; Dry/wet, 0 to 1
          denorm    gaRevL, gaRevR
kverbMod  =         kVerbModKnob
kverbMod  portk     kverbMod, .2
aL, aR    reverbsc  gaRevL, gaRevR, kverbMod, 12000, sr, 0.5, 1

kDryWet   =         kDryWetKnob
amixL     ntrpol    gaRevL, aL, kDryWet
amixR     ntrpol    gaRevR, aR, kDryWet
          outs      amixL*.26, amixR*.26

          clear     gaRevL, gaRevR
          endin
</CsInstruments>
<CsScore>
i "LiveFX1" 0 24
i "Echo"    0 24
i "Streson" 0 24
i "Reverb"  0 24
e
</CsScore>
</CsoundSynthesizer>
