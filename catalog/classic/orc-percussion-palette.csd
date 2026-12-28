<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; orc-percussion-palette.csd: Percussion Palette
; Dr.B & Dr.C (co-designed by Richard Boulanger and Dr.C). From The Csound Catalog: Orchestras That Waited for a Score. Classic style.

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
gkExpert  init      0
gkWidth   init      1
gkEnsemble init      1
gkKeyboard init      1
gkMotion  init      1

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
iGain     =         1
iPitch    =         0
iDamp     =         1
          if i(gkExpert) > .5 then
SGain     sprintf   "voiceGain%d", iKind
SPitch    sprintf   "voicePitch%d", iKind
SDamp     sprintf   "voiceDamp%d", iKind
iGain     chnget    SGain
iPitch    chnget    SPitch
iDamp     chnget    SDamp
          endif
iForce    =         limit(p5, 0, 1) * iGain * (p9 > 0 ? i(gkKeyboard) : i(gkEnsemble))
iTune     =         limit(p6*i(gkTune)*2^(iPitch/12), .27, 3.2)
iPan      =         limit(.5 + (p7-.5)*i(gkWidth), 0, 1)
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
aAge      line      0, p3, p3
aSig      =         tanh(aSig) * iForce * aEdge * exp(-14*(1-iDamp)*aAge)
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
</CsInstruments>
<CsScore>
; score written for this library
; kind, force, pitch, pan, hardness, 1 = keyboard
; first every instrument once, then a     groove for all
i 10    0     1.2        0     .8   1     0.2    .5  0
i 10    1     0.8        1     .8   1     0.25   .5  0
i 10    1.74  2.9        2     .8   1     0.3    .5  0
i 10    2.74  0.43       3     .8   1     0.35   .5  0
i 10    3.184 0.27       4     .8   1     0.4    .5  0
i 10    3.5   3.65       5     .8   1     0.45   .5  0
i 10    4.5   1.8        6     .8   1     0.5    .5  0
i 10    5.5   2.65       7     .8   1     0.55   .5  0
i 10    6.5   0.85       8     .8   1     0.6    .5  0
i 10    7.28  1.48       9     .8   1     0.65   .5  0
i 10    8.28  0.25       10    .8   1     0.7    .5  0
i 10    8.58  1.19       11    .8   1     0.75   .5  0
i 10    9.58  3.65       12    .8   1     0.8    .5  0
i 10    11.58 1.2        0     0.75 1     0.15   .4  0
i 10    11.58 0.27       4     0.75 1     0.43   .4  0
i 10    11.79 0.27       4     0.45 1     0.43   .5  0
i 10    12.00 0.25       10    0.45 1     0.85   .6  0
i 10    12.00 0.27       4     0.45 1     0.43   .6  0
i 10    12.21 1.2        0     0.45 1     0.15   .7  0
i 10    12.21 0.27       4     0.45 1     0.43   .7  0
i 10    12.42 0.25       10    0.75 1     0.85   .4  0
i 10    12.42 0.27       4     0.75 1     0.43   .4  0
i 10    12.42 0.85       8     0.75 1     0.71   .4  0
i 10    12.63 0.25       10    0.45 1     0.85   .5  0
i 10    12.63 0.27       4     0.45 1     0.43   .5  0
i 10    12.84 1.2        0     0.45 1     0.15   .6  0
i 10    12.84 0.27       4     0.45 1     0.43   .6  0
i 10    13.05 0.25       10    0.45 1     0.85   .7  0
i 10    13.05 0.27       4     0.45 1     0.43   .7  0
i 10    13.05 0.85       8     0.45 1     0.71   .7  0
i 10    13.26 1.2        0     0.75 1     0.15   .4  0
i 10    13.26 0.27       4     0.75 1     0.43   .4  0
i 10    13.26 1.48       9     0.75 1     0.78   .4  0
i 10    13.47 0.27       4     0.45 1     0.43   .5  0
i 10    13.68 0.25       10    0.45 1     0.85   .6  0
i 10    13.68 0.27       4     0.45 1     0.43   .6  0
i 10    13.89 1.2        0     0.45 1     0.15   .7  0
i 10    13.89 0.27       4     0.45 1     0.43   .7  0
i 10    14.10 0.25       10    0.75 1     0.85   .4  0
i 10    14.10 0.27       4     0.75 1     0.43   .4  0
i 10    14.10 0.85       8     0.75 1     0.71   .4  0
i 10    14.31 0.25       10    0.45 1     0.85   .5  0
i 10    14.31 0.27       4     0.45 1     0.43   .5  0
i 10    14.52 1.2        0     0.45 1     0.15   .6  0
i 10    14.52 0.27       4     0.45 1     0.43   .6  0
i 10    14.52 1.48       9     0.45 1     0.78   .6  0
i 10    14.73 0.25       10    0.45 1     0.85   .7  0
i 10    14.73 0.27       4     0.45 1     0.43   .7  0
i 10    14.73 0.85       8     0.45 1     0.71   .7  0
i 10    14.94 1.2        0     0.75 1     0.15   .4  0
i 10    14.94 0.27       4     0.75 1     0.43   .4  0
i 10    14.94 1.19       11    0.75 1.333 0.92   .4  0
i 10    15.15 0.27       4     0.45 1     0.43   .5  0
i 10    15.36 0.25       10    0.45 1     0.85   .6  0
i 10    15.36 0.27       4     0.45 1     0.43   .6  0
i 10    15.36 1.19       11    0.45 1.125 0.92   .6  0
i 10    15.57 1.2        0     0.45 1     0.15   .7  0
i 10    15.57 0.27       4     0.45 1     0.43   .7  0
i 10    15.57 1.19       11    0.45 1.75  0.92   .7  0
i 10    15.78 0.25       10    0.75 1     0.85   .4  0
i 10    15.78 0.27       4     0.75 1     0.43   .4  0
i 10    15.78 0.85       8     0.75 1     0.71   .4  0
i 10    15.99 0.25       10    0.45 1     0.85   .5  0
i 10    15.99 0.27       4     0.45 1     0.43   .5  0
i 10    15.99 1.19       11    0.45 1.125 0.92   .5  0
i 10    16.20 1.2        0     0.45 1     0.15   .6  0
i 10    16.20 0.27       4     0.45 1     0.43   .6  0
i 10    16.41 0.25       10    0.45 1     0.85   .7  0
i 10    16.41 0.27       4     0.45 1     0.43   .7  0
i 10    16.41 0.85       8     0.45 1     0.71   .7  0
i 10    16.41 1.19       11    0.45 1.5   0.92   .7  0
i 10    16.62 1.2        0     0.75 1     0.15   .4  0
i 10    16.62 0.27       4     0.75 1     0.43   .4  0
i 10    16.62 1.48       9     0.75 1     0.78   .4  0
i 10    16.62 1.19       11    0.75 1.5   0.92   .4  0
i 10    16.83 0.27       4     0.45 1     0.43   .5  0
i 10    17.04 0.25       10    0.45 1     0.85   .6  0
i 10    17.04 0.27       4     0.45 1     0.43   .6  0
i 10    17.04 1.19       11    0.45 1.75  0.92   .6  0
i 10    17.25 1.2        0     0.45 1     0.15   .7  0
i 10    17.25 0.27       4     0.45 1     0.43   .7  0
i 10    17.25 1.19       11    0.45 1     0.92   .7  0
i 10    17.46 0.25       10    0.75 1     0.85   .4  0
i 10    17.46 0.27       4     0.75 1     0.43   .4  0
i 10    17.46 0.85       8     0.75 1     0.71   .4  0
i 10    17.67 0.25       10    0.45 1     0.85   .5  0
i 10    17.67 0.27       4     0.45 1     0.43   .5  0
i 10    17.67 1.19       11    0.45 1.333 0.92   .5  0
i 10    17.88 1.2        0     0.45 1     0.15   .6  0
i 10    17.88 0.27       4     0.45 1     0.43   .6  0
i 10    17.88 1.48       9     0.45 1     0.78   .6  0
i 10    18.09 0.25       10    0.45 1     0.85   .7  0
i 10    18.09 0.27       4     0.45 1     0.43   .7  0
i 10    18.09 0.85       8     0.45 1     0.71   .7  0
i 10    18.09 1.19       11    0.45 1.125 0.92   .7  0
i 10    18.30 1.2        0     0.75 1     0.15   .4  0
i 10    18.30 0.27       4     0.75 1     0.43   .4  0
i 10    18.30 1.19       11    0.75 1.125 0.92   .4  0
i 10    18.30 1.8        6     0.75 1     0.57   .4  0
i 10    18.51 0.27       4     0.45 1     0.43   .5  0
i 10    18.72 0.25       10    0.45 1     0.85   .6  0
i 10    18.72 0.27       4     0.45 1     0.43   .6  0
i 10    18.72 1.19       11    0.45 1     0.92   .6  0
i 10    18.93 1.2        0     0.45 1     0.15   .7  0
i 10    18.93 0.27       4     0.45 1     0.43   .7  0
i 10    18.93 1.19       11    0.45 1.125 0.92   .7  0
i 10    18.93 0.8        1     0.45 1     0.22   .7  0
i 10    19.14 0.25       10    0.75 1     0.85   .4  0
i 10    19.14 0.27       4     0.75 1     0.43   .4  0
i 10    19.14 0.85       8     0.75 1     0.71   .4  0
i 10    19.35 0.25       10    0.45 1     0.85   .5  0
i 10    19.35 0.27       4     0.45 1     0.43   .5  0
i 10    19.35 1.19       11    0.45 1.5   0.92   .5  0
i 10    19.56 1.2        0     0.45 1     0.15   .6  0
i 10    19.56 0.27       4     0.45 1     0.43   .6  0
i 10    19.77 0.25       10    0.45 1     0.85   .7  0
i 10    19.77 0.27       4     0.45 1     0.43   .7  0
i 10    19.77 0.85       8     0.45 1     0.71   .7  0
i 10    19.77 1.19       11    0.45 1.75  0.92   .7  0
i 10    19.98 1.2        0     0.75 1     0.15   .4  0
i 10    19.98 0.27       4     0.75 1     0.43   .4  0
i 10    19.98 1.48       9     0.75 1     0.78   .4  0
i 10    19.98 1.19       11    0.75 1.75  0.92   .4  0
i 10    20.19 0.27       4     0.45 1     0.43   .5  0
i 10    20.40 0.25       10    0.45 1     0.85   .6  0
i 10    20.40 0.27       4     0.45 1     0.43   .6  0
i 10    20.40 1.19       11    0.45 1.125 0.92   .6  0
i 10    20.61 1.2        0     0.45 1     0.15   .7  0
i 10    20.61 0.27       4     0.45 1     0.43   .7  0
i 10    20.61 1.19       11    0.45 1.333 0.92   .7  0
i 10    20.61 0.8        1     0.45 1     0.22   .7  0
i 10    20.82 0.25       10    0.75 1     0.85   .4  0
i 10    20.82 0.27       4     0.75 1     0.43   .4  0
i 10    20.82 0.85       8     0.75 1     0.71   .4  0
i 10    21.03 0.25       10    0.45 1     0.85   .5  0
i 10    21.03 0.27       4     0.45 1     0.43   .5  0
i 10    21.03 1.19       11    0.45 1.125 0.92   .5  0
i 10    21.24 1.2        0     0.45 1     0.15   .6  0
i 10    21.24 0.27       4     0.45 1     0.43   .6  0
i 10    21.24 1.48       9     0.45 1     0.78   .6  0
i 10    21.45 0.25       10    0.45 1     0.85   .7  0
i 10    21.45 0.27       4     0.45 1     0.43   .7  0
i 10    21.45 0.85       8     0.45 1     0.71   .7  0
i 10    21.45 1.19       11    0.45 1     0.92   .7  0
i 10    21.66 1.2        0     0.75 1     0.15   .4  0
i 10    21.66 0.27       4     0.75 1     0.43   .4  0
i 10    21.66 1.19       11    0.75 1     0.92   .4  0
i 10    21.66 1.8        6     0.75 1     0.57   .4  0
i 10    21.87 0.27       4     0.45 1     0.43   .5  0
i 10    22.08 0.25       10    0.45 1     0.85   .6  0
i 10    22.08 0.27       4     0.45 1     0.43   .6  0
i 10    22.08 1.19       11    0.45 1.333 0.92   .6  0
i 10    22.29 1.2        0     0.45 1     0.15   .7  0
i 10    22.29 0.27       4     0.45 1     0.43   .7  0
i 10    22.29 1.19       11    0.45 1.5   0.92   .7  0
i 10    22.29 0.8        1     0.45 1     0.22   .7  0
i 10    22.50 0.25       10    0.75 1     0.85   .4  0
i 10    22.50 0.27       4     0.75 1     0.43   .4  0
i 10    22.50 0.85       8     0.75 1     0.71   .4  0
i 10    22.71 0.25       10    0.45 1     0.85   .5  0
i 10    22.71 0.27       4     0.45 1     0.43   .5  0
i 10    22.71 1.19       11    0.45 1.75  0.92   .5  0
i 10    22.92 1.2        0     0.45 1     0.15   .6  0
i 10    22.92 0.27       4     0.45 1     0.43   .6  0
i 10    23.13 0.25       10    0.45 1     0.85   .7  0
i 10    23.13 0.27       4     0.45 1     0.43   .7  0
i 10    23.13 0.85       8     0.45 1     0.71   .7  0
i 10    23.13 1.19       11    0.45 1.125 0.92   .7  0
i 10    23.34 1.2        0     0.75 1     0.15   .4  0
i 10    23.34 0.27       4     0.75 1     0.43   .4  0
i 10    23.34 1.48       9     0.75 1     0.78   .4  0
i 10    23.34 1.19       11    0.75 1.125 0.92   .4  0
i 10    23.55 0.27       4     0.45 1     0.43   .5  0
i 10    23.76 0.25       10    0.45 1     0.85   .6  0
i 10    23.76 0.27       4     0.45 1     0.43   .6  0
i 10    23.76 1.19       11    0.45 1.5   0.92   .6  0
i 10    23.97 1.2        0     0.45 1     0.15   .7  0
i 10    23.97 0.27       4     0.45 1     0.43   .7  0
i 10    23.97 1.19       11    0.45 1.125 0.92   .7  0
i 10    23.97 0.8        1     0.45 1     0.22   .7  0
i 10    24.18 0.25       10    0.75 1     0.85   .4  0
i 10    24.18 0.27       4     0.75 1     0.43   .4  0
i 10    24.18 0.85       8     0.75 1     0.71   .4  0
i 10    24.39 0.25       10    0.45 1     0.85   .5  0
i 10    24.39 0.27       4     0.45 1     0.43   .5  0
i 10    24.39 1.19       11    0.45 1     0.92   .5  0
i 10    24.60 1.2        0     0.45 1     0.15   .6  0
i 10    24.60 0.27       4     0.45 1     0.43   .6  0
i 10    24.60 1.48       9     0.45 1     0.78   .6  0
i 10    24.81 0.25       10    0.45 1     0.85   .7  0
i 10    24.81 0.27       4     0.45 1     0.43   .7  0
i 10    24.81 0.85       8     0.45 1     0.71   .7  0
i 10    24.81 1.19       11    0.45 1.333 0.92   .7  0
i 10    25.08 3.65       5     .9   1     .5     .6  0
i 10    25.08 2.9        2     .6   1     .4     .7  0
i 99    0     29.6       .9    .5   .82   2
e
</CsScore>
</CsoundSynthesizer>
