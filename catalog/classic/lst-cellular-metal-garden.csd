<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; lst-cellular-metal-garden.csd: Cellular Metal Garden
; Dr.B & Dr.C (co-designed by Richard Boulanger and Dr.C). From The Csound Catalog: Last Finds. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; Shared acoustic palette. Modal membrane ratios adapted from the Physical Drum Kit.
          seed      0

gaLeft    init      0
gaRight   init      0
gaSendL   init      0
gaSendR   init      0
gkDensity init      1
gkHard    init      .5
gkTune    init      1
gkRoom    init      1
gkLevel   init      1

; One first-principles damped mode: a force impulse drives a decaying sinusoid.
          opcode    ImpactMode, a, iii
iHz, iT60, iPhase xin
aDecay    expseg    1, iT60, .001, iT60, .000001
aMode     oscili    aDecay, iHz, -1, iPhase
          xout      aMode
          endop

; Instrument 10: material, force, pitch ratio, pan, hardness (0..1).
          instr     10
iKind     =         int(p4)
iForce    =         limit(p5, 0, 1)
iTune     =         limit(p6*i(gkTune), .45, 2.2)
iPan      =         limit(p7, 0, 1)
iHard     =         limit(p8 + .8*(i(gkHard)-.5), 0, 1)
aNoise    rand      1
aClickEnv expseg    1, .003 + .009 * (1 - iHard), .001
aClick    butterlp  aNoise * aClickEnv, 900 + 9500 * iHard
          if iKind == 0 || iKind == 8 then
; Circular membrane: Bessel-ratio partials, with an off-centre strike.
iF        =         (iKind == 0 ? 43 : 74) * iTune
a0        ImpactMode iF, (iKind == 0 ? .94 : .53), 0
a1        ImpactMode iF * 1.593, .34, 0
a2        ImpactMode iF * 2.136, .23, 0
a3        ImpactMode iF * 2.295, .19, 0
a4        ImpactMode iF * 2.653, .15, 0
aSig      =         .68*a0 + .31*a1 + .14*a2 + .1*a3 + .09*a4 + (iKind == 0 ? .11 : .28)*aClick
          elseif iKind == 1 then
; Inharmonic struck steel, with a close pair that beats after the strike.
iF        =         410 * iTune
a0        ImpactMode iF, .32, 0
a1        ImpactMode iF * 2.71, .58, 0
a2        ImpactMode iF * 2.76, .49, 0
a3        ImpactMode iF * 4.08, .26, 0
a4        ImpactMode iF * 6.42, .17, 0
aSig      =         .28*a0 + .21*a1 + .19*a2 + iHard*(.16*a3 + .13*a4) + .24*aClick
          elseif iKind == 2 then
; Tam-tam plate: split low modes plus harder-strike bloom at high modes.
iF        =         103 * iTune
a0        ImpactMode iF, 2.35, 0
a1        ImpactMode iF * 1.41, 1.9, 0
a2        ImpactMode iF * 2.31, 1.6, 0
a3        ImpactMode iF * 3.79, 1.28, 0
a4        ImpactMode iF * 5.18, 1.01, 0
a5        ImpactMode iF * 5.31, .92, 0
a6        ImpactMode iF * 8.45, .7, 0
aBloom    linseg    .15, .05, .5, .14, 1, .9, .35
aSig      =         .23*a0 + .17*a1 + .21*a2 + .13*a3 + aBloom*(.23*a4 + .19*a5 + .18*iHard*a6) + .19*aClick
          elseif iKind == 3 then
; Guiro: accelerating contacts excite two hollow shell resonances.
kRate     linseg    17*iTune, p3*.65, 75*iTune, p3*.35, 31*iTune
aPhase    phasor    kRate
aTeeth    limit     (1 - aPhase*12), 0, 1
aR1       reson     aNoise*aTeeth, 720*iTune, 135, 1
aR2       reson     aNoise*aTeeth, 1740*iTune, 350, 1
aSig      =         .9*aR1 + .7*aR2 + .3*aNoise*aTeeth
          elseif iKind == 4 then
; Maraca: irregular seed collisions excite a bright shell.
aGrains   dust2     1, 440*iTune
aR1       reson     aGrains, 2730*iTune, 970, 1
aR2       reson     aGrains, 5200*iTune, 1800, 1
aShake    linseg    0, p3*.18, 1, p3*.52, .7, p3*.3, 0
aSig      =         aShake*(1.7*aR1 + 1.4*aR2 + .27*aGrains)
          elseif iKind == 5 || iKind == 12 then
; Bossed gong: stable pitched center, beating pairs and an upper bloom.
iF        =         (iKind == 5 ? 116 : 207)*iTune
a0        ImpactMode iF, 3.2, 0
a1        ImpactMode iF*1.014, 2.65, 0
a2        ImpactMode iF*1.51, 1.92, 0
a3        ImpactMode iF*2.03, 2.4, 0
a4        ImpactMode iF*2.055, 1.86, 0
a5        ImpactMode iF*3.47, 1.44, 0
a6        ImpactMode iF*5.72, 1.10, 0
aBloom    linseg    .16, .11, .76, .23, 1, .75, .54
aSig      =         .41*a0 + .25*a1 + .15*a2 + aBloom*(.35*a3 + .25*a4 + .21*a5 + .19*iHard*a6) + .13*aClick
          elseif iKind == 6 then
; Glass bell: bright, widely spaced modes lose energy at different rates.
iF        =         620*iTune
a0        ImpactMode iF, 1.45, 0
a1        ImpactMode iF*1.51, 1.12, 0
a2        ImpactMode iF*2.13, .76, 0
a3        ImpactMode iF*2.58, 1.29, 0
a4        ImpactMode iF*3.76, .54, 0
aSig      =         .32*a0 + .24*a1 + .22*a2 + .17*a3 + .14*iHard*a4
          elseif iKind == 7 then
; Sustained friction approximation: stick-slip excitation of a bowed plate.
kRate     oscili    9, .69
aSlip     phasor    120*iTune + kRate
aFriction =         tanh(6*sin(6.2831853*aSlip))*.32 + aNoise*.65
a0        mode      aFriction, 323*iTune, 34
a1        mode      aFriction, 477*iTune, 81
a2        mode      aFriction, 691*iTune, 113
a3        mode      aFriction, 1169*iTune, 141
aBow      linseg    0, p3*.4, 1, p3*.25, .8, p3*.35, 0
aSig      =         aBow*tanh(.045*a0 + .053*a1 + .041*a2 + .028*a3)
          elseif iKind == 9 then
; Timpani: selected near-harmonic modes of an air-loaded kettle membrane.
iF        =         108*iTune
a0        ImpactMode iF, 1.22, 0
a1        ImpactMode iF*1.50, .87, 0
a2        ImpactMode iF*1.99, .66, 0
a3        ImpactMode iF*2.47, .46, 0
a4        ImpactMode iF*2.92, .35, 0
aSig      =         .53*a0+.30*a1+.22*a2+.16*a3+.10*a4+.15*aClick
          elseif iKind == 10 then
; Slotted woodblock: short shell modes plus the air cavity.
iF        =         720*iTune
a0        ImpactMode iF, .135, 0
a1        ImpactMode iF*1.68, .074, 0
a2        ImpactMode iF*2.51, .054, 0
a3        ImpactMode iF*3.88, .038, 0
aSig      =         .49*a0+.32*a1+.24*a2+.13*a3+.32*aClick
          elseif iKind == 11 then
; Tuned wooden mallet bar: 1:4:10 plus a low air resonator.
iF        =         263*iTune
a0        ImpactMode iF, .95, 0
a1        ImpactMode iF*1.009, .59, 0
a2        ImpactMode iF*4, .22, 0
a3        ImpactMode iF*9.98, .085, 0
aSig      =         .57*a0+.17*a1+(.17+.20*iHard)*a2+.25*iHard*a3+.09*aClick
          else
aSig      =         0
          endif

aEdge     linseg    0, .0012, 1, p3-.0312, 1, .03, 0
aSig      =         tanh(aSig) * iForce * aEdge
aLeft, aRight pan2      aSig, iPan
gaLeft    +=        aLeft
gaRight   +=        aRight
gaSendL   +=        aLeft * (.15 + .25 * (iKind == 2 || iKind >= 5 ? 1 : 0))
gaSendR   +=        aRight * (.15 + .25 * (iKind == 2 || iKind >= 5 ? 1 : 0))
          endin

          instr     99
; p4 = dry gain, p5 = space, p6 = feedback, p7 = output safety fade.
aWetL, aWetR reverbsc  gaSendL, gaSendR, p6, 7800
aEnd      linseg    1, p3-p7, 1, p7, 0
kRoom     port      gkRoom, .06, 1
aLeft     dcblock2  gaLeft*p4 + aWetL*p5*kRoom
aRight    dcblock2  gaRight*p4 + aWetR*p5*kRoom
kLevel    port      gkLevel, .04, 1
          outs      .88*aEnd*tanh(aLeft*kLevel), .88*aEnd*tanh(aRight*kLevel)
          clear     gaLeft, gaRight, gaSendL, gaSendR
          endin

; Shared event lengths, long enough for the modes to decay naturally.
giTimes   ftgen     0, 0, 16, -2, 1.2, .8, 2.9, .43, .27, 3.65, 1.8, 2.65, .85, 1.48, .25, 1.19, 3.65

; Four stations, each clocked independently. Edit pulse count / steps to reshape the mesh.
giPeriods ftgen     0, 0, 4, -2, .183, .229, .291, .347
giSteps   ftgen     0, 0, 4, -2, 7, 9, 11, 13
giPulses  ftgen     0, 0, 4, -2, 3, 4, 4, 5
giKinds   ftgen     0, 0, 16, -2, 5, 12, 5, 2, 0, 8, 9, 9, 11, 11, 6, 11, 10, 7, 10, 10
giPitch   ftgen     0, 0, 16, -2, .5, .57, .65, .76, .72, .86, .94, 1.11, .69, .88, 1.17, 1.36, .7, .89, 1.06, 1.21

          instr     1
kCells[]  init      16
kNew[]    init      16
kBeat[]   init      4
kDue[]    init      4
kCells[2] init      1
kCells[7] init      1
kCells[8] init      1
kCells[13] init      1
kDue[1]   init      .42
kDue[2]   init      1.07
kDue[3]   init      1.75
kGen      init      0
kNextGen  init      .66
kAge      timeinsts
          if timeinstk() == 1 then
          event     "i", 10, 0, 3.65, 5, .82, .92, .27, .47
          event     "i", 10, 1.55, 3.65, 12, .63, .96, .76, .48
          endif
kPopulation init      4
          if kAge >= kNextGen then
kI        =         0
kPopulation =         0
          while kI < 16 do
kLeft     =         kCells[(kI+15)%16]
kCentre   =         kCells[kI]
kRight    =         kCells[(kI+1)%16]
; Rule 110: live when centre or right is live except for 111.
kNew[kI]  =         (kCentre+kRight > 0 && kLeft+kCentre+kRight < 3 ? 1 : 0)
kPopulation +=        kNew[kI]
kI        +=        1
          od
          if kPopulation == 0 then
kNew[(kGen+3)%16] =         1
kPopulation =         1
          endif
kI        =         0
          while kI < 16 do
kCells[kI] =         kNew[kI]
kI        +=        1
          od
kGen      +=        1
kNextGen  +=        (kAge < 6 ? .68 : (kAge < 16 ? .44 : .91))
          endif

kBand     =         0
          while kBand < 4 do
          if kAge >= kDue[kBand] then
kSteps    table     kBand, giSteps
kPulses   table     kBand, giPulses
kTime     table     kBand, giPeriods
kStep     =         kBeat[kBand]
kPulse    =         (((kStep * kPulses) % kSteps) < kPulses ? 1 : 0)
kLocal    =         (kStep + kGen) % 4
kCell     =         kBand*4 + kLocal
kOpen     =         (kAge < 5.5 ? (kBand == 0 || kBand == 2 ? 1 : 0) : (kAge < 17 || kBand != 1 ? 1 : 0))
          if kPulse == 1 && kCells[kCell] == 1 && kOpen == 1 then
kPitch    table     kCell, giPitch
kKind     table     kCell, giKinds
          if kBand == 0 then
kPitch    +=        .22
          elseif kBand == 1 then
kPitch    +=        .12
          endif
kLen      table     kKind, giTimes
kContour  =         (kAge < 6 ? .62 : (kAge < 16 ? 1 : max(.23, 1-(kAge-16)*.14)))
kForce    =         (.21 + .022*kPopulation + (kStep == 0 ? .18 : 0))*kContour
kPan      =         .14 + .22*kBand + .047*kLocal
          event     "i", 10, 0, kLen, kKind, kForce, kPitch, kPan, .64
          endif
kBeat[kBand] =         (kStep+1)%kSteps
kDue[kBand] =         kDue[kBand] + kTime/max(.25, gkDensity)
          endif
kBand     +=        1
          od
          endin

          instr     30   ; the controls of the whole ensemble
kDensity  init      1    ; Density, 0.35 to 1.6
kHard     init      0.5  ; Hardness, 0 to 1
kTune     init      1    ; Tune, 0.7 to 1.4
kRoom     init      1    ; Room, 0 to 1.5
kLevel    init      0.8  ; Level, 0 to 1.25
gkDensity port      kDensity, .06, 1
gkHard    port      kHard, .03, .5
gkTune    port      kTune, .04, 1
gkRoom    =         kRoom
gkLevel   =         kLevel
          endin
</CsInstruments>
<CsScore>
i 30 0 26
i 1  0 22 1    .74 .62 1
i 99 0 26 1.02 .74 .85 1.5
e
</CsScore>
</CsoundSynthesizer>
