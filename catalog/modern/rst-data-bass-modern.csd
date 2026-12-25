<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// rst-data-bass-modern.csd: Data Plays a Bass
// Joy Lee. From The Csound Catalog: Csoundy Days: Pieces, Effects and Experiments. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 16384, 10, 1)
Tab3@global:i = ftgen(3, 0, 4097, 20, 2, 1)
Tab9@global:i = ftgen(9, 0, 4096, 10, 1)
Tab10@global:i = ftgen(10, 0, 4096, 7, -1, 4096, 1)

turnon 99
turnon 100

gdata@global:i = ftgen(0, 0, 8192, -23, "zJoy-Data.txt")

grvbL@global:a init 0
grvbR@global:a init 0
gcombL@global:a init 0
gcombR@global:a init 0

instr 1                                         // Sinewave detune : Freq from data

  kmetro:k init 0.2

  trig:k = metro(kmetro)

  in1:k, in2:k, in3:k, in4:k, in5:k, in6:k, in7:k, in8:k, in9:k init 0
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

  a1:a = oscil:a(1, in1 * 2, 1)
  a2:a = oscil:a(1, in2 * 2, 1)
  a3:a = oscil:a(1, in4 * 2, 1)
  a4:a = oscil:a(1, in5 * 2, 1)
  a5:a = oscil:a(1, in6 * 2, 1)
  a6:a = oscil:a(1, in7 * 1, 1)

  sig1:a = a1 + a2 + a3
  sig2:a = a4 + a5 + a6

  env:k = adsr:k(0.3, 0.1, 0.8, 0.3)

  outs (sig1 * env * 0.2) * 0.76, (sig2 * env * 0.2) * 0.76

  grvb@global:a = grvbL + (sig1 * 0.01)
  grvbR = grvbR + (sig2 * 0.01)

endin

instr 2                                         // Bass : OSC detune amount by data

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

  ampenv:k = madsr:k(4, 0, 0.8, 4)              // 8, 0, 0.8, 8
  klfo:k = oscil:k(in3, 0.1, 9)                 // (0.5)1, 0.1, 9
  amp:k = ampenv * (klfo + 1) * 0.5
  // ifrq  =  kin4*2 ; cpspch(p4)     ; p4=6(C2)

  // idetune  =  1.01
  sig1:a = oscil:a(amp, in4 * 2 / (in3 * 0.5), 10)
  sig2:a = oscil:a(amp * 0.6, in4 * 2 * (in3 * 0.5), 10)
  sig3:a = oscil:a(amp * 0.8, in4, 9)
  sig4:a = oscil:a(amp * 0.2, in4 * 2 / 2.005, 9)
  sig1 = sig1 + sig3 + sig4
  sig2 = sig2 + sig3 + sig4

  lpev:k = madsr:k(1.5, 0.5, 0.7, 1)

  kw:k = rspline:k(2, 5, 10, 40)

  sig1 = butterlp(sig1, (in2 * 2 + kw) * lpev)  // try with kin1,2,4,5,6
  sig2 = butterlp(sig2, (in2 * 2 + kw) * lpev)
  sig1 = butterlp(sig1, (in2 * 2 + kw) * lpev)  // change
  sig2 = butterlp(sig2, (in2 * 2 + kw) * lpev)

  sig1 = clip(sig1, 0, 1)
  sig2 = clip(sig2, 0, 1)

  outs sig1 * 0.76, sig2 * 0.76

  grvbL = grvbL + (sig1 * 0.3)                  // 0.3 or kin3*0.5
  grvbR = grvbR + (sig2 * in3 * 0.5)            // 0.3 or kin3*0.5
  gcombL = gcombL + (sig1 * 0.6)
  gcombR = gcombR + (sig2 * 0.5)

endin

instr 3                                         // random noise:Start time and duration (depends on the AP?)
  // event i or schedwhen

  cps:k = expseg:k(1, p3 * 0.6, 10, p3 * 0.4, 0.3)

  krnd:k = randomh:k(50, 220, cps * 0.5)
  rnd1:k = randomh:k(440, 2000, cps)
  // Random values : min /max /speed
  aoscil:a = oscili:a(0.3, 40, 1)

  a1:a = poscil3:a(aoscil, krnd, 1)
  a2:a = poscil3:a(aoscil * 0.5, rnd1, 1)

  a1 = a1 + a2
  kline:k = linseg:k(1, p3 / 2, 0, p3 / 2, 1)
  aL:a, aR:a pan2 a1, kline
  outs (aL * 0.2) * 0.76, (aR * 0.3) * 0.76

  gcombL = gcombL + (aL * 0.1)
  gcombR = gcombR + (aR * 0.1)

endin

instr 99                                        // reverb
  grvbL, grvbR reverbsc grvbL, grvbR, 0.85, 10000
  outs grvbL * 0.76, grvbR * 0.76
  clear grvbL, grvbR
endin

instr 100                                       // 100. Comb filter

  rvt:k = 3.5                                   // (3.5/0.2)
  // ilpt =  0.2
  gcombL = comb(gcombL, rvt, 0.2)
  gcombR = comb(gcombR, rvt, 0.3)
  outs gcombL * 0.76, gcombR * 0.76

  gcombL = 0
  gcombR = 0

endin
</CsInstruments>
<CsScore>
i 1999 0 45  // stops after 45 seconds

// gisine  ftgen 9,  0, 4096, 10,  1
// gisaw   ftgen 10, 0, 4096, 7,  -1,  4096,  1

// OSC beating
i 1 0 36

// BASS

i 2 2 36  // 6pitch class

// 5.RANDOM NOISE : When and How long?
// 0 1 2 3 5 8 13 21 34 55 89 144 233 377 610 987
i 3 21 8

// i 3  20   10
// i 3  40   20
// i 3  90   30
// i 3  240  40
// i 3  360  30
// i 3  480  20
</CsScore>
</CsoundSynthesizer>
