<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// rst-electric-priest-modern.csd: The Electric Priest
// Tobias Enhus. From The Csound Catalog: Csoundy Days: Pieces, Effects and Experiments. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 4096, 10, 1)  // fof
Tab2@global:i = ftgen(2, 0, 1024, 19, .5, .5, 270, .5)  // fof
Tab3@global:i = ftgen(3, 0, 1024, 10, 1)  // sine
Tab4@global:i = ftgen(4, 0, 1024, 7, 0, 124, 1, 900, 0)  // saw
Tab5@global:i = ftgen(5, 0, 1024, 7, 0, 124, 1, 900, 1, 1, 1, 1, 1, 1, 1, 1)  // Buzz
Tab6@global:i = ftgen(6, 0, 2048, 10, 1, 1, 1, 1, .7, .5, .3, .1)  // pulse
Tab10@global:i = ftgen(10, 0, 1024, 21, 1)  // noise

grvbsig@global:a init 0

// The Electric Priest ***" Talking "
instr 1
  note:i = cpspch(p5)
  rvbgain:i = p8
  k2:k = linseg:k(0, p3 * 0.9, 0, p3 * 0.1, 1)   // octaviation coefficient
  a1:a = oscil:a(7, 0.15, 1)                     // Rubato for vibrato
  a3:a = linen:a(a1, (p3 - p3 * 0.05), p3, 0.2)  // delay for vibrato
  a2:a = oscil:a(a3, 5, 1)                       // vibrato
  a5:a = linen:a(1250, p7, p3, (p3 * 0.1))       // amp envelope

  a21:a = line:a(456, p6, 1030)                  // p6: morph-time,0=instant aah
  a5 = linen:a(10000, p7, p3, (p3 * 0.1))        // amp envelope
  a11:a = fof(a5, note + a2, a21 * (p4 / 100), k2, 200, 0.003, 0.017, 0.005, 10, 1, 2, note, 0, 1)

  a31:a = line:a(4000, p6, 6845)
  a32:a = line:a(2471, p6, 1370)
  a6:a = linen:a(a31, p7, p3, (p3 * 0.1))        // amp envelope
  a12:a = fof(a6, note + a2, a32 * (p4 / 100), k2, 200, 0.003, 0.017, 0.005, 20, 1, 2, note, 0, 1)

  a41:a = line:a(2813, p6, 3170)
  a42:a = line:a(1650, p6, 1845)
  a7:a = linen:a(a42, p7, p3, (p3 * 0.1))        // amp envelope
  a13:a = fof(a7, note + a2, a41 * (p4 / 100), k2, 200, 0.003, 0.017, 0.005, 20, 1, 2, note, 0, 1)

  a71:a = line:a(1347, p6, 1726)                 // amp line
  a72:a = line:a(3839, p6, 3797)                 // form line
  a8:a = linen:a(a71, p7, p3, (p3 * 0.1))        // amp envelope
  a14:a = fof(a8, note + a2, a72 * (p4 / 100), k2, 200, 0.003, 0.017, 0.005, 30, 1, 2, note, 0, 1)

  a51:a = line:a(1, p6, 1250)
  a9:a = linen:a(a51, p7, p3, (p3 * 0.1))        // amp envelope
  a15:a = fof(a5, note + a2, 4177 * (p4 / 100), k2, 200, 0.003, 0.017, 0.005, 30, 1, 2, note, 0, 1)

  a61:a = line:a(1, p6, 5833)
  a10:a = linen:a(a51, p7, p3, (p3 * 0.1))       // amp envelope
  a16:a = fof(a10, note + a2, 428 * (p4 / 100), k2, 200, 0.003, 0.017, 0.005, 10, 1, 2, note, 0, 1)
  a7 = (a11 + a12 + a13 + a14 + a15 + a16) * p9 / 10

  outs (a7 * 0.9) / 32768, (a7 * 0.6) / 32768
  grvbsig = grvbsig + (a7) * rvbgain
endin

// The Electric Priest ***Aaah
instr 2
  note:i = cpspch(p5)
  rvbgain:i = p8
  k2:k = linseg:k(0, p3 * 0.9, 0, p3 * 0.1, 1)   // octaviation coefficient
  a1:a = oscil:a(5, 0.12, 1)                     // Rubato for vibrato
  a3:a = linen:a(a1, (p3 - p3 * 0.02), p3, 0.2)  // delay for vibrato
  a2:a = oscil:a(a3, 4, 1)                       // vibrato
  a4:a = linen:a((p4 * 0.4), p6, p3, (p3 * 0.05)) // format env shape
  a5:a = linen:a(1250, p7, p3, (p3 * 0.15))      // amp envelope

  a21:a = oscil:a(2, 10, 1)
  a5 = linen:a(9998 + a21, p7, p3, (p3 * 0.1))   // amp envelope
  a11:a = fof(a5, note + a2 * 0.5, a4 + 1030 * (p4 / 100), k2, 200, 0.003, 0.017, 0.005, 10, 1, 2, note, 0, 1)

  a22:a = oscil:a(2, 2, 1)
  a6:a = linen:a(6843 + a22, p7, p3, (p3 * 0.1)) // amp envelope
  a12:a = fof(a6, note + a2 * 0.5, a4 + 1370 * (p4 / 100), k2, 200, 0.003, 0.017, 0.005, 20, 1, 2, note, 0, 1)

  a23:a = oscil:a(1, 12, 1)
  a7:a = linen:a(1845, p7, p3, (p3 * 0.1))       // amp envelope
  a13:a = fof(a7, note + a2 * 0.5, a4 + 3170 * (p4 / 100), k2, 200, 0.003, 0.017, 0.005, 20, 1, 2, note, 0, 1)

  a24:a = oscil:a(2, 5, 1)
  a8:a = linen:a(1726 + a24, p7, p3, (p3 * 0.1)) // amp envelope
  a14:a = fof(a8, note + a2 * 0.5, a4 + 3797 * (p4 / 100), k2, 200, 0.003, 0.017, 0.005, 30, 1, 2, note, 0, 1)

  a25:a = oscil:a(3, 4, 1)
  a9:a = linen:a(1250 + a25, p7, p3, (p3 * 0.1)) // amp envelope
  a15:a = fof(a5, note + a2 * 0.5, a4 + 4177 * (p4 / 100), k2, 200, 0.003, 0.017, 0.005, 30, 1, 2, note, 0, 1)

  a26:a = oscil:a(3, 6, 1)
  a10:a = linen:a(5833 + a26, p7, p3, (p3 * 0.1)) // amp envelope
  a16:a = fof(a10, note + a2 * 0.5, a4 + 428 * (p4 / 100), k2, 200, 0.003, 0.017, 0.005, 10, 1, 2, note, 0, 1)
  a7 = (a11 + a12 + a13 + a14 + a15 + a16) * p9 / 10
  outs (a7 * p6) / 32768, (a7 * (1 - p6)) / 32768
  grvbsig = grvbsig + (a7) * rvbgain
endin

// The Electric Priest ***" gliss "
instr 4
  note:i = cpspch(p5)
  rvbgain:i = p8
  k2:k = linseg:k(0, p3 * 0.9, 0, p3 * 0.1, 1)   // octaviation coefficient
  a1:a = oscil:a(7, 0.15, 1)                     // Rubato for vibrato
  a3:a = linen:a(a1, (p3 - p3 * 0.05), p3, 0.2)  // delay for vibrato
  a2:a = oscil:a(a3, 5, 1)                       // vibrato
  a5:a = linen:a(1250, p7, p3, (p3 * 0.1))       // amp envelope
  a90:a = oscil:a(30, 0.15625, 1)                // gliss: 1 cycle per 4 bars if 0.4sec =1 quarternote

  a21:a = line:a(456, p6, 1030)                  // p6: morph-time,0=instant aah
  a5 = linen:a(10000, p7, p3, (p3 * 0.1))        // amp envelope
  a11:a = fof(a5, note + a2 + a90, a21 * (p4 / 100), k2, 200, 0.003, 0.017, 0.005, 10, 1, 2, note, 0, 1)

  a31:a = line:a(4000, p6, 6845)
  a32:a = line:a(2471, p6, 1370)
  a6:a = linen:a(a31, p7, p3, (p3 * 0.1))        // amp envelope
  a12:a = fof(a6, note + a2 + a90, a32 * (p4 / 100), k2, 200, 0.003, 0.017, 0.005, 20, 1, 2, note, 0, 1)

  a41:a = line:a(2813, p6, 3170)
  a42:a = line:a(1650, p6, 1845)
  a7:a = linen:a(a42, p7, p3, (p3 * 0.1))        // amp envelope
  a13:a = fof(a7, note + a2 + a90, a41 * (p4 / 100), k2, 200, 0.003, 0.017, 0.005, 20, 1, 2, note, 0, 1)

  a71:a = line:a(1347, p6, 1726)                 // amp line
  a72:a = line:a(3839, p6, 3797)                 // form line
  a8:a = linen:a(a71, p7, p3, (p3 * 0.1))        // amp envelope
  a14:a = fof(a8, note + a2 + a90, a72 * (p4 / 100), k2, 200, 0.003, 0.017, 0.005, 30, 1, 2, note, 0, 1)

  a51:a = line:a(1, p6, 1250)
  a9:a = linen:a(a51, p7, p3, (p3 * 0.1))        // amp envelope
  a15:a = fof(a5, note + a2 + a90, 4177 * (p4 / 100), k2, 200, 0.003, 0.017, 0.005, 30, 1, 2, note, 0, 1)

  a61:a = line:a(1, p6, 5833)
  a10:a = linen:a(a51, p7, p3, (p3 * 0.1))       // amp envelope
  a16:a = fof(a10, note + a2 + a90, 428 * (p4 / 100), k2, 200, 0.003, 0.017, 0.005, 10, 1, 2, note, 0, 1)
  a7 = (a11 + a12 + a13 + a14 + a15 + a16) * p9 / 10

  outs (a7 * 0.9) / 32768, (a7 * 0.6) / 32768
  grvbsig = grvbsig + (a7) * rvbgain
endin

// ||||||||||||||||| ;||-Sonar Noise-|| ;|||||||||||||||||
instr 5
  rvbgain:i = p7
  i1:i = cpspch(p4)
  k1:k = expseg:k(0.0001, 0.01, p5, p3 - 0.01, 0.0001)
  a1:a = rand:a(k1)
  a2:a = reson(a1, i1, i1 / 25, 1)
  a3:a = balance(a2, a1)
  a1 = a3 * p6
  a2 = a3 * (1 - p6)
  outs a1 / 32768, a2 / 32768
  grvbsig = grvbsig + (a1 + a2) * rvbgain
endin

// Soft OSCIL/fof instrument, p3:dur p4:amp p5:pitch p6:reverb p7:att p8:rel p9:bal
instr 3
  rvbgain:i = p6
  note:i = cpspch(p5)
  ibalance:i = p9
  k1:k = oscil:k(300, 0.2, 1)
  k2:k = oscil:k(200, 0.5, 1)
  k3:k = oscil:k(400, 0.05, 1)                   // res sweep

  a1:a = oscil:a(p4 * 0.30, note * 0.998, 4)
  a2:a = oscil:a(p4 * 0.30, note * 1.002, 4)
  a3:a = oscil:a(p4 * 0.20, note * 1.000, 5)
  a4:a = fof(p4 * 0.20 + k2, note, 600, 0, 40, 0.003, 0.02, 0.007, 10, 1, 2, p3)

  mix:a = a1 + a2 + a3 + a4
  a6:a = butterlp(mix, k1 + 1000, 50)            // input, freq, Q
  a7:a = butterlp(a6, k1 + 1000, 50)
  a8:a = butterhp(a7, 600)
  a9:a = reson(a8, k3 + 2000, 50)
  a10:a = butterhp(a9 * 0.2 + a8 * 1, 150)
  a11:a = butterlp(a10, 9000)
  env:a = linen:a(a11, p7, p3, p8)
  outs (env * ibalance) / 32768, (env * (1 - ibalance)) / 32768
  grvbsig = grvbsig + (env) * rvbgain
endin

// Bass OSCIL/FM instrument, p3:dur p4:amp p5:pitch p6:reverb p7:att p8:rel p9:bal
instr 10
  rvbgain:i = p6
  note:i = cpspch(p5)
  ibalance:i = p9
  k1:k = line:k(2500, p3 * 0.8, 1500)
  k3:k = line:k(6000, p3 * 0.5, 500)             // res sweep
  k2:k = linen:k(k3, 0.08, p3 * 0.5, 0.5)

  a1:a = oscil:a(p4 * 0.40, note * 0.998 - 0.12, 06)
  a2:a = oscil:a(p4 * 0.40, note * 1.002 - 0.12, 03)
  a3:a = oscil:a(p4 * 0.40, note * 1.002 - 0.12, 06)
  a4:a = oscil:a(p4 * 0.70, note - 0.24, 03)

  mix:a = a1 + a2 + a3 + a4
  a6:a = butterlp(mix, k2, 20)                   // input, freq, Q
  a8:a = butterlp((a6), k2, 20)
  a9:a = butterhp(a8, 65)
  a10:a = butterhp(a9, 65)
  a11:a = butterlp(a10, 1000)
  env:a = linen:a(a11, p7, p3, p8)
  outs (env * ibalance) / 32768, (env * (1 - ibalance)) / 32768
  grvbsig = grvbsig + (env) * rvbgain
endin

// '''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''
// Pan Noise
// '''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''
instr 21
  rvbgain:i = p6
  i1:i = octpch(p5)                              // center pitch, to be modified
  k1:k = randh:k(10, 10, 0.5)                    // 10 time/sec by random displacements up to 1 octave
  a1:a = oscil:a(p7, cpsoct(i1 + k1), 10)
  a2:a = reson(a1, 1000, 50)
  a3:a = butterlp(a2 * 0.4 + a1, 2500)
  a4:a = butterlp(a3, 2500)
  a5:a = butterhp(a4, 950)
  a6:a = butterhp(a5, 950)
  env:a = linen:a(a6, p3 * 0.2, p3, p3 * 2)
  a7:a = oscil:a(1, 0.4, 03)
  outs (env * a7) / 32768, (env * (1 - a7)) / 32768
  grvbsig = grvbsig + a1 * rvbgain
endin

// '''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''
// Hi-Hat Noise
// '''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''
instr 22
  rvbgain:i = p6
  ibalance:i = p4
  k1:k = expon:k(10000, 0.1, 2500)
  a0:a = expon:a(p7 + 150, 0.1, 10)
  a1:a = rand:a(a0)
  a3:a = butterlp(a1, k1)
  a4:a = butterlp(a3, k1)
  a5:a = butterhp(a4, 3500)
  a6:a = butterhp(a5, 3500)
  a8:a = linen:a((a6 + a1), 0, p3, 0.05)

  outs (a8 * ibalance) / 32768, (a8 * (1 - ibalance)) / 32768
  grvbsig = grvbsig + a1 * rvbgain
endin

// '''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''

// metal
instr 23
  rvbgain:i = p6
  ibalance:i = p4
  i1:i = octpch(p5)                              // center pitch, to be modified

  a1:a = fmmetal(31129.60 * p7, p5, 1, 1.2, 0.2, 5.5, 1, 5, 5, 1, 1)
  a8:a = linen:a(a1, 0.01, p3, p3 * 0.3)

  outs (a8 * ibalance) / 32768, (a8 * (1 - ibalance)) / 32768
  grvbsig = grvbsig + a1 * rvbgain
endin

// Kick Drum
instr 25
  rvbgain:i = p4

  k1:k = expon:k(120, 0.2, 50)
  k2:k = expon:k(500, 0.4, 200)
  a1:a = oscil:a(p5, k1, 03)                     // Sine wave
  a2:a = reson(a1, k2, 50)
  a3:a = butterlp(a2 + a1, k1, 20)
  a4:a = butterlp(a3, k1, 20)
  a5:a = butterlp(a4, 2500, 50)
  a6:a = butterhp(a5, 50)
  a7:a = butterhp(a6, 50)
  a8:a = linen:a(a7, 0.01, p3, 0.2)

  outs a8 / 32768, a8 / 32768
  grvbsig = grvbsig + a1 * rvbgain
endin

// Global Reverb
instr 99
  rvbtime:i = p4
  sig:a = reverb(grvbsig, rvbtime)
  outs sig / 32768, sig / 32768
  grvbsig = 0
endin
</CsInstruments>
<CsScore>
//strt dur rvrb time
i 99   0   36   2.5

// The Electric Priest ***" Talking "
//    strt  dur  form pitch p6;formant attack p7; Amp attack P8;reverb p9: amp
i 1 25.6 3.2 70 7.00 6   3.5 .1 6
i 1 +    .4  .  7.00 20  .1  .  .
i 1 +    .   .  7.00 .3  .1  .  .
i 1 +    .   .  7.02 20  .1  .  .
i 1 +    .   .  7.03 .6  .1  .  .
i 1 +    .   .  7.03 20  .1  .  .
i 1 +    1.6 .  7.05 2   .8  .  .
i 1 +    3.2 .  7.03 200 .4  .  .

//    strt  dur  form pitch p6: Pan           p7; Amp attack P8;reverb p9: amp
i 1 35.6 .8  . 7.08 11 .2  .0 0
i 1 +    4.0 . 7.08 11 1.8 .2 2

// 13,5 bar
// ends at 47,2

// 70,8
//    strt  dur  form pitch p6: Pan           p7; Amp attack P8;reverb p9: amp

// 14bar

//    strt  dur  form pitch p6: Pan           p7; Amp attack P8;reverb p9: amp

// The Electric Priest ***Aaah

//    strt  dur  form pitch p6: Pan p7; Amp attack  P8;reverb   p9: amp
i 2 4.8  4.8 70 6.03 0 4 .13 1.3
i 2 11.2 4.8 70 6.00 1 3 .   .

// The Electric Priest ***" gliss "
//    strt  dur  form pitch p6;formant attack p7; Amp attack P8;reverb p9: amp

// Bass OSCIL/FM instrument
//  strt p3:dur p4:amp p5:pitch      p6:reverb  p7:att  p8:rel  p9:bal

i 10 12.8 .4     9500 5.00 .01 .02 .01 .5
i 10 +    .      .    5.00 .   .   .   .
i 10 +    .26667 .    5.01 .   .   .   .
i 10 +    .26667 .    .    .   .   .   .
i 10 +    .26667 .    .    .   .   .   .

i 10 + .4 . 5.00 . . . .
i 10 + .  . .    . . . .
i 10 + .  . .    . . . .
i 10 + .2 . 6.00 . . . .
i 10 + .2 . .    . . . .

i 10 + .4     . 5.00 . .02 .01 .5
i 10 + .      . .    . .   .   .
i 10 + .26667 . 5.01 . .   .   .
i 10 + .26667 . .    . .   .   .
i 10 + .26667 . .    . .   .   .

i 10 + .4 . 5.00 . . . .
i 10 + .  . .    . . . .
i 10 + .  . .    . . . .
i 10 + .  . 5.10 . . . .

// 4

i 10 + .4     . 6.00 . .02 .01 .5
i 10 + .      . 5.00 . .   .   .
i 10 + .26667 . 5.01 . .   .   .
i 10 + .26667 . .    . .   .   .
i 10 + .26667 . .    . .   .   .

i 10 + .4 . 5.00 . . . .
i 10 + .  . .    . . . .
i 10 + .  . .    . . . .
i 10 + .2 . 6.00 . . . .
i 10 + .2 . .    . . . .

i 10 + .4     . 5.00 . .02 .01 .5
i 10 + .      . .    . .   .   .
i 10 + .26667 . 5.01 . .   .   .
i 10 + .26667 . .    . .   .   .
i 10 + .26667 . .    . .   .   .

i 10 + .4 . 5.00 . . . .
i 10 + .  . .    . . . .
i 10 + .  . .    . . . .
i 10 + .  . 5.10 . . . .

// 8

i 10 + .4     . 6.00 . .02 .01 .5
i 10 + .      . 5.00 . .   .   .
i 10 + .26667 . 5.01 . .   .   .
i 10 + .26667 . .    . .   .   .
i 10 + .26667 . .    . .   .   .

i 10 + .4 . 5.00 . . . .
i 10 + .  . .    . . . .
i 10 + .  . .    . . . .
i 10 + .2 . 6.00 . . . .
i 10 + .2 . .    . . . .

i 10 + .4     . 5.00 . .02 .01 .5
i 10 + .      . .    . .   .   .
i 10 + .26667 . 5.01 . .   .   .
i 10 + .26667 . .    . .   .   .
i 10 + .26667 . .    . .   .   .

i 10 + .4 . 5.00 . . . .
i 10 + .  . .    . . . .
i 10 + .  . .    . . . .
i 10 + .  . 5.10 . . . .

// 12

i 10 + .4     . 6.00 . .02 .01 .5
i 10 + .      . 5.00 . .   .   .
i 10 + .26667 . 5.01 . .   .   .
i 10 + .26667 . .    . .   .   .
i 10 + .26667 . .    . .   .   .

i 10 + .4 . 5.00 . . . .
i 10 + .  . .    . . . .
i 10 + .  . .    . . . .
i 10 + .2 . 6.00 . . . .
i 10 + .2 . .    . . . .

i 10 + .4     . 5.00 . .02 .01 .5
i 10 + .      . .    . .   .   .
i 10 + .26667 . 5.01 . .   .   .
i 10 + .26667 . .    . .   .   .
i 10 + .26667 . .    . .   .   .

i 10 + .4 . 5.00 . . . .
i 10 + .  . .    . . . .
i 10 + .  . .    . . . .
i 10 + .  . 5.10 . . . .

// 16

i 10 + .4     9500 5.00 .01 .02 .01 .5
i 10 + .      .    5.00 .   .   .   .
i 10 + .26667 .    5.01 .   .   .   .
i 10 + .26667 .    .    .   .   .   .

// 20

// 24

// 28

// 30 Bar= 48 sec. section end at: 60,8

// 4

// 8

// 12

// 14
// ends at 83.2

// 8

// 16

// 8

// 8

// Soft OSCIL/fof instrument, PAD
//  strt p3:dur p4:amp p5:pitch p6:reverb p7:att p8:rel p9:bal
i 3 0    40     3200   7.00     .1        4      2      .1
i 3 0    40     .      7.03     .1        .      .      .9
i 3 0    40     .      7.07     .1        .      .      .5
i 3 0    40     .      7.10     .1        .      .      .2

// High seq blipp
//  strt p3:dur p4:amp p5:pitch      p6:reverb  p7:att  p8:rel  p9:bal

// Glissando

// ends at 83.2

// 8

// 16

// 8

// 8

// 1 bar=1,6 sec

// end

// 14

// PAN BLIPP

// 1

// 2

// 3

// 4

// 5

// 6

// 7

// 8bar = 12.8 sec section ends at 60.8

// 1

// 2

// 3

// 4

// 5

// 6

// 7

// Pan noise
//   strt dur  pan pitch rev amp
i 21 0    25.6 .5  8.00  .01 100

// Hi-Hat noise
//   strt dur pan pitch rev amp
i 22 19.2 .2  .5  6.00  .01 50
i 22 +    .   .   .     .   200
i 22 +    .   .   .     .   50
i 22 +    .   .   .     .   200
i 22 +    .   .   .     .   50
i 22 +    .   .   .     .   200
i 22 +    .   .   .     .   50
i 22 +    .   .   .     .   200

i 22 + . .8 . . 50
i 22 + . <  . . 200
i 22 + . <  . . 50
i 22 + . <  . . 200
i 22 + . <  . . 50
i 22 + . <  . . 200
i 22 + . <  . . 50
i 22 + . .2 . . 200

i 22 + . .5 . . 50
i 22 + . .  . . 200
i 22 + . .  . . 50
i 22 + . .  . . 200
i 22 + . .  . . 50
i 22 + . .  . . 200
i 22 + . .  . . 50
i 22 + . .  . . 200

i 22 + . .8 . . 50
i 22 + . <  . . 200
i 22 + . <  . . 50
i 22 + . <  . . 200
i 22 + . <  . . 50
i 22 + . <  . . 200
i 22 + . <  . . 50
i 22 + . .2 . . 200
// 4

i 22 + . .5 . . 50
i 22 + . .  . . 200
i 22 + . .  . . 50
i 22 + . .  . . 200
i 22 + . .  . . 50
i 22 + . .  . . 200
i 22 + . .  . . 50
i 22 + . .  . . 200

i 22 + . .8 . . 50
i 22 + . <  . . 200
i 22 + . <  . . 50
i 22 + . <  . . 200
i 22 + . <  . . 50
i 22 + . <  . . 200
i 22 + . <  . . 50
i 22 + . .2 . . 200

// 6

i 22 + . .5 . . 50
i 22 + . .  . . 200
i 22 + . .  . . 50
i 22 + . .  . . 200
i 22 + . .  . . 50
i 22 + . .  . . 200
i 22 + . .  . . 50
i 22 + . .  . . 200

i 22 + . .8 . . 50
i 22 + . <  . . 200
i 22 + . <  . . 50
i 22 + . <  . . 200
i 22 + . <  . . 50
i 22 + . <  . . 200
i 22 + . <  . . 50
i 22 + . .2 . . 200

// 8

i 22 + . .5 . . 50
i 22 + . .  . . 200
i 22 + . .  . . 50
i 22 + . .  . . 200
i 22 + . .  . . 50
i 22 + . .  . . 200
i 22 + . .  . . 50
i 22 + . .  . . 200

i 22 + . .8 . . 50
i 22 + . <  . . 200
i 22 + . <  . . 50
i 22 + . <  . . 200
i 22 + . <  . . 50
i 22 + . <  . . 200
i 22 + . <  . . 50
i 22 + . .2 . . 200

// 10

i 22 + . .5 . . 50
i 22 + . .  . . 200
i 22 + . .  . . 50
i 22 + . .  . . 200
i 22 + . .  . . 50
i 22 + . .  . . 200
i 22 + . .  . . 50
i 22 + . .  . . 200

i 22 + . .8 . . 50
i 22 + . <  . . 200
i 22 + . <  . . 50
i 22 + . <  . . 200
i 22 + . <  . . 50
i 22 + . <  . . 200
i 22 + . <  . . 50
i 22 + . .2 . . 200

// 12

i 22 + . .5 . . 50
i 22 + . .  . . 200
i 22 + . .  . . 50
i 22 + . .  . . 200
i 22 + . .  . . 50
i 22 + . .  . . 200

// 14

// 16

// 18
// Ends at 48

// 2

// 4

// 6

// 8
// ends at 60.8

:-------------

// 2

// 4

// 6

// 8

// 10

// 12

// 14

// Ends at 83,2

// 8

// 16

// 24

// 32

// METAL noise
//   strt dur pan pitch rev amp
i 23 0    1.6 .5  8.00  .05 .0

// Sonar noise
// strt dur note amp chnlamp rvrb

// Kick Drum
//      strt dur  rev  amp

// 8

// 16

// 24

// 32

e
</CsScore>
</CsoundSynthesizer>
