<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// mta-random-sines-modern.csd: Clouds of Random Sines
// Richard Boulanger. From The Csound Catalog: CsoundMeta: Worlds and Instruments. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// the knobs
gTrigger@global:k init 1     // Trigger
gReTrigger@global:k init 0   // Re trigger
gRate@global:k init 0.15     // Re trig rate, 0.1 to 0.3
gMaxDur@global:k init 0.05   // Maximum duration, 0.001 to 1
gNumInstrs@global:k init 100 // Number of voices, 10 to 200
gk1frqLow@global:k init 333  // 1Freq low, 40 to 4000
gk1frqHi@global:k init 1000  // 1Freq high, 40 to 4000
gk1durLow@global:k init 1    // 1Dur low, 0.8 to 2
gk1durHi@global:k init 6     // 1Dur high, 1 to 8
gk2frqLow@global:k init 1000 // 2Freq low, 650 to 2750
gk2frqHi@global:k init 3760  // 2Freq high, 800 to 4000
gk2durLow@global:k init 0.4  // 2Dur low, 0.3 to 4
gk2durHi@global:k init 2     // 2Dur high, 0.9 to 6
gk3frqLow@global:k init 50   // 3Freq low, 40 to 400
gk3frqHi@global:k init 200   // 3Freq high, 80 to 600
gk3durLow@global:k init 0.4  // 3Dur low, 0.3 to 0.9
gk3durHi@global:k init 1     // 3Dur high, 0.4 to 2
gVolume@global:k init 0.75   // Volume, 0 to 1
gTranspose@global:k init 1   // Transpose, 0.1 to 6
gPan@global:k init 0.5       // FX pan, 0 to 1
gChorus@global:k init 0.6    // Chorus, 0 to 1
gReverb@global:k init 0.7    // Reverb, 0 to 1
// Initialize the global variables.

seed 0

gChorL@global:a init 0
gChorR@global:a init 0

gRevL@global:a init 0
gRevR@global:a init 0

gsine@global:i = ftgen(0, 0, 2^10, 10, 1)

instr 1

  Trig:k = gTrigger
  ReTrig:k = gReTrigger

  if ReTrig == 1 then
  Trig = metro(gRate)
  endif

  if changed(Trig) == 1 then
  event "i", "Generate", 0, i(gMaxDur)
  endif

endin

instr Generate

  NumInstrs:i = i(gNumInstrs)

  ndx:i = 0

  gi1frqLow@global:i = i(gk1frqLow) + rnd(10)
  gi1frqHi@global:i = i(gk1frqHi) + rnd(40)
  gi1durLow@global:i = i(gk1durLow) + rnd(0.12)
  gi1durHi@global:i = i(gk1durHi) + rnd(0.16)

  gi2frqLow@global:i = i(gk2frqLow) + rnd(4)
  gi2frqHi@global:i = i(gk2frqHi) + rnd(44)
  gi2durLow@global:i = i(gk2durLow) + rnd(0.12)
  gi2durHi@global:i = i(gk2durHi) + rnd(0.18)
  g2strtHi@global:i = i(gMaxDur) - gi2durHi

  gi3frqLow@global:i = i(gk3frqLow) + rnd(10)
  gi3frqHi@global:i = i(gk3frqHi) + rnd(40)
  gi3durLow@global:i = i(gk3durLow) + rnd(0.12)
  gi3durHi@global:i = i(gk3durHi) + rnd(0.16)
  g3strtHi@global:i = i(gMaxDur) - gi3durHi

  g4frqLow@global:i = i(gk3frqLow) + rnd(4)
  g4frqHi@global:i = i(gk3frqHi) + rnd(44)
  g4durLow@global:i = i(gk3durLow) + rnd(0.12)
  g4durHi@global:i = i(gk3durHi) + rnd(0.18)
  g4strtHi@global:i = i(gMaxDur) - gi3durHi

loop:

  amp:i = 1 / NumInstrs

  strt1:i = 0
  dur1:i = random:i(gi1durLow, gi1durHi)
  freq1:i = random:i(gi1frqLow, gi1frqHi)
  pan1:i = random:i(0, 1)

  strt2:i = random:i(2, g2strtHi)
  dur2:i = random:i(gi2durLow, gi2durHi)
  freq2:i = random:i(gi2frqLow, gi2frqHi)
  ipan2:i = random:i(0, 1)

  strt3:i = random:i(3, g3strtHi)
  dur3:i = random:i(gi3durLow, gi3durHi)
  freq3:i = random:i(gi3frqLow, gi3frqHi)
  pan3:i = random:i(0, 1)

  strt4:i = random:i(5, g3strtHi)
  dur4:i = random:i(gi3durLow, gi3durHi)
  freq4:i = random:i(gi3frqLow, gi3frqHi)
  pan4:i = random:i(0, 1)

  event_i "i", "PlaySines", strt1, dur1, amp, freq1, pan1
  event_i "i", "PlaySines", strt2, dur2, amp, freq2, ipan2
  event_i "i", "PlaySines", strt3, dur3, amp, freq3, pan3
  event_i "i", "PlaySines", strt4, dur4, amp, freq4, pan4

  loop_lt ndx, 1, NumInstrs, loop

endin

instr PlaySines

  gVol@global:k = gVolume

  RevL:i = 0.54 + rnd(0.3)
  RevR:i = 0.38 + rnd(0.28)
  ChorL:i = 0.6 + rnd(0.3)
  ChorR:i = 0.56 + rnd(0.33)
  shape1:i = int(rnd(12))
  shape2:i = -1 * (int(rnd(12)))
  ipeak:i = random:i(0, 1)

  sigL:a = poscil3:a(p4, p5 * i(gTranspose), gsine)
  sigR:a = poscil3:a(p4, p5 * i(gTranspose), gsine)
  env:a = transeg:a(0, p3 * ipeak, shape1, 1, p3 - p3 * ipeak, shape2, 0)
  Dry:a = (sigL + sigR) * env
  DryL:a, DryR:a pan2 Dry, p6 // *chnget:k("pan")
  WetL:a, WetR:a pan2 Dry, gPan
  outs (DryL * gVol) * 4.7, (DryR * gVol) * 4.7

  vincr gRevL, WetL * RevL
  vincr gRevR, WetR * RevR
  vincr gChorL, WetL * ChorL
  vincr gChorR, WetR * ChorR
endin

instr Chorus                 // from Lazzarini

  gChor@global:k = gChorus
  denorm gChorL, gChorR
  mod1:a = randi:a(3, 0.75) + oscili(2, 0.35) + 31
  mod2:a = randi:a(2, 0.65) + oscili(3, 0.55) + 29
  aL:a = vdelay(gChorL, mod1, 35)
  aR:a = vdelay(gChorR, mod2, 35)
  outs (aL * gVolume * gChorus) * 4.7, (aR * gVolume * gChorus) * 4.7
  clear gChorL, gChorR
endin

instr Reverb
  gChor = gReverb
  denorm gRevL, gRevR
  aL:a, aR:a reverbsc gRevL, gRevR, 0.85, 12000, sr, 0.5, 1
  outs (aL * gVolume * gReverb) * 4.7, (aR * gVolume * gReverb) * 4.7
  clear gRevL, gRevR
endin
</CsInstruments>
<CsScore>
i 1        0 14
i "Chorus" 0 14
i "Reverb" 0 14
e
</CsScore>
</CsoundSynthesizer>
