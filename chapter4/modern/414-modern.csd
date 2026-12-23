<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// 414-modern.csd: Five Variables
// Paris Smaragdis. From The Csound Book, chapter 4. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables, built once when the orchestra is loaded
Bright@global:i = ftgen(1, 0, 4096, 10, 1, 0, 0, 1, 0, 0, 1, 0, 0, 1)  // harmonics 1, 4, 7 and 10

instr 414                                    // a unique name for every signal
  amp:i = p4
  wave:a = oscil(0.24, p5, Bright)
  half:a = wave / 2
  raised:a = half + 0.12                     // never below zero
  root:a = sqrt(raised)
  wet:a = reverb(root, 1)
  outall(dcblock(wet) * amp)                 // take out the offset
endin
</CsInstruments>
<CsScore>
t 0 480
//ins  strt  dur  amp  frq
i 414  0     33   .12  100
i 414  1     32   .12  200
i 414  2     31   .12  300
i 414  3     30   .12  400
i 414  4     29   .12  500
i 414  5     28   .12  600
i 414  6     27   .12  700
i 414  7     26   .12  800
i 414  8     25   .12  900
i 414  9     24   .12  1000
i 414  10    23   .12  1100
i 414  11    22   .12  1200
i 414  12    21   .12  1300
i 414  13    20   .12  1400
i 414  14    19   .12  1500
i 414  15    18   .12  1600
i 414  16    17   .12  1700
i 414  17    16   .12  1800
i 414  18    15   .12  1900
i 414  19    14   .12  2000
i 414  20    13   .12  2100
i 414  21    12   .12  2200
i 414  22    11   .12  2300
i 414  23    10   .12  2400
i 414  24    9    .12  2500
i 414  25    8    .12  2600
i 414  26    7    .12  2700
i 414  27    6    .12  2800
i 414  28    5    .12  2900
i 414  29    4    .12  3000
i 414  30    3    .12  3100
i 414  31    2    .12  3200
i 414  32    1    .12  3300
</CsScore>
</CsoundSynthesizer>
