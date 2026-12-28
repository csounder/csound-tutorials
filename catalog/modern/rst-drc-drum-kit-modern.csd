<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// rst-drc-drum-kit-modern.csd: Dr.C: Drum Kit without Samples
// Dr.B & Dr.C (co-designed by Richard Boulanger and Dr.C). From The Csound Catalog: Csoundy Days: Pieces, Effects and Experiments. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

seed 0

// kit controls (a live version drives these)
gTune@global:k init 1     // Kit tune
gDecay@global:k init 1    // Overall decay multiplier
gHard@global:k init 0.5   // stick/mallet hardness
gWires@global:k init 0.6  // snare wire rattle
gKickTune@global:k init 1
gKickDec@global:k init 1
gSnareTune@global:k init 1
gTomTune@global:k init 1
gHatDec@global:k init 1   // Open hat length
gCymDec@global:k init 1   // Crash/ride length
gRoom@global:k init 0.45
gRoomDec@global:k init 0.82
gDrive@global:k init 0.25
gLevel@global:k init 0.5

gDryL@global:a init 0
gDryR@global:a init 0
gRvbL@global:a init 0
gRvbR@global:a init 0

// building blocks
opcode Membrane(Exc:a, kF:k, kT:k):a
  aS:a = a(0)
  aM0:a = mode(Exc, kF * 1, limit(0.4546 * kF * 1 * kT * pow(1, -0.7), 0.6, 30000))
  aS += aM0 * 1
  aM1:a = mode(Exc, kF * 1.593, limit(0.4546 * kF * 1.593 * kT * pow(1.593, -0.7), 0.6, 30000))
  aS += aM1 * 0.62
  aM2:a = mode(Exc, kF * 2.136, limit(0.4546 * kF * 2.136 * kT * pow(2.136, -0.7), 0.6, 30000))
  aS += aM2 * 0.45
  aM3:a = mode(Exc, kF * 2.295, limit(0.4546 * kF * 2.295 * kT * pow(2.295, -0.7), 0.6, 30000))
  aS += aM3 * 0.38
  aM4:a = mode(Exc, kF * 2.653, limit(0.4546 * kF * 2.653 * kT * pow(2.653, -0.7), 0.6, 30000))
  aS += aM4 * 0.28
  aM5:a = mode(Exc, kF * 2.917, limit(0.4546 * kF * 2.917 * kT * pow(2.917, -0.7), 0.6, 30000))
  aS += aM5 * 0.22
  xout aS
endop

opcode Metal8(Exc:a, Base:i, iT:i, iSp:i):a
  aS:a = a(0)
  iD0:i = random:i(1 - iSp, 1 + iSp)
  iW0:i = random:i(0.5, 1)
  aM0:a = mode(Exc, Base * 1 * iD0, limit(0.4546 * Base * 1 * iD0 * iT * pow(1, -0.5), 0.6, 30000))
  aS += aM0 * iW0
  iD1:i = random:i(1 - iSp, 1 + iSp)
  iW1:i = random:i(0.5, 1)
  aM1:a = mode(Exc, Base * 1.278 * iD1, limit(0.4546 * Base * 1.278 * iD1 * iT * pow(1.278, -0.5), 0.6, 30000))
  aS += aM1 * iW1
  iD2:i = random:i(1 - iSp, 1 + iSp)
  iW2:i = random:i(0.5, 1)
  aM2:a = mode(Exc, Base * 1.569 * iD2, limit(0.4546 * Base * 1.569 * iD2 * iT * pow(1.569, -0.5), 0.6, 30000))
  aS += aM2 * iW2
  iD3:i = random:i(1 - iSp, 1 + iSp)
  iW3:i = random:i(0.5, 1)
  aM3:a = mode(Exc, Base * 1.914 * iD3, limit(0.4546 * Base * 1.914 * iD3 * iT * pow(1.914, -0.5), 0.6, 30000))
  aS += aM3 * iW3
  iD4:i = random:i(1 - iSp, 1 + iSp)
  iW4:i = random:i(0.5, 1)
  aM4:a = mode(Exc, Base * 2.245 * iD4, limit(0.4546 * Base * 2.245 * iD4 * iT * pow(2.245, -0.5), 0.6, 30000))
  aS += aM4 * iW4
  iD5:i = random:i(1 - iSp, 1 + iSp)
  iW5:i = random:i(0.5, 1)
  aM5:a = mode(Exc, Base * 2.636 * iD5, limit(0.4546 * Base * 2.636 * iD5 * iT * pow(2.636, -0.5), 0.6, 30000))
  aS += aM5 * iW5
  iD6:i = random:i(1 - iSp, 1 + iSp)
  iW6:i = random:i(0.5, 1)
  aM6:a = mode(Exc, Base * 3.049 * iD6, limit(0.4546 * Base * 3.049 * iD6 * iT * pow(3.049, -0.5), 0.6, 30000))
  aS += aM6 * iW6
  iD7:i = random:i(1 - iSp, 1 + iSp)
  iW7:i = random:i(0.5, 1)
  aM7:a = mode(Exc, Base * 3.578 * iD7, limit(0.4546 * Base * 3.578 * iD7 * iT * pow(3.578, -0.5), 0.6, 30000))
  aS += aM7 * iW7
  xout aS
endop

opcode Metal12C(Exc:a, Base:i, iT:i, iSp:i):a
  aS:a = a(0)
  iD0:i = random:i(1 - iSp, 1 + iSp)
  iW0:i = random:i(0.5, 1)
  aM0:a = mode(Exc, Base * 1 * iD0, limit(0.4546 * Base * 1 * iD0 * iT * pow(1, -0.5), 0.6, 30000))
  aS += aM0 * iW0
  iD1:i = random:i(1 - iSp, 1 + iSp)
  iW1:i = random:i(0.5, 1)
  aM1:a = mode(Exc, Base * 1.47 * iD1, limit(0.4546 * Base * 1.47 * iD1 * iT * pow(1.47, -0.5), 0.6, 30000))
  aS += aM1 * iW1
  iD2:i = random:i(1 - iSp, 1 + iSp)
  iW2:i = random:i(0.5, 1)
  aM2:a = mode(Exc, Base * 1.83 * iD2, limit(0.4546 * Base * 1.83 * iD2 * iT * pow(1.83, -0.5), 0.6, 30000))
  aS += aM2 * iW2
  iD3:i = random:i(1 - iSp, 1 + iSp)
  iW3:i = random:i(0.5, 1)
  aM3:a = mode(Exc, Base * 2.32 * iD3, limit(0.4546 * Base * 2.32 * iD3 * iT * pow(2.32, -0.5), 0.6, 30000))
  aS += aM3 * iW3
  iD4:i = random:i(1 - iSp, 1 + iSp)
  iW4:i = random:i(0.5, 1)
  aM4:a = mode(Exc, Base * 2.97 * iD4, limit(0.4546 * Base * 2.97 * iD4 * iT * pow(2.97, -0.5), 0.6, 30000))
  aS += aM4 * iW4
  iD5:i = random:i(1 - iSp, 1 + iSp)
  iW5:i = random:i(0.5, 1)
  aM5:a = mode(Exc, Base * 3.64 * iD5, limit(0.4546 * Base * 3.64 * iD5 * iT * pow(3.64, -0.5), 0.6, 30000))
  aS += aM5 * iW5
  iD6:i = random:i(1 - iSp, 1 + iSp)
  iW6:i = random:i(0.5, 1)
  aM6:a = mode(Exc, Base * 4.58 * iD6, limit(0.4546 * Base * 4.58 * iD6 * iT * pow(4.58, -0.5), 0.6, 30000))
  aS += aM6 * iW6
  iD7:i = random:i(1 - iSp, 1 + iSp)
  iW7:i = random:i(0.5, 1)
  aM7:a = mode(Exc, Base * 5.43 * iD7, limit(0.4546 * Base * 5.43 * iD7 * iT * pow(5.43, -0.5), 0.6, 30000))
  aS += aM7 * iW7
  iD8:i = random:i(1 - iSp, 1 + iSp)
  iW8:i = random:i(0.5, 1)
  aM8:a = mode(Exc, Base * 6.71 * iD8, limit(0.4546 * Base * 6.71 * iD8 * iT * pow(6.71, -0.5), 0.6, 30000))
  aS += aM8 * iW8
  iD9:i = random:i(1 - iSp, 1 + iSp)
  iW9:i = random:i(0.5, 1)
  aM9:a = mode(Exc, Base * 8.2 * iD9, limit(0.4546 * Base * 8.2 * iD9 * iT * pow(8.2, -0.5), 0.6, 30000))
  aS += aM9 * iW9
  D10:i = random:i(1 - iSp, 1 + iSp)
  W10:i = random:i(0.5, 1)
  M10:a = mode(Exc, Base * 10.1 * D10, limit(0.4546 * Base * 10.1 * D10 * iT * pow(10.1, -0.5), 0.6, 30000))
  aS += M10 * W10
  D11:i = random:i(1 - iSp, 1 + iSp)
  W11:i = random:i(0.5, 1)
  M11:a = mode(Exc, Base * 12.4 * D11, limit(0.4546 * Base * 12.4 * D11 * iT * pow(12.4, -0.5), 0.6, 30000))
  aS += M11 * W11
  xout aS
endop

opcode Metal12R(Exc:a, Base:i, iT:i, iSp:i):a
  aS:a = a(0)
  iD0:i = random:i(1 - iSp, 1 + iSp)
  iW0:i = random:i(0.5, 1)
  aM0:a = mode(Exc, Base * 1 * iD0, limit(0.4546 * Base * 1 * iD0 * iT * pow(1, -0.5), 0.6, 30000))
  aS += aM0 * iW0
  iD1:i = random:i(1 - iSp, 1 + iSp)
  iW1:i = random:i(0.5, 1)
  aM1:a = mode(Exc, Base * 1.31 * iD1, limit(0.4546 * Base * 1.31 * iD1 * iT * pow(1.31, -0.5), 0.6, 30000))
  aS += aM1 * iW1
  iD2:i = random:i(1 - iSp, 1 + iSp)
  iW2:i = random:i(0.5, 1)
  aM2:a = mode(Exc, Base * 1.62 * iD2, limit(0.4546 * Base * 1.62 * iD2 * iT * pow(1.62, -0.5), 0.6, 30000))
  aS += aM2 * iW2 * 1.8
  iD3:i = random:i(1 - iSp, 1 + iSp)
  iW3:i = random:i(0.5, 1)
  aM3:a = mode(Exc, Base * 2.05 * iD3, limit(0.4546 * Base * 2.05 * iD3 * iT * pow(2.05, -0.5), 0.6, 30000))
  aS += aM3 * iW3
  iD4:i = random:i(1 - iSp, 1 + iSp)
  iW4:i = random:i(0.5, 1)
  aM4:a = mode(Exc, Base * 2.51 * iD4, limit(0.4546 * Base * 2.51 * iD4 * iT * pow(2.51, -0.5), 0.6, 30000))
  aS += aM4 * iW4
  iD5:i = random:i(1 - iSp, 1 + iSp)
  iW5:i = random:i(0.5, 1)
  aM5:a = mode(Exc, Base * 3.07 * iD5, limit(0.4546 * Base * 3.07 * iD5 * iT * pow(3.07, -0.5), 0.6, 30000))
  aS += aM5 * iW5
  iD6:i = random:i(1 - iSp, 1 + iSp)
  iW6:i = random:i(0.5, 1)
  aM6:a = mode(Exc, Base * 3.78 * iD6, limit(0.4546 * Base * 3.78 * iD6 * iT * pow(3.78, -0.5), 0.6, 30000))
  aS += aM6 * iW6
  iD7:i = random:i(1 - iSp, 1 + iSp)
  iW7:i = random:i(0.5, 1)
  aM7:a = mode(Exc, Base * 4.64 * iD7, limit(0.4546 * Base * 4.64 * iD7 * iT * pow(4.64, -0.5), 0.6, 30000))
  aS += aM7 * iW7
  iD8:i = random:i(1 - iSp, 1 + iSp)
  iW8:i = random:i(0.5, 1)
  aM8:a = mode(Exc, Base * 5.62 * iD8, limit(0.4546 * Base * 5.62 * iD8 * iT * pow(5.62, -0.5), 0.6, 30000))
  aS += aM8 * iW8
  iD9:i = random:i(1 - iSp, 1 + iSp)
  iW9:i = random:i(0.5, 1)
  aM9:a = mode(Exc, Base * 6.9 * iD9, limit(0.4546 * Base * 6.9 * iD9 * iT * pow(6.9, -0.5), 0.6, 30000))
  aS += aM9 * iW9
  D10:i = random:i(1 - iSp, 1 + iSp)
  W10:i = random:i(0.5, 1)
  M10:a = mode(Exc, Base * 8.4 * D10, limit(0.4546 * Base * 8.4 * D10 * iT * pow(8.4, -0.5), 0.6, 30000))
  aS += M10 * W10
  D11:i = random:i(1 - iSp, 1 + iSp)
  W11:i = random:i(0.5, 1)
  M11:a = mode(Exc, Base * 10.2 * D11, limit(0.4546 * Base * 10.2 * D11 * iT * pow(10.2, -0.5), 0.6, 30000))
  aS += M11 * W11
  xout aS
endop

// stick / mallet: a short, band-limited noise burst
opcode Strike(Len:i, Cut:i, Amp:i):a
  iSd:i = random:i(0.05, 0.95)
  aN:a = rand:a(1, iSd)
  Env:a = linseg:a(1, Len, 0, 1, 0)
  aB:a = butterlp(aN * Env * Amp, limit(Cut, 100, 18000))
  xout aB
endop

// pan, trim and send a drum into the mix and the room
opcode DrumOut(Sig:a, iPan:i, Send:i, iTrim:i):void
  Sig = Sig * iTrim
  aL:a, aR:a pan2 Sig, iPan
  gDryL += aL
  gDryR += aR
  gRvbL += aL * Send
  gRvbR += aR * Send
endop

// 1 kick: felt beater on a big membrane, pitch drops as the head relaxes
instr 1
  iV:i = p4
  Amp:i = pow(iV, 1.3)
  Hard:i = i(gHard)
  iF0:i = 52 * i(gTune) * i(gKickTune)
  iT:i = 0.5 * i(gDecay) * i(gKickDec)
  iJ:i = random:i(0.985, 1.015)
  kGl:k = expseg:k(2.1, 0.05, 1, 1, 1)
  Exc:a = Strike(0.0035, 500 + 5500 * iV * (0.25 + 0.75 * Hard), Amp)
  Body:a = Membrane(Exc, iF0 * iJ * kGl, iT)
  Clk:a = Strike(0.0012, 9000, Amp * (0.15 + 0.85 * Hard))
  Clk = butterbp(Clk, 3400, 2500)
  DrumOut Body + Clk * 0.60000, 0.5, 0.05, 0.39362
endin

// 2 snare: batter + resonant head, wires driven by the head's motion
instr 2
  iV:i = p4
  Amp:i = pow(iV, 1.3)
  Hard:i = i(gHard)
  iF0:i = 188 * i(gTune) * i(gSnareTune)
  iT:i = i(gDecay)
  iJ:i = random:i(0.99, 1.01)
  Exc:a = Strike(0.0018, 2500 + 9500 * iV * (0.3 + 0.7 * Hard), Amp)
  Head:a = Membrane(Exc, iF0 * iJ, 0.17 * iT)
  Res:a = Membrane(Exc * 0.55, iF0 * iJ * 1.09, 0.12 * iT)
  Drum:a = Head + Res * 0.5
  iSd:i = random:i(0.05, 0.95)
  aN:a = rand:a(1, iSd)
  aW:a = butterhp(aN, 2400)
  aW = butterlp(aW, 11000)
  EnvW:a = follow2(Drum, 0.002, 0.09 * iT)
  Wires:a = aW * EnvW * gWires * 1.8
  DrumOut Drum + Wires, 0.46, 0.25, 0.25833
endin

// 3 tom: p5 = pitch Hz, p6 = pan
instr 3
  iV:i = p4
  Amp:i = pow(iV, 1.3)
  Hard:i = i(gHard)
  iF0:i = p5 * i(gTune) * i(gTomTune)
  iT:i = 0.5 * i(gDecay) * pow(120 / iF0, 0.35)
  kGl:k = expseg:k(1.12, 0.06, 1, 1, 1)
  Exc:a = Strike(0.0022, 1500 + 7500 * iV * (0.3 + 0.7 * Hard), Amp)
  Body:a = Membrane(Exc, iF0 * kGl, iT)
  Clk:a = Strike(0.001, 9000, Amp * (0.2 + 0.8 * Hard))
  Clk = butterbp(Clk, 4500, 3000)
  DrumOut Body + Clk * 0.3, p6, 0.25, 0.42280
endin

// 4 closed hat (chokes any open hat)
instr 4
  iV:i = p4
  Amp:i = pow(iV, 1.2)
  if timeinstk() == 1 then
  turnoff2 5, 0, 1
  endif
  Exc:a = Strike(0.0005, 6000 + 8000 * iV, Amp)
  aM:a = Metal8(Exc, 3200 * pow(i(gTune), 0.5), 0.08 * i(gDecay), 0.012)
  aM = butterhp(aM, 3000)
  DrumOut aM, 0.34, 0.15, 0.12687
endin

// 5 open hat (ring, choked by 4 and 6)
instr 5
  iV:i = p4
  Amp:i = pow(iV, 1.2)
  Rel:k = linsegr:k(1, p3, 1, 0.04, 0)
  Exc:a = Strike(0.0006, 6000 + 8000 * iV, Amp)
  aM:a = Metal8(Exc, 3200 * pow(i(gTune), 0.5), 0.6 * i(gDecay) * i(gHatDec), 0.012)
  aM = butterhp(aM, 3000)
  DrumOut aM * Rel, 0.34, 0.2, 0.09465
endin

// 6 pedal hat (foot chick)
instr 6
  iV:i = p4
  Amp:i = pow(iV, 1.2)
  if timeinstk() == 1 then
  turnoff2 5, 0, 1
  endif
  Exc:a = Strike(0.0008, 4000 + 5000 * iV, Amp)
  aM:a = Metal8(Exc, 3000 * pow(i(gTune), 0.5), 0.045 * i(gDecay), 0.012)
  aM = butterhp(aM, 2200)
  DrumOut aM, 0.34, 0.12, 0.10937
endin

// 7 crash
instr 7
  iV:i = p4
  Amp:i = pow(iV, 1.1)
  iDc:i = i(gCymDec) * i(gDecay)
  Exc:a = Strike(0.0010, 5000 + 7000 * iV, Amp)
  aM:a = Metal12C(Exc, 380 * pow(i(gTune), 0.5), 2.4 * iDc, 0.015)
  iSd:i = random:i(0.05, 0.95)
  aWn:a = rand:a(1, iSd)
  aWn = butterhp(aWn, 3500)
  Wenv:a = expseg:a(0.001, 0.02, 1, 3.0 * iDc, 0.001)
  aOut:a = aM + aWn * Wenv * Amp * 0.25000
  aOut = butterhp(aOut, 700)
  DrumOut aOut, 0.28, 0.2, 0.16992
endin

// 8 ride (with a clear bell partial)
instr 8
  iV:i = p4
  Amp:i = pow(iV, 1.1)
  iDc:i = i(gCymDec) * i(gDecay)
  Exc:a = Strike(0.0008, 6000 + 6000 * iV, Amp)
  aM:a = Metal12R(Exc, 560 * pow(i(gTune), 0.5), 1.8 * iDc, 0.01)
  iSd:i = random:i(0.05, 0.95)
  aWn:a = rand:a(1, iSd)
  aWn = butterbp(aWn, 8000, 5000)
  Wenv:a = expseg:a(0.001, 0.01, 1, 1.4 * iDc, 0.001)
  aOut:a = aM + aWn * Wenv * Amp * 0.12000
  aOut = butterhp(aOut, 900)
  DrumOut aOut, 0.68, 0.18, 0.04705
endin

// 9 rimshot / side stick
instr 9
  iV:i = p4
  Amp:i = pow(iV, 1.2)
  iTn:i = i(gTune)
  Exc:a = Strike(0.0007, 6000 + 6000 * iV, Amp)
  a1:a = mode(Exc, 455 * iTn, 0.4546 * 455 * iTn * 0.07)
  a2:a = mode(Exc, 1180 * iTn, 0.4546 * 1180 * iTn * 0.05)
  a3:a = mode(Exc, 2050 * iTn, 0.4546 * 2050 * iTn * 0.04)
  a4:a = mode(Exc, 3350 * iTn, 0.4546 * 3350 * iTn * 0.03)
  DrumOut a1 + a2 * 0.8 + a3 * 0.6 + a4 * 0.5, 0.46, 0.15, 0.77045
endin

// master: room reverb + soft saturation
instr 99
  RvL:a, RvR:a reverbsc gRvbL, gRvbR, gRoomDec, 9000
  kDr:k = 1.2 + 3 * gDrive
  OutL:a = tanh((gDryL + RvL * gRoom * 1.2) * kDr) * gLevel * 1.8
  OutR:a = tanh((gDryR + RvR * gRoom * 1.2) * kDr) * gLevel * 1.8
  outs OutL, OutR
  clear gDryL, gDryR, gRvbL, gRvbR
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
