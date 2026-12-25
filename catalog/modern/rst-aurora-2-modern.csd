<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// rst-aurora-2-modern.csd: Aurora A-tude 2: Echo Bells and a Pedal
// Joy Lee and Richard Boulanger. From The Csound Catalog: Csoundy Days: Pieces, Effects and Experiments. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 1024, 10, 1)
Tab2@global:i = ftgen(2, 0, 1024, 10, 1, 0.5, 0.3, 0.25, 0.2, 0.167, 0.14, 0.125, .111)
Tab8@global:i = ftgen(8, 0, 128, 10, 1)
Tab9@global:i = ftgen(9, 0, 512, 20, 2)  // grain window function

gsine1@global:i = ftgen(11, 0, 2068, 10, 1)
gsaw@global:i = ftgen(10, 0, 4096, 7, -1, 4096, 1)

grvbL@global:a init 0
grvbR@global:a init 0
gcombL@global:a init 0
gcombR@global:a init 0

turnon 99
turnon 100
instr 1999  // the end
  event_i "e", 0, 43
endin

instr 2     // melody - data controls pitch
  Data:k = readk("kp.txt", 7, 0.2)
  pitchclass:k = 8 + ((Data % 12) / 100)
  cps:k = cpspch(pitchclass)

  env:k = xadsr:k(0.001, 0.01, 0.45, 0.41)

  a0:a = oscil:a(0.7, cps + 1.01, 1)
  a1:a = oscil:a(0.7, cps + 3.03, 1)
  a2:a = oscil:a(0.7, cps + 5.05, 1)
  a3:a = oscil:a(0.7, cps + 8.08, 1)
  a4:a = oscil:a(0.2, cps * 2.03, 1)
  a5:a = oscil:a(0.3, cps * 4.04, 1)
  a6:a = oscil:a(0.6, cps * 0.55, 1)
  a7:a = oscil:a(0.5, cps * 8.08, 1)

  sigL:a = (a1 + a3 + a4 + a6) * p4
  sigR:a = (a0 + a2 + a5 + a7) * p4

  outs (sigL * env) * 0.73, (sigR * env) * 0.73

  grvbL = grvbL + (sigL * 0.5)
  grvbR = grvbR + (sigR * 0.15)
  gcombL = gcombL + (sigL * 0.11)
  gcombR = gcombR + (sigR * 0.5)
endin

instr 5     // Bass
  frq:i = cpspch(p4)
  detune:i = 1.01
  lpfq:i = 450

  env:k = adsr:k(3, 0.1, 0.8, 5)
  ampenv:k = adsr:k(8, 0, 0.6, 8)
  klfo:k = oscil:k(0.8, 0.1, 9)
  amp:k = ampenv * (klfo + 1) * 0.3
  lpev:k = adsr:k(1.5, 0.5, 0.7, 1)

  sig1:a = oscil:a(amp, frq / detune, 10)
  sig2:a = oscil:a(amp, frq * detune, 10)
  sig3:a = oscil:a(amp, frq / 2, 9)
  sig4:a = oscil:a(amp, frq / 2.005, 9)
  MixL:a = (sig1 + sig3) * p5
  MixR:a = (sig2 + sig4) * p5

  sigL:a = butlp(MixL, lpfq * lpev)
  sigR:a = butlp(MixR, lpfq * lpev)

  outs (sigL * env) * 0.73, (sigR * env) * 0.73

  grvbL = grvbL + (sigL * 0.23)
  grvbR = grvbR + (sigR * 0.23)
  gcombL = gcombL + (sigL * 0.23)
  gcombR = gcombR + (sigR * 0.23)
endin

instr 99
  grvbL, grvbR reverbsc grvbL, grvbR, 0.85, 10000
  outs grvbL * 0.73, grvbR * 0.73
  clear grvbL, grvbR
endin

instr 100
  rvt:k = 3.5
  gcombL = comb(gcombL, rvt, 0.20)
  gcombR = comb(gcombR, rvt, 0.21)
  outs gcombL * 0.73, gcombR * 0.73
  gcombL = 0
  gcombR = 0
endin
</CsInstruments>
<CsScore>
i 1999 0 43  // stops after 43 seconds
//  Bass  intro
i 5 0  33 6.00 .45
i 5 10 30 8.08 .15
i 5 10 30 8.05 .16
i 5 10 30 8.02 .17
// Melody
i 2 12 28 .16
</CsScore>
</CsoundSynthesizer>
