<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; rst-drc-dragonfly-dance.csd: Dr.C: Dragonfly Dance
; Dr.B & Dr.C (co-designed by Richard Boulanger and Dr.C). From The Csound Catalog: Csoundy Days: Pieces, Effects and Experiments. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          seed      0

giSine    ftgen     0, 0, 4096, 10, 1
gaRvbL    init      0
gaRvbR    init      0

          instr     1
; tribal drum: p4 MIDI pitch, p5 amp, p6 pan 0 to 1, p7 decay in seconds
iF        =         cpsmidinn(p4)
kEnv      =         expseg(1, p7, 0.001)
kF        =         expseg(iF * 2.5, 0.03, iF, 1, iF * 0.9)
aBody     =         oscili(1, kF, giSine) * kEnv
aSlap     =         butterbp(rand(1), iF * 4, iF * 2) * expseg(1, 0.03, 0.001) * 0.6
aD        =         tanh((aBody + aSlap) * 1.6) * p5
gaRvbL    +=        aD * 0.2 * sqrt(1 - p6)
gaRvbR    +=        aD * 0.2 * sqrt(p6)
          outs      (aD * sqrt(1 - p6))*.37, (aD * sqrt(p6))*.37
          endin

          instr     2
; shaker: p4 amp, p5 pan; noise swells in then dies
aS        =         butterbp(rand(1), 7000, 3000) * expseg(0.001, 0.012, 1, 0.07, 0.001) * p4
gaRvbL    +=        aS * 0.15 * sqrt(1 - p5)
gaRvbR    +=        aS * 0.15 * sqrt(p5)
          outs      (aS * sqrt(1 - p5))*.37, (aS * sqrt(p5))*.37
          endin

          instr     3
; dragonfly snare: tuned ringing shell, falling saw buzz, wires gated by a wing chop
          xtratim   (0.3)
kF        =         expseg(330, 0.04, 200, 0.3, 180)
aSaw      =         butterlp(vco2(1, kF), 2800) * expseg(1, 0.2, 0.001)
aShell    =         (oscili(1, 185, giSine) + oscili(0.5, 330, giSine)) * expseg(1, 0.28, 0.001)
aChop     =         tanh(oscili:a(1, 85, giSine) * 6) * 0.5 + 0.5
aN        =         butterhp(rand(1), 1800) * aChop * expseg(1, 0.3, 0.001)
aRing     =         butterbp(aN, 3200, 500) * 0.8
aD        =         tanh((aSaw * 0.4 + aShell * 0.5 + aN * 1.0 + aRing) * 1.4) * p4
gaRvbL    +=        aD * 0.25
gaRvbR    +=        aD * 0.25
          outs      (aD * 0.8)*.37, (aD * 0.8)*.37
          endin

          instr     4
; clave: two sine partials with a very fast decay; p4 amp, p5 pan
aC        =         (oscili(1, 2500, giSine) + oscili(0.4, 3730, giSine) * 0.6) * expseg(1, 0.05, 0.001)
aC        =         aC * p4 * 0.5
gaRvbL    +=        aC * 0.2 * sqrt(1 - p5)
gaRvbR    +=        aC * 0.2 * sqrt(p5)
          outs      (aC * sqrt(1 - p5))*.37, (aC * sqrt(p5))*.37
          endin

          instr     6
; hi-hat: ring-modulated square banks smear into noise; p4 amp, p5 decay (long = open), p6 pan
          xtratim   (0.3)
iDet      =         random:i(0.97, 1.03)
aA        =         vco2(1, 2000 * iDet, 10) + vco2(1, 3070 * iDet, 10) + vco2(1, 4310 * iDet, 10)
aB        =         vco2(1, 5230 * iDet, 10) + vco2(1, 6750 * iDet, 10) + vco2(1, 8110 * iDet, 10)
aM        =         butterhp(butterhp(aA * aB * 0.12, 7000), 7000)
aN1       =         butterhp(butterhp(rand(1), 7500), 7500) * 0.5
aN2       =         butterbp(rand(1), 10000, 4000) * 0.5
; open hats swell slightly then fade; closed hats snap off
aEnv      =         expseg(1, p5 * 0.3, 0.4, p5 * 0.7, 0.001)
aTick     =         butterhp(rand(1), 9000) * expseg(1, 0.004, 0.001) * 0.5
aD        =         ((aM + aN1 + aN2) * aEnv + aTick) * linen:a(1, 0.0008, p3, 0.04) * p4 * 1.3
gaRvbL    +=        aD * 0.1 * sqrt(1 - p6)
gaRvbR    +=        aD * 0.1 * sqrt(p6)
          outs      (aD * sqrt(1 - p6))*.37, (aD * sqrt(p6))*.37
          endin

          instr     7
; ride: dense ring-modulated metal, long noisy wash that blooms and shimmers, faint short bell, stick tick; p4 amp, p5 pan
          xtratim   (1.5)
aA        =         vco2(1, 1830, 10) + vco2(1, 2710, 10) + vco2(1, 3590, 10) + vco2(1, 4430, 10)
aB        =         vco2(1, 5170, 10) + vco2(1, 6290, 10) + vco2(1, 7410, 10) + vco2(1, 8830, 10)
aM        =         butterhp(aA * aB * 0.05, 4500) * expseg(1, 2.4, 0.001)
aShim     =         0.8 + 0.2 * oscili:a(1, 6.7, giSine)
aW1       =         butterhp(rand(1), 5000) * 0.25 * expseg(0.3, 0.1, 1, 2.2, 0.001) * aShim
aW2       =         butterbp(rand(1), 7500, 5000) * 0.3 * expseg(0.5, 0.05, 1, 1.4, 0.001)
aBell     =         (oscili(1, 4350, giSine) + oscili(0.5, 6130, giSine)) * 0.04 * expseg(1, 0.35, 0.001)
aTick     =         butterhp(rand(1), 5500) * expseg(1, 0.008, 0.001) * 0.4
aD        =         (aM + aW1 + aW2 + aBell + aTick) * linen:a(1, 0.001, p3, 0.3) * p4 * 1.6
gaRvbL    +=        aD * 0.2 * sqrt(1 - p5)
gaRvbR    +=        aD * 0.2 * sqrt(p5)
          outs      (aD * sqrt(1 - p5))*.37, (aD * sqrt(p5))*.37
          endin

          instr     8
; kick: sine with fast pitch drop, beater click, sub tail; p4 amp
          xtratim   (0.1)
kF        =         expseg(160, 0.025, 70, 0.12, 45, 0.5, 38)
aBody     =         oscili(1, kF, giSine) * expseg(1, 0.5, 0.001)
aClick    =         butterbp(rand(1), 3500, 2500) * expseg(1, 0.01, 0.001) * 0.35
aD        =         tanh((aBody * 1.4 + aClick) * 1.5) * linen:a(1, 0.001, p3, 0.05) * p4
gaRvbL    +=        aD * 0.05
gaRvbR    +=        aD * 0.05
          outs      aD*.37, aD*.37
          endin

          instr     9
; crash: dense ring-modulated metal, fast attack, long fading wash; p4 amp
          xtratim   (1)
aA        =         vco2(1, 1530, 10) + vco2(1, 2370, 10) + vco2(1, 3410, 10) + vco2(1, 4290, 10)
aB        =         vco2(1, 5090, 10) + vco2(1, 6170, 10) + vco2(1, 7330, 10) + vco2(1, 8690, 10)
aM        =         butterhp(aA * aB * 0.06, 3500) * expseg(1, 3, 0.001)
aW        =         butterhp(rand(1), 4000) * 0.5 * expseg(1, 0.15, 0.7, 2.8, 0.001)
aW2       =         butterbp(rand(1), 8000, 5000) * 0.4 * expseg(1, 2, 0.001)
aD        =         (aM + aW + aW2) * linen:a(1, 0.001, p3, 0.4) * p4 * 1.4
gaRvbL    +=        aD * 0.3
gaRvbR    +=        aD * 0.3
          outs      (aD * 0.85)*.37, (aD * 1.0)*.37
          endin

          instr     5
; conductor: five 15-second grooves with kicks, fills in each last bar, crash on each new groove
kS        init      -1
kLast     init      -1
kT        =         timeinsts()
kG        =         min(int(kT / 15), 4)
kR        =         (kG == 0 ? 7.333 : (kG == 1 ? 8.333 : (kG == 2 ? 6.333 : (kG == 3 ? 9.333 : 7.0))))
          if metro(kR) == 1 then
kS        =         (kS + 1) % 16
kSh       =         (kS % 4 == 0 ? 0.3 : 0.14)
kFill     =         ((kG * 15 + 15 - kT) < 16 / kR ? 1 : 0)
          if kG != kLast then
          schedulek(9, 0, 4, 0.3)
          schedulek(8, 0, 0.6, 0.8)
kLast     =         kG
          endif
          if kS == 0 || kS == 10 || (kS == 6 && kG != 1) || (kG == 3 && kS % 4 == 0) || (kG == 4 && kS == 7) then
          schedulek(8, 0, 0.6, kS == 0 ? 0.8 : 0.6)
          endif
          if kFill == 1 && kS >= 8 then
          schedulek(1, 0, 0.8, 62 - (kS - 8) * 2, 0.45, (kS - 8) / 8, 0.35)
          endif
          if kFill == 1 && kS >= 12 then
          schedulek(3, 0, 0.3, 0.15 + (kS - 12) * 0.08)
          endif
          if kFill == 1 && kS == 15 then
          schedulek(8, 0, 0.6, 0.8)
          endif
          if kG == 0 then
          if kS == 0 || kS == 3 || kS == 6 || kS == 9 || kS == 12 then
          schedulek(1, 0, 2, 43, 0.5, 0.45, 0.5)
          endif
          if kS == 4 || kS == 12 then
          schedulek(3, 0, 0.4, 0.4)
          endif
          schedulek(2, 0, 0.2, kSh, random:k(0.3, 0.7))
          elseif kG == 1 then
          if kS == 0 || kS == 5 || kS == 8 || kS == 11 then
          schedulek(1, 0, 1.5, 41, 0.55, 0.4, 0.5)
          endif
          if kS == 4 || kS == 12 || (kS == 7 && random:k(0, 1) < 0.5) || kS == 15 then
          schedulek(3, 0, 0.4, kS % 4 == 0 ? 0.42 : 0.2)
          endif
          if kS == 2 || kS == 10 || kS == 13 then
          schedulek(1, 0, 1, 53, 0.35, 0.7, 0.25)
          endif
          schedulek(2, 0, 0.2, kSh, random:k(0.3, 0.7))
          elseif kG == 2 then
          if kS == 0 || kS == 6 || kS == 10 then
          schedulek(1, 0, 2, 40, 0.55, 0.5, 0.6)
          endif
          if kS == 4 || kS == 12 then
          schedulek(3, 0, 0.4, 0.4)
          endif
          if kS == 11 || kS == 14 then
          schedulek(3, 0, 0.3, 0.18)
          endif
          if kS == 2 || kS == 8 || kS == 15 then
          schedulek(1, 0, 1.2, 48, 0.35, 0.2, 0.3)
          endif
          if kS % 2 == 0 then
          schedulek(2, 0, 0.2, kSh, random:k(0.3, 0.7))
          endif
          elseif kG == 3 then
          if kS % 4 == 0 || kS == 10 then
          schedulek(1, 0, 1.2, 38, 0.6, 0.5, 0.5)
          endif
          if kS == 4 || kS == 12 || kS == 14 then
          schedulek(3, 0, 0.4, 0.45)
          endif
          if kS % 4 == 3 || kS == 9 then
          schedulek(1, 0, 1, 45 + int(random:k(0, 4)) * 3, 0.35, random:k(0, 1), 0.25)
          endif
          schedulek(2, 0, 0.2, kSh, random:k(0.2, 0.8))
          else
          if kS == 0 || kS == 7 || kS == 10 then
          schedulek(1, 0, 2, 39, 0.6, 0.5, 0.6)
          endif
          if kS == 8 then
          schedulek(3, 0, 0.4, 0.5)
          endif
          if kS == 15 || kS == 5 then
          schedulek(3, 0, 0.3, 0.14)
          endif
          if kS == 3 || kS == 13 then
          schedulek(1, 0, 1, 50, 0.35, random:k(0.15, 0.85), 0.3)
          endif
          if kS % 2 == 1 then
          schedulek(2, 0, 0.2, 0.12, random:k(0.3, 0.7))
          endif
          endif
          if kG == 0 then
          if kS == 0 || kS == 3 || kS == 6 || kS == 10 || kS == 12 then
          schedulek(4, 0, 0.2, 0.3, 0.35)
          endif
          if kS % 2 == 0 && kS != 14 then
          schedulek(6, 0, 0.15, kS % 4 == 0 ? 0.2 : 0.12, 0.05, 0.65)
          endif
          if kS == 14 then
          schedulek(6, 0, 0.6, 0.18, 0.35, 0.65)
          endif
          elseif kG == 1 then
          if kS % 2 == 0 then
          schedulek(7, 0, 1.5, kS % 4 == 0 ? 0.22 : 0.14, 0.7)
          endif
          if kS % 4 == 3 then
          schedulek(6, 0, 0.15, 0.1, 0.05, 0.4)
          endif
          elseif kG == 2 then
          if kS == 0 || kS == 3 || kS == 7 || kS == 10 || kS == 12 then
          schedulek(4, 0, 0.2, 0.3, 0.6)
          endif
          if kS % 4 == 2 then
          schedulek(6, 0, 0.5, 0.18, 0.3, 0.6)
          elseif kS % 2 == 0 then
          schedulek(6, 0, 0.15, 0.1, 0.05, 0.6)
          endif
          elseif kG == 3 then
kAc       =         (kS % 4 == 2 ? 0.2 : 0.1)
          schedulek(6, 0, 0.15, kAc, 0.04, random:k(0.3, 0.7))
          if kS == 6 || kS == 14 then
          schedulek(6, 0, 0.6, 0.2, 0.4, 0.5)
          endif
          if kS == 0 || kS == 8 then
          schedulek(7, 0, 1.5, 0.2, 0.3)
          endif
          else
          if kS == 0 || kS == 3 || kS == 6 || kS == 10 || kS == 12 then
          schedulek(4, 0, 0.2, 0.28, 0.4)
          endif
          if kS % 2 == 0 then
          schedulek(7, 0, 1.5, kS % 8 == 0 ? 0.24 : 0.15, 0.65)
          endif
          if kS == 15 then
          schedulek(6, 0, 0.6, 0.15, 0.35, 0.35)
          endif
          endif
          endif
          endin

          instr     99
aWetL, aWetR reverbsc  gaRvbL, gaRvbR, 0.82, 6000
          outs      (aWetL * 0.3)*.37, (aWetR * 0.3)*.37
gaRvbL    =         0
gaRvbR    =         0
          endin
</CsInstruments>
<CsScore>
i 99 0    100
i 6  0.0  0.15 0.25 0.05 0.5
i 6  0.3  0.15 0.15 0.05 0.5
i 6  0.6  0.15 0.22 0.05 0.5
i 6  0.9  0.15 0.15 0.05 0.5
i 6  1.2  0.15 0.25 0.05 0.5
i 6  1.5  0.15 0.15 0.05 0.5
i 6  1.8  0.6  0.25 0.4  0.5
i 6  2.4  0.15 0.22 0.05 0.5
i 6  2.7  0.15 0.15 0.05 0.5
i 6  3.0  0.15 0.25 0.05 0.5
i 6  3.3  0.15 0.15 0.05 0.5
i 6  3.6  1.0  0.25 0.9  0.5
i 7  6.0  1.5  0.25 0.6
i 7  6.6  1.5  0.15 0.6
i 7  7.0  1.5  0.12 0.6
i 7  7.2  1.5  0.22 0.6
i 7  7.8  1.5  0.15 0.6
i 7  8.2  1.5  0.12 0.6
i 7  8.4  1.5  0.22 0.6
i 7  9.0  1.5  0.15 0.6
i 7  9.4  1.5  0.12 0.6
i 7  9.6  1.5  0.22 0.6
i 7  10.2 1.5  0.15 0.6
i 7  10.6 1.5  0.12 0.6
i 7  10.8 1.5  0.22 0.6
i 7  11.4 1.5  0.15 0.6
i 7  11.8 1.5  0.12 0.6
i 7  12.0 3.0  0.28 0.6
i 5  18   22
</CsScore>
</CsoundSynthesizer>
