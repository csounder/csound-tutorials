<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// lyon-ringmod-modern.csd: Ring Modulator with Three Oscillators
// Eric Lyon. From The Csound Catalog: Lyon Collection. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 8192, 10, 1)

// variable oscillator amplitude modulator

instr 1
  // these are modulation frequency boundaries:
  min1:i = 20

  max1:i = 50
  dev1:i = (max1 - min1) * 0.95
  min2:i = 30
  max2:i = 60
  dev2:i = (max2 - min2) * 0.95
  min3:i = 40
  max3:i = 70
  dev3:i = (max3 - min3) * 0.95
  nfile:i = p4
  nskip:i = p5
  speed1:i = p6  // modulation speed 1
  speed2:i = p7  // modulation speed 2
  speed3:i = p8  // modulation speed 3
  seed1:i = p9
  seed2:i = p10
  seed3:i = p11
  atk:i = 0.05
  idk:i = 0.05
  amp:i = 0.25
  sust:i = p3 - (atk + idk)
  env:a = linseg:a(0, atk, amp, sust, amp, idk, 0)
  fr1:k = randi:k(dev1, speed1, seed1)
  fr2:k = randi:k(dev2, speed2, seed2)
  fr3:k = randi:k(dev3, speed3, seed3)
  fr1 = fr1 + min1
  fr2 = fr2 + min2
  fr3 = fr3 + min3
  raw:a = soundin("hamlet.aif", nskip)
  mod1:a = oscil:a(raw, fr1, 1)
  mod2:a = oscil:a(raw, fr2, 1)
  mod3:a = oscil:a(raw, fr3, 1)
  outall (mod1 + mod2 + mod3) * env
endin
</CsInstruments>
<CsScore>
// TYPICAL SCORE FOLLOWS
i 1 0 2.2 5 0 .2 .7 .36 .264 .365 .766
s
i 1 0 2.2 5 0 .2 .7 .36 1.264 2.365 3.766
s
i 1 0 2.2 5 0 .2 .7 .36 3.264 5.365 9.766
s
i 1 0 2.2 5 0 .2 .7 .36 9.264 15.365 33.766
e
// Use, distribute and/or modify freely (at risk of sonic
DISCOMFORT, ETC.)
// ALL RIGHTS RESERVED
// COPYRIGHT 1993 ERIC LYON
</CsScore>
</CsoundSynthesizer>
