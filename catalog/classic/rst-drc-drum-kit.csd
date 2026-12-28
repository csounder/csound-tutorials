<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; rst-drc-drum-kit.csd: Dr.C: Drum Kit without Samples
; Dr.B & Dr.C (co-designed by Richard Boulanger and Dr.C). From The Csound Catalog: Csoundy Days: Pieces, Effects and Experiments. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          seed      0

; kit controls (a live version drives these)
gkTune    init      1    ; Kit tune
gkDecay   init      1    ; Overall decay multiplier
gkHard    init      0.5  ; stick/mallet hardness
gkWires   init      0.6  ; snare wire rattle
gkKickTune init      1
gkKickDec init      1
gkSnareTune init      1
gkTomTune init      1
gkHatDec  init      1    ; Open hat length
gkCymDec  init      1    ; Crash/ride length
gkRoom    init      0.45
gkRoomDec init      0.82
gkDrive   init      0.25
gkLevel   init      0.5

gaDryL    init      0
gaDryR    init      0
gaRvbL    init      0
gaRvbR    init      0

; building blocks
          opcode    Membrane, a, akk
aExc, kF, kT xin
aS        =         0
aM0       mode      aExc, kF * 1, limit(0.4546 * kF * 1 * kT * pow(1, -0.7), 0.6, 30000)
aS        +=        aM0 * 1
aM1       mode      aExc, kF * 1.593, limit(0.4546 * kF * 1.593 * kT * pow(1.593, -0.7), 0.6, 30000)
aS        +=        aM1 * 0.62
aM2       mode      aExc, kF * 2.136, limit(0.4546 * kF * 2.136 * kT * pow(2.136, -0.7), 0.6, 30000)
aS        +=        aM2 * 0.45
aM3       mode      aExc, kF * 2.295, limit(0.4546 * kF * 2.295 * kT * pow(2.295, -0.7), 0.6, 30000)
aS        +=        aM3 * 0.38
aM4       mode      aExc, kF * 2.653, limit(0.4546 * kF * 2.653 * kT * pow(2.653, -0.7), 0.6, 30000)
aS        +=        aM4 * 0.28
aM5       mode      aExc, kF * 2.917, limit(0.4546 * kF * 2.917 * kT * pow(2.917, -0.7), 0.6, 30000)
aS        +=        aM5 * 0.22
          xout      aS
          endop

          opcode    Metal8, a, aiii
aExc, iBase, iT, iSp xin
aS        =         0
iD0       random    1 - iSp, 1 + iSp
iW0       random    0.5, 1
aM0       mode      aExc, iBase * 1 * iD0, limit(0.4546 * iBase * 1 * iD0 * iT * pow(1, -0.5), 0.6, 30000)
aS        +=        aM0 * iW0
iD1       random    1 - iSp, 1 + iSp
iW1       random    0.5, 1
aM1       mode      aExc, iBase * 1.278 * iD1, limit(0.4546 * iBase * 1.278 * iD1 * iT * pow(1.278, -0.5), 0.6, 30000)
aS        +=        aM1 * iW1
iD2       random    1 - iSp, 1 + iSp
iW2       random    0.5, 1
aM2       mode      aExc, iBase * 1.569 * iD2, limit(0.4546 * iBase * 1.569 * iD2 * iT * pow(1.569, -0.5), 0.6, 30000)
aS        +=        aM2 * iW2
iD3       random    1 - iSp, 1 + iSp
iW3       random    0.5, 1
aM3       mode      aExc, iBase * 1.914 * iD3, limit(0.4546 * iBase * 1.914 * iD3 * iT * pow(1.914, -0.5), 0.6, 30000)
aS        +=        aM3 * iW3
iD4       random    1 - iSp, 1 + iSp
iW4       random    0.5, 1
aM4       mode      aExc, iBase * 2.245 * iD4, limit(0.4546 * iBase * 2.245 * iD4 * iT * pow(2.245, -0.5), 0.6, 30000)
aS        +=        aM4 * iW4
iD5       random    1 - iSp, 1 + iSp
iW5       random    0.5, 1
aM5       mode      aExc, iBase * 2.636 * iD5, limit(0.4546 * iBase * 2.636 * iD5 * iT * pow(2.636, -0.5), 0.6, 30000)
aS        +=        aM5 * iW5
iD6       random    1 - iSp, 1 + iSp
iW6       random    0.5, 1
aM6       mode      aExc, iBase * 3.049 * iD6, limit(0.4546 * iBase * 3.049 * iD6 * iT * pow(3.049, -0.5), 0.6, 30000)
aS        +=        aM6 * iW6
iD7       random    1 - iSp, 1 + iSp
iW7       random    0.5, 1
aM7       mode      aExc, iBase * 3.578 * iD7, limit(0.4546 * iBase * 3.578 * iD7 * iT * pow(3.578, -0.5), 0.6, 30000)
aS        +=        aM7 * iW7
          xout      aS
          endop

          opcode    Metal12C, a, aiii
aExc, iBase, iT, iSp xin
aS        =         0
iD0       random    1 - iSp, 1 + iSp
iW0       random    0.5, 1
aM0       mode      aExc, iBase * 1 * iD0, limit(0.4546 * iBase * 1 * iD0 * iT * pow(1, -0.5), 0.6, 30000)
aS        +=        aM0 * iW0
iD1       random    1 - iSp, 1 + iSp
iW1       random    0.5, 1
aM1       mode      aExc, iBase * 1.47 * iD1, limit(0.4546 * iBase * 1.47 * iD1 * iT * pow(1.47, -0.5), 0.6, 30000)
aS        +=        aM1 * iW1
iD2       random    1 - iSp, 1 + iSp
iW2       random    0.5, 1
aM2       mode      aExc, iBase * 1.83 * iD2, limit(0.4546 * iBase * 1.83 * iD2 * iT * pow(1.83, -0.5), 0.6, 30000)
aS        +=        aM2 * iW2
iD3       random    1 - iSp, 1 + iSp
iW3       random    0.5, 1
aM3       mode      aExc, iBase * 2.32 * iD3, limit(0.4546 * iBase * 2.32 * iD3 * iT * pow(2.32, -0.5), 0.6, 30000)
aS        +=        aM3 * iW3
iD4       random    1 - iSp, 1 + iSp
iW4       random    0.5, 1
aM4       mode      aExc, iBase * 2.97 * iD4, limit(0.4546 * iBase * 2.97 * iD4 * iT * pow(2.97, -0.5), 0.6, 30000)
aS        +=        aM4 * iW4
iD5       random    1 - iSp, 1 + iSp
iW5       random    0.5, 1
aM5       mode      aExc, iBase * 3.64 * iD5, limit(0.4546 * iBase * 3.64 * iD5 * iT * pow(3.64, -0.5), 0.6, 30000)
aS        +=        aM5 * iW5
iD6       random    1 - iSp, 1 + iSp
iW6       random    0.5, 1
aM6       mode      aExc, iBase * 4.58 * iD6, limit(0.4546 * iBase * 4.58 * iD6 * iT * pow(4.58, -0.5), 0.6, 30000)
aS        +=        aM6 * iW6
iD7       random    1 - iSp, 1 + iSp
iW7       random    0.5, 1
aM7       mode      aExc, iBase * 5.43 * iD7, limit(0.4546 * iBase * 5.43 * iD7 * iT * pow(5.43, -0.5), 0.6, 30000)
aS        +=        aM7 * iW7
iD8       random    1 - iSp, 1 + iSp
iW8       random    0.5, 1
aM8       mode      aExc, iBase * 6.71 * iD8, limit(0.4546 * iBase * 6.71 * iD8 * iT * pow(6.71, -0.5), 0.6, 30000)
aS        +=        aM8 * iW8
iD9       random    1 - iSp, 1 + iSp
iW9       random    0.5, 1
aM9       mode      aExc, iBase * 8.2 * iD9, limit(0.4546 * iBase * 8.2 * iD9 * iT * pow(8.2, -0.5), 0.6, 30000)
aS        +=        aM9 * iW9
iD10      random    1 - iSp, 1 + iSp
iW10      random    0.5, 1
aM10      mode      aExc, iBase * 10.1 * iD10, limit(0.4546 * iBase * 10.1 * iD10 * iT * pow(10.1, -0.5), 0.6, 30000)
aS        +=        aM10 * iW10
iD11      random    1 - iSp, 1 + iSp
iW11      random    0.5, 1
aM11      mode      aExc, iBase * 12.4 * iD11, limit(0.4546 * iBase * 12.4 * iD11 * iT * pow(12.4, -0.5), 0.6, 30000)
aS        +=        aM11 * iW11
          xout      aS
          endop

          opcode    Metal12R, a, aiii
aExc, iBase, iT, iSp xin
aS        =         0
iD0       random    1 - iSp, 1 + iSp
iW0       random    0.5, 1
aM0       mode      aExc, iBase * 1 * iD0, limit(0.4546 * iBase * 1 * iD0 * iT * pow(1, -0.5), 0.6, 30000)
aS        +=        aM0 * iW0
iD1       random    1 - iSp, 1 + iSp
iW1       random    0.5, 1
aM1       mode      aExc, iBase * 1.31 * iD1, limit(0.4546 * iBase * 1.31 * iD1 * iT * pow(1.31, -0.5), 0.6, 30000)
aS        +=        aM1 * iW1
iD2       random    1 - iSp, 1 + iSp
iW2       random    0.5, 1
aM2       mode      aExc, iBase * 1.62 * iD2, limit(0.4546 * iBase * 1.62 * iD2 * iT * pow(1.62, -0.5), 0.6, 30000)
aS        +=        aM2 * iW2 * 1.8
iD3       random    1 - iSp, 1 + iSp
iW3       random    0.5, 1
aM3       mode      aExc, iBase * 2.05 * iD3, limit(0.4546 * iBase * 2.05 * iD3 * iT * pow(2.05, -0.5), 0.6, 30000)
aS        +=        aM3 * iW3
iD4       random    1 - iSp, 1 + iSp
iW4       random    0.5, 1
aM4       mode      aExc, iBase * 2.51 * iD4, limit(0.4546 * iBase * 2.51 * iD4 * iT * pow(2.51, -0.5), 0.6, 30000)
aS        +=        aM4 * iW4
iD5       random    1 - iSp, 1 + iSp
iW5       random    0.5, 1
aM5       mode      aExc, iBase * 3.07 * iD5, limit(0.4546 * iBase * 3.07 * iD5 * iT * pow(3.07, -0.5), 0.6, 30000)
aS        +=        aM5 * iW5
iD6       random    1 - iSp, 1 + iSp
iW6       random    0.5, 1
aM6       mode      aExc, iBase * 3.78 * iD6, limit(0.4546 * iBase * 3.78 * iD6 * iT * pow(3.78, -0.5), 0.6, 30000)
aS        +=        aM6 * iW6
iD7       random    1 - iSp, 1 + iSp
iW7       random    0.5, 1
aM7       mode      aExc, iBase * 4.64 * iD7, limit(0.4546 * iBase * 4.64 * iD7 * iT * pow(4.64, -0.5), 0.6, 30000)
aS        +=        aM7 * iW7
iD8       random    1 - iSp, 1 + iSp
iW8       random    0.5, 1
aM8       mode      aExc, iBase * 5.62 * iD8, limit(0.4546 * iBase * 5.62 * iD8 * iT * pow(5.62, -0.5), 0.6, 30000)
aS        +=        aM8 * iW8
iD9       random    1 - iSp, 1 + iSp
iW9       random    0.5, 1
aM9       mode      aExc, iBase * 6.9 * iD9, limit(0.4546 * iBase * 6.9 * iD9 * iT * pow(6.9, -0.5), 0.6, 30000)
aS        +=        aM9 * iW9
iD10      random    1 - iSp, 1 + iSp
iW10      random    0.5, 1
aM10      mode      aExc, iBase * 8.4 * iD10, limit(0.4546 * iBase * 8.4 * iD10 * iT * pow(8.4, -0.5), 0.6, 30000)
aS        +=        aM10 * iW10
iD11      random    1 - iSp, 1 + iSp
iW11      random    0.5, 1
aM11      mode      aExc, iBase * 10.2 * iD11, limit(0.4546 * iBase * 10.2 * iD11 * iT * pow(10.2, -0.5), 0.6, 30000)
aS        +=        aM11 * iW11
          xout      aS
          endop

; stick / mallet: a short, band-limited noise burst
          opcode    Strike, a, iii
iLen, iCut, iAmp xin
iSd       random    0.05, 0.95
aN        rand      1, iSd
aEnv      linseg    1, iLen, 0, 1, 0
aB        butterlp  aN * aEnv * iAmp, limit(iCut, 100, 18000)
          xout      aB
          endop

; pan, trim and send a drum into the mix and the room
          opcode    DrumOut, 0, aiii
aSig, iPan, iSend, iTrim xin
aSig      =         aSig * iTrim
aL, aR    pan2      aSig, iPan
gaDryL    +=        aL
gaDryR    +=        aR
gaRvbL    +=        aL * iSend
gaRvbR    +=        aR * iSend
          endop

; 1 kick: felt beater on a big membrane, pitch drops as the head relaxes
          instr     1
iV        =         p4
iAmp      =         pow(iV, 1.3)
iHard     =         i(gkHard)
iF0       =         52 * i(gkTune) * i(gkKickTune)
iT        =         0.5 * i(gkDecay) * i(gkKickDec)
iJ        random    0.985, 1.015
kGl       expseg    2.1, 0.05, 1, 1, 1
aExc      Strike    0.0035, 500 + 5500 * iV * (0.25 + 0.75 * iHard), iAmp
aBody     Membrane  aExc, iF0 * iJ * kGl, iT
aClk      Strike    0.0012, 9000, iAmp * (0.15 + 0.85 * iHard)
aClk      butterbp  aClk, 3400, 2500
          DrumOut   aBody + aClk * 0.60000, 0.5, 0.05, 0.39362
          endin

; 2 snare: batter + resonant head, wires driven by the head's motion
          instr     2
iV        =         p4
iAmp      =         pow(iV, 1.3)
iHard     =         i(gkHard)
iF0       =         188 * i(gkTune) * i(gkSnareTune)
iT        =         i(gkDecay)
iJ        random    0.99, 1.01
aExc      Strike    0.0018, 2500 + 9500 * iV * (0.3 + 0.7 * iHard), iAmp
aHead     Membrane  aExc, iF0 * iJ, 0.17 * iT
aRes      Membrane  aExc * 0.55, iF0 * iJ * 1.09, 0.12 * iT
aDrum     =         aHead + aRes * 0.5
iSd       random    0.05, 0.95
aN        rand      1, iSd
aW        butterhp  aN, 2400
aW        butterlp  aW, 11000
aEnvW     follow2   aDrum, 0.002, 0.09 * iT
aWires    =         aW * aEnvW * gkWires * 1.8
          DrumOut   aDrum + aWires, 0.46, 0.25, 0.25833
          endin

; 3 tom: p5 = pitch Hz, p6 = pan
          instr     3
iV        =         p4
iAmp      =         pow(iV, 1.3)
iHard     =         i(gkHard)
iF0       =         p5 * i(gkTune) * i(gkTomTune)
iT        =         0.5 * i(gkDecay) * pow(120 / iF0, 0.35)
kGl       expseg    1.12, 0.06, 1, 1, 1
aExc      Strike    0.0022, 1500 + 7500 * iV * (0.3 + 0.7 * iHard), iAmp
aBody     Membrane  aExc, iF0 * kGl, iT
aClk      Strike    0.001, 9000, iAmp * (0.2 + 0.8 * iHard)
aClk      butterbp  aClk, 4500, 3000
          DrumOut   aBody + aClk * 0.3, p6, 0.25, 0.42280
          endin

; 4 closed hat (chokes any open hat)
          instr     4
iV        =         p4
iAmp      =         pow(iV, 1.2)
          if timeinstk() == 1 then
          turnoff2  5, 0, 1
          endif
aExc      Strike    0.0005, 6000 + 8000 * iV, iAmp
aM        Metal8    aExc, 3200 * pow(i(gkTune), 0.5), 0.08 * i(gkDecay), 0.012
aM        butterhp  aM, 3000
          DrumOut   aM, 0.34, 0.15, 0.12687
          endin

; 5 open hat (ring, choked by 4 and 6)
          instr     5
iV        =         p4
iAmp      =         pow(iV, 1.2)
kRel      linsegr   1, p3, 1, 0.04, 0
aExc      Strike    0.0006, 6000 + 8000 * iV, iAmp
aM        Metal8    aExc, 3200 * pow(i(gkTune), 0.5), 0.6 * i(gkDecay) * i(gkHatDec), 0.012
aM        butterhp  aM, 3000
          DrumOut   aM * kRel, 0.34, 0.2, 0.09465
          endin

; 6 pedal hat (foot chick)
          instr     6
iV        =         p4
iAmp      =         pow(iV, 1.2)
          if timeinstk() == 1 then
          turnoff2  5, 0, 1
          endif
aExc      Strike    0.0008, 4000 + 5000 * iV, iAmp
aM        Metal8    aExc, 3000 * pow(i(gkTune), 0.5), 0.045 * i(gkDecay), 0.012
aM        butterhp  aM, 2200
          DrumOut   aM, 0.34, 0.12, 0.10937
          endin

; 7 crash
          instr     7
iV        =         p4
iAmp      =         pow(iV, 1.1)
iDc       =         i(gkCymDec) * i(gkDecay)
aExc      Strike    0.0010, 5000 + 7000 * iV, iAmp
aM        Metal12C  aExc, 380 * pow(i(gkTune), 0.5), 2.4 * iDc, 0.015
iSd       random    0.05, 0.95
aWn       rand      1, iSd
aWn       butterhp  aWn, 3500
aWenv     expseg    0.001, 0.02, 1, 3.0 * iDc, 0.001
aOut      =         aM + aWn * aWenv * iAmp * 0.25000
aOut      butterhp  aOut, 700
          DrumOut   aOut, 0.28, 0.2, 0.16992
          endin

; 8 ride (with a clear bell partial)
          instr     8
iV        =         p4
iAmp      =         pow(iV, 1.1)
iDc       =         i(gkCymDec) * i(gkDecay)
aExc      Strike    0.0008, 6000 + 6000 * iV, iAmp
aM        Metal12R  aExc, 560 * pow(i(gkTune), 0.5), 1.8 * iDc, 0.01
iSd       random    0.05, 0.95
aWn       rand      1, iSd
aWn       butterbp  aWn, 8000, 5000
aWenv     expseg    0.001, 0.01, 1, 1.4 * iDc, 0.001
aOut      =         aM + aWn * aWenv * iAmp * 0.12000
aOut      butterhp  aOut, 900
          DrumOut   aOut, 0.68, 0.18, 0.04705
          endin

; 9 rimshot / side stick
          instr     9
iV        =         p4
iAmp      =         pow(iV, 1.2)
iTn       =         i(gkTune)
aExc      Strike    0.0007, 6000 + 6000 * iV, iAmp
a1        mode      aExc, 455 * iTn, 0.4546 * 455 * iTn * 0.07
a2        mode      aExc, 1180 * iTn, 0.4546 * 1180 * iTn * 0.05
a3        mode      aExc, 2050 * iTn, 0.4546 * 2050 * iTn * 0.04
a4        mode      aExc, 3350 * iTn, 0.4546 * 3350 * iTn * 0.03
          DrumOut   a1 + a2 * 0.8 + a3 * 0.6 + a4 * 0.5, 0.46, 0.15, 0.77045
          endin

; master: room reverb + soft saturation
          instr     99
aRvL, aRvR reverbsc  gaRvbL, gaRvbR, gkRoomDec, 9000
kDr       =         1.2 + 3 * gkDrive
aOutL     =         tanh((gaDryL + aRvL * gkRoom * 1.2) * kDr) * gkLevel * 1.8
aOutR     =         tanh((gaDryR + aRvR * gkRoom * 1.2) * kDr) * gkLevel * 1.8
          outs      aOutL, aOutR
          clear     gaDryL, gaDryR, gaRvbL, gaRvbR
          endin
</CsInstruments>
<CsScore>
i 99 0       16.50
i 1  0.0000  1.6   0.955
i 4  0.0000  0.6   0.836
i 4  0.3073  0.6   0.522
i 4  0.6241  0.6   0.869
i 2  0.6254  1.6   0.928
i 4  0.9330  0.6   0.529
i 4  1.2515  0.6   0.880
i 4  1.5634  0.6   0.539
i 1  1.5643  1.6   0.805
i 2  1.8697  1.6   0.991
i 4  1.8807  0.6   0.803
i 4  2.1918  0.6   0.533
i 1  2.4957  1.6   0.952
i 4  2.4978  0.6   0.849
i 4  2.8119  0.6   0.533
i 2  3.1267  1.6   0.928
i 4  3.1285  0.6   0.858
i 4  3.4344  0.6   0.549
i 1  3.5899  1.6   0.699
i 4  3.7503  0.6   0.873
i 2  3.9084  1.6   0.256
i 1  4.0602  1.6   0.868
i 4  4.0653  0.6   0.533
i 2  4.3756  1.6   0.946
i 4  4.3808  0.6   0.809
i 5  4.6833  2.6   0.791
i 4  4.6865  0.6   0.559
i 2  4.8385  1.6   0.288
i 1  4.9945  1.6   1.000
i 8  4.9997  4.5   0.805
i 8  5.3072  4.5   0.556
i 6  5.6206  0.5   0.482
i 8  5.6268  4.5   0.831
i 2  5.6295  1.6   0.923
i 8  5.9414  4.5   0.533
i 8  6.2486  4.5   0.805
i 2  6.4103  1.6   0.269
i 8  6.5568  4.5   0.542
i 1  6.5657  1.6   0.848
i 8  6.8710  4.5   0.761
i 6  6.8737  0.5   0.514
i 2  6.8773  1.6   0.999
i 8  7.1822  4.5   0.559
i 2  7.3447  1.6   0.296
i 1  7.4950  1.6   0.985
i 4  7.4968  0.6   0.791
i 4  7.8136  0.6   0.483
i 4  8.1190  0.6   0.786
i 2  8.1223  1.6   0.932
i 4  8.4359  0.6   0.498
i 1  8.5976  1.6   0.718
i 4  8.7554  0.6   0.807
i 2  8.9024  1.6   0.250
i 4  9.0627  0.6   0.501
i 1  9.0631  1.6   0.874
i 2  9.3733  1.6   1.000
i 3  9.3798  2.2   0.916 170 0.3
i 9  9.5334  0.6   0.662
i 3  9.5357  2.2   0.867 140 0.42
i 3  9.6862  2.2   0.931 110 0.58
i 3  9.8390  2.2   1.000 85  0.72
i 2  9.8492  1.6   0.287
i 7  9.9947  7.0   0.947
i 1  9.9965  1.6   0.956
i 2  9.9981  1.6   0.851
i 8  10.3065 4.5   0.669
e
</CsScore>
</CsoundSynthesizer>
