<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// rst-aurora-6-modern.csd: Aurora A-tude 6: Bass and Noise
// Joy Lee and Richard Boulanger. From The Csound Catalog: Csoundy Days: Pieces, Effects and Experiments. Modern (Csound 7) style.

sr = 44100
ksmps = 10
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 16384, 10, 1)
Tab3@global:i = ftgen(3, 0, 4097, 20, 2, 1)
Tab9@global:i = ftgen(9, 0, 4096, 10, 1)
Tab10@global:i = ftgen(10, 0, 4096, 7, -1, 4096, 1)

grvbL@global:a init 0
grvbR@global:a init 0
gcombL@global:a init 0
gcombR@global:a init 0

turnon 99
turnon 100

gdata@global:i = ftgen(0, 0, 8192, -23, "test1.txt")
instr 1999                                                // the end
  event_i "e", 0, 43
endin

instr 2                                                   // Bass : OSC detune amount by data
  kmetro:k init 0.2
  trig:k = metro(kmetro)
  in1:k, in2:k, in3:k, in4:k, in5:k, in6:k, in7:k, in8:k, in9:k init 0 // 9 values from the data set txt file.
  index:k init 0
  if trig > 0 then
  in1 = table:k(index, gdata)
  in2 = table:k(index + 1, gdata)
  in3 = table:k(index + 2, gdata)
  in4 = table:k(index + 3, gdata)
  in5 = table:k(index + 4, gdata)
  in6 = table:k(index + 5, gdata)
  in7 = table:k(index + 6, gdata)
  in8 = table:k(index + 7, gdata)
  in9 = table:k(index + 8, gdata)
  index += 9
  endif

  ampenv:k = adsr:k(4, 0, 0.8, 4)
  klfo:k = oscil:k(in3, 0.1, 9)
  amp:k = ampenv * (klfo + 1) * 0.5

  sig1:a = oscil:a(amp, in4 * 2 / (in3 * 0.5), 10)
  sig2:a = oscil:a(amp * 0.6, in4 * 2 * (in3 * 0.5), 10)
  sig3:a = oscil:a(amp * 0.8, in4, 9)
  sig4:a = oscil:a(amp * 0.2, in4 * 2 / 2.005, 9)
  sigL:a = sig1 + sig3 + sig4
  sigR:a = sig2 + sig3 + sig4

  lpev:k = adsr:k(1.5, 0.5, 0.7, 1)
  kw:k = rspline:k(2, 5, 10, 40)

  sigL = butterlp(sigL, (in2 * 2 + kw) * lpev)            // try with kin1,2,4,5,6
  sigR = butterlp(sigR, (in2 * 2 + kw) * lpev)

  outs sigL * 0.25, sigR * 0.25

  grvbL = grvbL + (sigL * 0.3)
  grvbR = grvbR + (sigR * in3 * 0.5)
  gcombL = gcombL + (sigL * 0.6)
  gcombR = gcombR + (sigR * 0.5)

endin

instr 3                                                   // random noise:Start time and duration (depends on the AP?)

  cps:k = expseg:k(1, p3 * 0.6, 10, p3 * 0.4, 0.3)

  krnd:k = randomh:k(50, 220, cps * 0.5)
  rnd1:k = randomh:k(440, 2000, cps)
  // Random values : min /max /speed
  aoscil:a = oscili:a(0.3, 40, 1)

  a1:a = poscil3:a(aoscil, krnd, 1)
  a2:a = poscil3:a(aoscil * 0.5, rnd1, 1)

  Sig:a = a1 + a2
  kline:k = linseg:k(1, p3 / 2, 0, p3 / 2, 1)
  aL:a, aR:a pan2 Sig, kline
  outs (aL * 0.4) * 0.25, (aR * 0.4) * 0.25

  gcombL = gcombL + (aL * 0.2)
  gcombR = gcombR + (aR * 0.2)
endin

instr 99
  grvbL, grvbR reverbsc grvbL, grvbR, 0.85, 10000
  outs grvbL * 0.25, grvbR * 0.25
  clear grvbL, grvbR
endin

instr 100
  rvt:k = 3.3
  gcombL = comb(gcombL, rvt, 0.2)
  gcombR = comb(gcombR, rvt, 0.3)
  outs gcombL * 0.25, gcombR * 0.25
  clear gcombL, gcombR
endin
</CsInstruments>
<CsScore>
i 1999 0 43  // stops after 43 seconds

i 2 2 36
// 5.RANDOM NOISE : WHEN AP > 20 (ACTIVE)
i 3 10 5
i 3 25 15
</CsScore>
</CsoundSynthesizer>
