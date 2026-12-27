<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// mta-plucked-resonance-modern.csd: mta-plucked-resonance
// From The Csound Catalog: Internet Collections. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

instr S_1
  rumore1:a = rand:a(0.3, 0.5, 3)  // generating noise
  rumore2:a = rand:a(0.3, 0.5, 2)
  rumore3:a = rand:a(0.3, 0.5, 4)
  rand1:k = randi:k(1.6, 6, 2)
  rand2:k = randi:k(1.2, 4, 3)
  rand3:k = randi:k(1.8, 8, 4)
  amp1:k = 40
  cpsMin1:k = 0.01
  cpsMax1:k = 0.08
  controllobanda1:k = jitter(amp1, cpsMin1, cpsMax1)
  controllobanda1 = controllobanda1 + amp1 + 1
  amp2:k = 2
  cpsMin2:k = 0.1
  cpsMax2:k = 0.7
  controllobanda2:k = jitter(amp2, cpsMin2, cpsMax2)
  controllobanda2 = controllobanda2 + amp2 + 1
  amp3:k = 4
  cpsMin3:k = 0.2
  cpsMax3:k = 0.4
  controllobanda3:k = jitter(amp3, cpsMin3, cpsMax3)
  controllobanda3 = controllobanda3 + amp3 + 1
  freq:i = cpspch(p4)
  band:i = p5
  filtrobp1:a = reson(rumore1, freq + rand1, band * controllobanda1, 2)
  filtrobp2:a = reson(rumore2, (2 * freq) + rand2, 0.43 * band * controllobanda2, 2)
  filtrobp3:a = reson(rumore3, (3 * freq) + rand3, 0.36 * band * controllobanda2, 2)
  envelope:k = linseg:k(0, p6, p8, p3 - (p6 + p7), p8, p7, 0)
  leftS1:a = (filtrobp1 + (0.36 * filtrobp2) + (0.012 * filtrobp3)) * envelope
  rightS1:a = (filtrobp1 + (0.35 * filtrobp2) + (0.013 * filtrobp3)) * envelope
  outch 1, leftS1
  outch 2, rightS1
endin

instr S_Pluck
  rand1:k = randi:k(1.7, 30)
  rand2:k = randi:k(1.83, 21)
  rand3:k = randi:k(2.4, 18)
  rand4:k = randi:k(2.6, 26)
  rand5:k = randi:k(0.01, 13)
  rand6:k = randi:k(0.01, 4)
  rand7:k = randi:k(0.01, 8)
  amp:k = p5
  cpsn:i = p4
  cps:i = p6
  ifn:i = 0
  meth:i = 3
  parm1:i = 0.0001
  pluck1:a = pluck(amp, cpsn + rand1, cps, ifn, meth, parm1)
  pluck2:a = pluck((amp * 0.4) + rand5, (cpsn * 2) + rand2, cps, ifn, meth, parm1)
  pluck3:a = pluck((amp * 0.31) + rand6, (cpsn * 3) + rand3, cps, ifn, meth, parm1)
  pluck4:a = pluck((amp * 0.21) + rand7, (cpsn * 4) + rand4, cps, ifn, meth, parm1)
  leftpluck:a = (pluck1 + (0.2 * pluck2) + (0.69 * pluck3) + (0.2 * pluck4)) * 0.6
  rightpluck:a = (pluck1 + (0.7 * pluck2) + (0.7 * pluck3) + (0.46 * pluck4)) * 0.6
  outch 1, leftpluck
  outch 2, rightpluck
endin

instr 1999                         // the end
  event_i "e", 0, 0
endin
</CsInstruments>
<CsScore>
i 1999  30 1
i "S_1" 1  17 6.07 0.21 3 5 0.31
i "S_1" 0  18 5.07 0.11 4 5 0.0211
b 3
i "S_1" 0.3 6 9.07  0.812 2    1.4 0.22
i "S_1" 1   5 9.02  0.581 3.2  1.2 0.12
i "S_1" 0.2 3 8.07  0.131 1.2  1   0.24
i "S_1" 1   4 8.02  0.11  2.21 1   0.21
i "S_1" 3   3 7.04  0.11  0.21 2   0.182
i "S_1" 2   3 7.06  0.51  0.31 1.3 0.162
i "S_1" 6   6 10.03 0.11  1.5  2.9 0.202
i "S_1" 7   6 10.00 0.11  2.31 2.2 0.2
i "S_1" 7.2 3 8.05  0.131 1.3  1.4 0.2
i "S_1" 6.4 3 8.02  0.11  1.2  3   0.2
i "S_1" 9   6 7.08  0.11  1.3  2.3 0.2
i "S_1" 10  5 7.01  0.51  1.1  2.2 0.2
i "S_1" 11  4 12.06 0.11  1.5  1.2 0.02
i "S_1" 11  4 16.03 0.51  1    3   0.019
s
t 0 60 45 30
i "S_1"     0  75 8.02  0.32 2    40 0.05
i "S_1"     12 30 10.04 0.32 4    6  0.05
i "S_1"     22 20 12.02 0.32 4    6  0.06
i "S_1"     66 18 9.02  0.42 5    9  0.22
i "S_1"     66 18 9.06  0.32 9    7  0.21
i "S_Pluck" 0  3  311.2 0.26 3
i "S_Pluck" +  3  311.2 0.26 <
i "S_Pluck" +  3  311.2 0.26 <
i "S_Pluck" +  3  311.2 0.26 <
i "S_Pluck" +  3  311.2 0.26 <
i "S_Pluck" +  3  311.2 0.26 <
i "S_Pluck" +  3  311.2 0.26 <
i "S_Pluck" +  3  311.2 0.26 100
i "S_Pluck" +  3  311.2 0.26 <
i "S_Pluck" +  3  311.2 <    <
i "S_Pluck" +  3  311.2 <    <
i "S_Pluck" +  3  311.2 <    <
i "S_Pluck" +  3  311.2 <    <
i "S_Pluck" +  3  311.2 <    <
i "S_Pluck" +  3  311.2 <    <
i "S_Pluck" +  3  311.2 0.4  <
i "S_Pluck" +  3  311.2 <    <
i "S_Pluck" +  3  311.2 <    <
i "S_Pluck" +  3  311.2 <    <
i "S_Pluck" +  9  311.2 <    1600
i "S_Pluck" +  15 77.8  0.12 50
e
</CsScore>
</CsoundSynthesizer>
