<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// rst-aurora-5-modern.csd: Aurora A-tude 5: Grain Melody
// Joy Lee and Richard Boulanger. From The Csound Catalog: Csoundy Days: Pieces, Effects and Experiments. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 1024, 10, 1)
Tab2@global:i = ftgen(2, 0, 1024, 10, 1, 0.5, 0.3, 0.25, 0.2, 0.167, 0.14, 0.125, .111)
Tab8@global:i = ftgen(8, 0, 1024, 10, 1)
Tab9@global:i = ftgen(9, 0, 512, 20, 2)

grvbL@global:a init 0
grvbR@global:a init 0
gcombL@global:a init 0
gcombR@global:a init 0

gsine1@global:i = ftgen(11, 0, 2068, 10, 1)
gsaw@global:i = ftgen(10, 0, 4096, 7, -1, 4096, 1)

turnon 99
turnon 100
instr 1999  // the end
  event_i "e", 0, 39
endin

instr 3
  dens:k = line:k(600, p3, 100)
  aoff:k = line:k(0, p3, 0.1)
  gdur:k = line:k(0.4, p3, 0.01)
  maxgdur:i = 0.5

  Data:k = readk("kp.txt", 7, 4)
  pitchclass:k = 8 + ((Data % 12) / 100)
  cps:k = cpspch(pitchclass)

  a1:a = grain(0.01, cps + 0.0, dens * 1.1, aoff, 0, gdur * 1, 8, 9, maxgdur, 0.0)
  a2:a = grain(0.03, cps + 2.5, dens * 0.3, aoff, 0, gdur * 2, 8, 9, maxgdur, 0.0)
  a3:a = grain(0.03, cps - 1.7, dens * 0.6, aoff, 0, gdur * 4, 8, 9, maxgdur, 0.0)

  SigL:a = (a1 + a2)
  SigR:a = (a1 + a3)
  outs SigL * 0.13, SigR * 0.13

  grvbL = grvbL + (SigL * 0.3)
  grvbR = grvbR + (SigR * 0.3)
  gcombL = gcombL + (SigL * 0.2)
  gcombR = gcombR + (SigR * 0.2)
endin

instr 6     // Percussion Noise
  sig1:a = pluck(0.04, 33 + rnd(10), 0.1, 0, 1)
  sig2:a = pluck(0.04, 1000 + rnd(99), 10, 0, 1)
  sig3:a = pluck(0.04, 55 + rnd(23), 1, 0, 1)

  Sig:a = (sig1 + sig2 + sig3)

  kpan:k = linseg:k(0, p3 / 2, 1, p3 / 2, 0)
  left:k = sqrt(1 - kpan)
  right:k = sqrt(kpan)

  env:k = xadsr:k(0.01, 0.1, 0.65, 3)

  res:k = line:k(100, p3, 5000)
  res1:k = line:k(5000, p3, 100)

  kbw:k = line:k(1000, p3, 10)

  sigL:a = reson(Sig, res, kbw)
  sigR:a = reson(Sig, res1, kbw)

  outs (sigL * left * env) * 0.13, (sigR * right * env) * 0.13

  grvbL = grvbL + (sigL * 0.05)
  grvbR = grvbR + (sigR * 0.25)
  gcombL = gcombL + (sigL * 0.22)
  gcombR = gcombR + (sigR * 0.32)
endin

instr 99
  grvbL, grvbR reverbsc grvbL, grvbR, 0.85, 10000
  outs grvbL * 0.13, grvbR * 0.13
  clear grvbL, grvbR
endin

instr 100
  rvt:k = 3.5
  gcombL = comb(gcombL, rvt, 0.12)
  gcombR = comb(gcombR, rvt, 0.13)
  outs gcombL * 0.13, gcombR * 0.13
  clear gcombL, gcombR
endin
</CsInstruments>
<CsScore>
i 1999 0 39  // stops after 39 seconds

i 3 0 36

i 6 10 5
i 6 25 7
</CsScore>
</CsoundSynthesizer>
