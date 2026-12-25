<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// rst-aurora-3-modern.csd: Aurora A-tude 3: Windy Grains
// Joy Lee and Richard Boulanger. From The Csound Catalog: Csoundy Days: Pieces, Effects and Experiments. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 1024, 10, 1)
Tab2@global:i = ftgen(2, 0, 1024, 10, 1, 0.5, 0.3, 0.25, 0.2, 0.167, 0.14, 0.125, .111)
Tab8@global:i = ftgen(8, 0, 128, 10, 1)
Tab9@global:i = ftgen(9, 0, 512, 20, 2)  // grain window

grvbL@global:a init 0
grvbR@global:a init 0
gcombL@global:a init 0
gcombR@global:a init 0

gsine1@global:i = ftgen(11, 0, 2068, 10, 1)
gsaw@global:i = ftgen(10, 0, 4096, 7, -1, 4096, 1)

turnon 99
turnon 100
instr 1999                        // the end
  event_i "e", 0, 49
endin

instr 3
  maxgdur:i = 0.5
  dens:k = line:k(60, p3, 1000)   // 600 - 100
  aoff:k = line:k(0, p3, 0.51)    // 0 - 0.1
  gdur:k = line:k(0.4, p3, 0.01)  // 0.4 - 0.01

  Data:k = readk("kp.txt", 7, 0.5)
  pitchclass:k = 8 + ((Data % 12) / 100)
  cps:k = cpspch(pitchclass)

  ksw:k = jitter(20, 4, 100)

  a1:a = grain(0.71, cps, dens + ksw, aoff, 10 + ksw, gdur, 8, 9, maxgdur, 0.0)
  a2:a = grain(0.68, cps, dens * 4 + ksw, aoff, 51 + ksw, 0.93, 8, 9, maxgdur, 0.0)
  a3:a = grain(0.25, cps, dens * 5 + ksw, aoff, 1500 + ksw, 1.82, 8, 9, maxgdur, 0.0)
  a4:a = grain(0.21, cps, dens * 9 + ksw, aoff, 1700 + ksw, 2.72, 8, 9, maxgdur, 0.0)
  a5:a = grain(0.05, cps, dens * 32 + ksw, aoff, 4000 + ksw, 200.01, 8, 9, maxgdur, 0.0)

  sigL:a = (a1 + a3 + a5) * 0.12
  sigR:a = (a2 + a4 + a5) * 0.12

  env:k = adsr:k(1.5, 0.1, 0.6, 1.5)
  outs (sigL * env) * 0.095, (sigR * env) * 0.095

  grvbL = grvbL + (sigL * 0.2)
  grvbR = grvbR + (sigR * 0.2)
  gcombL = gcombL + (sigL * 0.3)
  gcombR = gcombR + (sigR * 0.3)
endin

instr 5
  frq:i = cpspch(p4)
  detune:i = 1.03
  ampenv:k = adsr:k(8, 0.1, 0.6, 8)
  klfo:k = oscil:k(0.8, 0.1, 9)
  amp:k = ampenv * (klfo + 1) * 0.3
  sig1:a = oscil:a(amp, frq / detune, 10)
  sig2:a = oscil:a(amp, frq * detune, 10)
  sig3:a = oscil:a(amp, frq / 2, 9)
  sig4:a = oscil:a(amp * 0.2, frq / 2.005, 9)
  sigL:a = (sig1 + sig3) * 0.63
  sigR:a = (sig2 + sig4) * 0.63
  lpfq:i = 1250
  lpev:k = adsr:k(2, 0.05, 0.7, 1)
  sigL = butlp(sigL, lpfq * lpev)
  sigR = butlp(sigR, lpfq * lpev)
  env:k = xadsr:k(3, 0.1, 0.8, 5)
  outs (sigL * env) * 0.095, (sigR * env) * 0.095
  grvbL = grvbL + (sigL * 0.43)
  grvbR = grvbR + (sigR * 0.73)
  gcombL = gcombL + (sigL * 0.63)
  gcombR = gcombR + (sigR * 0.33)
endin

instr 99
  grvbL, grvbR reverbsc grvbL, grvbR, 0.85, 10000
  outs grvbL * 0.095, grvbR * 0.095
  clear grvbL, grvbR
endin

instr 100
  rvt:k = 6.25
  gcombL = comb(gcombL, rvt * 2.3, 1.2)
  gcombR = comb(gcombR, rvt * 1.0, 4.3)
  outs gcombL * 0.095, gcombR * 0.095
  clear gcombL, gcombR
endin
</CsInstruments>
<CsScore>
i 1999 0 49  // stops after 49 seconds
================Bass intro
i 5 0  36 5.06
i 5 10 36 5.09  // 1st data value
// Granular choral melody
i 3 0 36
</CsScore>
</CsoundSynthesizer>
