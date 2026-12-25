<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// rst-data-melody-modern.csd: Data Plays a Melody
// Joy Lee. From The Csound Catalog: Csoundy Days: Pieces, Effects and Experiments. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 2048, 10, 1)
Tab2@global:i = ftgen(2, 0, 2048, 10, 1, 0.5, 0.3, 0.25, 0.2, 0.167, 0.14, 0.125, .111)
Tab8@global:i = ftgen(8, 0, 16384, 10, 1)
Tab9@global:i = ftgen(9, 0, 512, 20, 2)

grvb@global:a init 0
gcomb@global:a init 0

turnon 99
turnon 100

gsine1@global:i = ftgen(11, 0, 2068, 10, 1)
gsaw@global:i = ftgen(10, 0, 4096, 7, -1, 4096, 1)

gdata@global:i = ftgen(0, 0, 8192, -23, "zJoy-Data.txt")

grvbL@global:a init 0
grvbR@global:a init 0
gcombL@global:a init 0
gcombR@global:a init 0
instr 1999     // the end
  event_i "e", 0, 49
endin

instr 2        // data controls pitch : Try Add harmony and/or counter point
  fibo:k = readk("zJoy-Data.txt", 7, 1)
  pitchclass:k = 8 + ((fibo % 12) / 100)
  cps:k = cpspch(pitchclass)

  a0:a = oscil:a(0.4, cps * 1.01, 1)
  a1:a = oscil:a(0.4, cps, 1)
  a2:a = oscil:a(0.2, cps * 1.02 + 2, 1)
  a3:a = oscil:a(0.2, cps * 1.023 + 4, 1)
  a4:a = oscil:a(0.05, cps * 2, 1)
  a5:a = oscil:a(0.01, cps * 4, 1)
  a6:a = oscil:a(0.01, cps * 8, 1)
  a7:a = oscil:a(0.01, cps * 16, 1)

  sigL:a = (a1 + a3 + a5 + a7) * 0.5
  sigR:a = (a0 + a2 + a4 + a6) * 0.5

  env:k = adsr:k(0.3, 0.2, 0.8, 1)
  outs sigL * 0.2 * env, sigR * 0.2 * env

  grvbL = grvbL + (sigL * 0.1)
  grvbR = grvbR + (sigR * 0.1)
  gcombL = gcombL + (sigL * 0.2)
  gcombR = gcombR + (sigR * 0.2)
endin

instr 5        // Bass
  ampenv:k = adsr:k(8, 0, 0.8, 8)
  klfo:k = oscil:k(1, 0.1, 9)
  amp:k = ampenv * (klfo + 1) * 0.5
  frq:i = cpspch(p4)

  detune:i = 1.01
  sig1:a = oscil:a(amp, frq / detune, 10)
  sig2:a = oscil:a(amp, frq * detune, 10)
  sig3:a = oscil:a(amp, frq / 2, 9)
  sig4:a = oscil:a(amp * 0.2, frq / 2.005, 9)
  sig1 = sig1 + sig3 + sig4
  sig2 = sig2 + sig3 + sig4

  lpfq:i = 450
  lpev:k = adsr:k(1.5, 0.5, 0.7, 1)
  sig1 = butlp(sig1, lpfq * lpev)
  sig2 = butlp(sig2, lpfq * lpev)
  sig1 = butlp(sig1, lpfq * lpev)
  sig2 = butlp(sig2, lpfq * lpev)

  sig1 = clip(sig1, 0, 1)
  sig2 = clip(sig2, 0, 1)

  env:k = adsr:k(3, 0.1, 0.8, 5)
  outs sig1 * env * 0.35, sig2 * env * 0.35

  grvbL = grvbL + (sig1 * 0.1)
  grvbR = grvbR + (sig2 * 0.1)
  gcombL = gcombL + (sig1 * 0.1)
  gcombR = gcombR + (sig2 * 0.1)
endin

instr 99       // reverb
  grvbL, grvbR reverbsc grvbL, grvbR, 0.85, 10000
  outs grvbL, grvbR
  clear grvbL, grvbR
endin

instr 100
  rvt:k = 3.5  // (3.5/0.2)
  gcombL = comb(gcombL, rvt, 0.2)
  gcombR = comb(gcombR, rvt, 0.3)
  outs gcombL * 0.56, gcombR * 0.56
  gcombL = 0
  gcombR = 0
endin
</CsInstruments>
<CsScore>
i 1999 0 49  // stops after 49 seconds
// sine
// grain window function

i 99  0 36
i 100 0 36

i 5 0  30 5
i 5 29 11 6

i 2 10 36
i 2 20 20
i 2 30 10
</CsScore>
</CsoundSynthesizer>
