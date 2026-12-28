<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; rst-drc-dragonfly-swarm.csd: Dr.C: A Swarm of Dragonflies
; Dr.B & Dr.C (co-designed by Richard Boulanger and Dr.C). From The Csound Catalog: Csoundy Days: Pieces, Effects and Experiments. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          seed      0

giSine    ftgen     0, 0, 4096, 10, 1
gaRvbL    init      0
gaRvbR    init      0
gkClose   init      0

          instr     5
; conductor: swarm density and closeness grow over 163 seconds
kP        =         limit:k(timeinsts() / 163, 0, 1)
gkClose   =         pow(kP, 1.3)
kRate     =         0.3 + 7 * pow(kP, 2.5)
          if metro(kRate) == 1 then
kNote     =         int(random:k(76, 94))
kDur      =         random:k(4, 7)
kAmp      =         0.14 * (1 - 0.65 * kP)
          schedulek(4, 0, kDur, kNote, kAmp)
          endif
          endin

          instr     4
; one dragonfly of the swarm: noisy gated wings, distance set by gkClose
iFreq     =         cpsmidinn(p4)
iAmp      =         p5
kEnv      =         linsegr(0, 0.5, 1, 0.5, 0.8, 0.5, 0)
kDart     =         randomi:k(-0.1, 0.1, 4)
kRate     =         28 + randomi:k(-10, 14, 7)
kWing     =         oscili:k(1, kRate, giSine)
kGate     =         limit:k((kWing - 0.2) * 4, 0, 1)
kDrop     =         limit:k(randomi:k(-0.5, 1.5, 11) * 4, 0, 1)
kFl       =         0.03 + 0.97 * kGate * kDrop
aBody     =         butterlp(vco2(1, iFreq * (1 + kDart)), iFreq * 1.5) * 0.08
kBand     =         3500 + randomi:k(-1800, 3000, 5)
aAir      =         butterbp(rand(1), kBand, kBand * 0.7) * 2.2
aSig      =         tanh((aBody + aAir) * kFl * kEnv) * iAmp * 1.5
; far voices are duller, near voices bright
aSig      =         butterlp(aSig, 2500 + 9000 * gkClose)
iPan      =         random:i(0.1, 0.9)
kPan      =         limit:k(iPan + 0.25 * oscili:k(1, random:i(0.05, 0.2), giSine), 0.02, 0.98)
kDry      =         0.08 + 0.92 * pow(gkClose, 2)
kSend     =         0.8 * (1 - 0.8 * gkClose)
gaRvbL    +=        aSig * kSend * sqrt(1 - kPan)
gaRvbR    +=        aSig * kSend * sqrt(kPan)
          outs      (aSig * kDry * sqrt(1 - kPan))*16, (aSig * kDry * sqrt(kPan))*16
          endin

          instr     6
; thunderous explosion: lowpassed noise burst plus falling sub sine
kEnv      =         expseg(0.0001, 0.01, 1, 1.5, 0.4, 10, 0.0001)
kCut      =         expseg(9000, 0.05, 3000, 3, 200, 9, 60)
aNoi      =         butterlp(butterlp(rand(1), kCut), kCut)
kF        =         expseg(90, 0.05, 60, 2, 32, 10, 24)
aSub      =         oscili(1, kF, giSine)
aBoom     =         dcblock2(tanh((aNoi * 3 + aSub * 1.5) * kEnv * 1.5)) * 0.8
gaRvbL    +=        aBoom * 0.5
gaRvbR    +=        aBoom * 0.5
          outs      aBoom*16, aBoom*16
          endin

          instr     99
aWetL, aWetR reverbsc  gaRvbL, gaRvbR, 0.93, 8000
          outs      (aWetL * 0.45)*16, (aWetR * 0.45)*16
gaRvbL    =         0
gaRvbR    =         0
          endin
</CsInstruments>
<CsScore>
i 99 0 36
i 5  0 36
</CsScore>
</CsoundSynthesizer>
