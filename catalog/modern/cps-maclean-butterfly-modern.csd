<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// cps-maclean-butterfly-modern.csd: Butterfly
// Stephen MacLean. From The Csound Catalog: Compositions in Csound. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 2048, 10, 1)  // Sine
Tab2@global:i = ftgen(2, 0, 2048, 10, 1, 0.5, 0.3, 0.25, 0.2, 0.167, 0.14, 0.125, .111)  // Sawtooth
Tab3@global:i = ftgen(3, 0, 2048, 10, 1, 0, 0.3, 0, 0.2, 0, 0.14, 0, .111)  // Square
Tab4@global:i = ftgen(4, 0, 2048, 10, 1, 1, 1, 1, 0.7, 0.5, 0.3, 0.1)  // Pulse

// Butterfly orc  S. MacLean

grvbsig@global:a init 0

instr 7
  ifunc1:i = p11                                 // initial waveform
  ifunc2:i = p12                                 // crossfade waveform

  fad1:i = p3 * p13                              // calculate initial fade (% of dur)
  fad2:i = p3 - fad1                             // calculate remaining duration

  rel:i = 0.01                                   // set vibrato release time
  del1:i = p3 * p10                              // calculate initial delay (% of dur)
  sus:i = p3 - (del1 + rel)                      // calculate remaining duration

  amp:i = ampdb(p4)
  iscale:i = amp * 0.166                         // p4=amp
  note:i = cpspch(p5)                            // p5=freq
  ibalance:i = p14                               // p14 panning: 1=left 5=center 0=right
  rvbgain:i = p15                                // p15=rev send

  k3:k = linseg:k(0, del1, p9, sus, p9, rel, 0)  // p6=attack time
  k2:k = oscil:k(k3, p8, 3)                      // p7=release time
  k1:k = linen:k(iscale, p6, p3, p7)             // p8=vib rate
  a6:a = oscil:a(k1, note * 1.151 + k2, ifunc2)  // p9=vib depth
  a5:a = oscil:a(k1, note * 1.153 + k2, ifunc2)  // p10=vib delay (0-1)
  a4:a = oscil:a(k1, note * 1.150 + k2, ifunc2)  // p11=initial wave
  a3:a = oscil:a(k1, note * 1.003 + k2, ifunc1)  // p12=cross wave
  a2:a = oscil:a(k1, note * 1.001 + k2, ifunc1)  // p13=fade time
  a1:a = oscil:a(k1, note * 1.000 + k2, ifunc1)

  fade:k = linseg:k(1, fad1, 0, fad2, 1)
  afunc1:a = fade * (a1 + a2 + a3)
  afunc2:a = (1 - fade) * (a4 + a5 + a6)

  outs (afunc1 + afunc2 * ibalance) / 15604, (afunc1 + afunc2 * (1 - ibalance)) / 15604
  grvbsig = grvbsig + afunc1 + afunc2 + rvbgain
endin

instr 8
  ifunc1:i = p11                                 // initial waveform
  ifunc2:i = p12                                 // crossfade waveform

  fad1:i = p3 * p13                              // calculate initial fade (% of dur)
  fad2:i = p3 - fad1                             // calculate remaining duration

  rel:i = 0.01                                   // set vibrato release time
  del1:i = p3 * p10                              // calculate initial delay (% of dur)
  sus:i = p3 - (del1 + rel)                      // calculate remaining duration

  amp:i = ampdb(p4)
  iscale:i = amp * 0.166                         // p4=amp
  note:i = cpspch(p5)                            // p5=freq
  ibalance:i = p14                               // p14=panning: 1=left 5=center 0=right
  rvbgain:i = p15                                // p15=rev send

  k3:k = linseg:k(0, del1, p9, sus, p9, rel, 0)  // p6=attack time
  k2:k = oscil:k(k3, p8, 3)                      // p7=release time
  k1:k = linen:k(iscale, p6, p3, p7)             // p8=vib rate
  a6:a = oscil:a(k1, note * 0.151 + k2, ifunc2)  // p9=vib depth
  a5:a = oscil:a(k1, note * 0.153 + k2, ifunc2)  // p10=vib delay (0-1)
  a4:a = oscil:a(k1, note * 0.150 + k2, ifunc2)  // p11=initial wave
  a3:a = oscil:a(k1, note * 1.003 + k2, ifunc1)  // p12=cross wave
  a2:a = oscil:a(k1, note * 1.001 + k2, ifunc1)  // p13=fade time
  a1:a = oscil:a(k1, note * 1.000 + k2, ifunc1)

  fade:k = linseg:k(1, fad1, 0, fad2, 1)
  afunc1:a = fade * (a1 + a2 + a3)
  afunc2:a = (1 - fade) * (a4 + a5 + a6)

  outs (afunc1 + afunc2 * ibalance) / 15604, (afunc1 + afunc2 * (1 - ibalance)) / 15604
  grvbsig = grvbsig + afunc1 + afunc2 + rvbgain
endin

instr 9
  ifunc1:i = p11                                 // initial waveform
  ifunc2:i = p12                                 // crossfade waveform

  fad1:i = p3 * p13                              // calculate initial fade (% of dur)
  fad2:i = p3 - fad1                             // calculate remaining duration

  rel:i = 0.01                                   // set vibrato release time
  del1:i = p3 * p10                              // calculate initial delay (% of dur)
  sus:i = p3 - (del1 + rel)                      // calculate remaining duration

  amp:i = ampdb(p4)
  iscale:i = amp * 0.166                         // p4=amp
  note:i = cpspch(p5)                            // p5=freq
  ibalance:i = p14                               // p14 panning: 1=left 5=center 0=right
  rvbgain:i = p15                                // p15=rev send

  k3:k = linseg:k(0, del1, p9, sus, p9, rel, 0)  // p6=attack time
  k2:k = oscil:k(k3, p8, 3)                      // p7=release time
  k1:k = linen:k(iscale, p6, p3, p7)             // p8=vib rate
  a6:a = oscil:a(k1, note * 1.151 + k2, ifunc2)  // p9=vib depth
  a5:a = oscil:a(k1, note * 1.153 + k2, ifunc2)  // p10=vib delay (0-1)
  a4:a = oscil:a(k1, note * 1.150 + k2, ifunc2)  // p11=initial wave
  a3:a = oscil:a(k1, note * 1.003 + k2, ifunc1)  // p12=cross wave
  a2:a = oscil:a(k1, note * 1.001 + k2, ifunc1)  // p13=fade time
  a1:a = oscil:a(k1, note * 1.000 + k2, ifunc1)

  fade:k = linseg:k(1, fad1, 0, fad2, 1)
  afunc1:a = fade * (a1 + a2 + a3)
  afunc2:a = (1 - fade) * (a4 + a5 + a6)

  outs (afunc1 + afunc2 * ibalance) / 15604, (afunc1 + afunc2 * (1 - ibalance)) / 15604
  grvbsig = grvbsig + afunc1 + afunc2 + rvbgain
endin

instr 10
  ifunc1:i = p11                                 // initial waveform
  ifunc2:i = p12                                 // crossfade waveform

  fad1:i = p3 * p13                              // calculate initial fade (% of dur)
  fad2:i = p3 - fad1                             // calculate remaining duration

  rel:i = 0.01                                   // set vibrato release time
  del1:i = p3 * p10                              // calculate initial delay (% of dur)
  sus:i = p3 - (del1 + rel)                      // calculate remaining duration

  amp:i = ampdb(p4)
  iscale:i = amp * 0.166                         // p4=amp
  note:i = cpspch(p5)                            // p5=freq
  ibalance:i = p14                               // p14 panning: 1=left 5=center 0=right
  rvbgain:i = p15                                // p15=rev send

  k3:k = linseg:k(0, del1, p9, sus, p9, rel, 0)  // p6=attack time
  k2:k = oscil:k(k3, p8, 3)                      // p7=release time
  k1:k = linen:k(iscale, p6, p3, p7)             // p8=vib rate
  a6:a = oscil:a(k1, note * 1.551 + k2, ifunc2)  // p9=vib depth
  a5:a = oscil:a(k1, note * 1.553 + k2, ifunc2)  // p10=vib delay (0-1)
  a4:a = oscil:a(k1, note * 1.550 + k2, ifunc2)  // p11=initial wave
  a3:a = oscil:a(k1, note * 1.003 + k2, ifunc1)  // p12=cross wave
  a2:a = oscil:a(k1, note * 1.001 + k2, ifunc1)  // p13=fade time
  a1:a = oscil:a(k1, note * 1.000 + k2, ifunc1)

  fade:k = linseg:k(1, fad1, 0, fad2, 1)
  afunc1:a = fade * (a1 + a2 + a3)
  afunc2:a = (1 - fade) * (a4 + a5 + a6)

  outs (afunc1 + afunc2 * ibalance) / 15604, (afunc1 + afunc2 * (1 - ibalance)) / 15604
  grvbsig = grvbsig + afunc1 + afunc2 + rvbgain
endin

instr 99                                         // global reverb
  rvbtime:i = p4                                 // p16=rev time
  sig:a = reverb(grvbsig, rvbtime)               // put global signal into reverb
  outs sig / 15604, sig / 15604
  grvbsig = 0
endin
</CsInstruments>
<CsScore>
//  Butterfly sco  S. MacLean

// i99  0    110   1.5

// in st    dur  amp  frq       atk  rel  vbrt vbdp vbdl stw  ndw  crstm  bal  revsend

i 9  0 16 66 7.10 .9 .9 .01 2 .9 1 1 .8 1 0
i 10 0 16 66 8.00 .9 .9 .02 2 1  1 1 .4 0 0

s

i 7 0    7  76 8.07 .99 .99 .5 14 .5 1 1 .2 1  .01
i 7 6    6  80 8.09 .6  .9  2  20 .9 1 1 .1 0  .01
i 7 12   18 80 8.11 .5  .1  4  24 .2 1 1 .3 .5 .01
i 7 29.9 10 80 9.00 .9  .9  6  32 .5 1 1 .2 .5 .01

s

i 9 0 .2 40 8.00 .01 .01 8 5 .01 2 3 .2 .5 0
i 9 + .  <  8.02 .   .   . . .   . . .  .  .
i 9 + .  <  8.02 .   .   . . .   . . .  .  .
i 9 + .  <  8.02 .   .   . . .   . . .  .  .
i 9 + .  <  8.02 .   .   . . .   . . .  .  .
i 9 + .  <  8.02 .   .   . . .   . . .  .  .
i 9 + .  <  8.02 .   .   . . .   . . .  .  .
i 9 + .  <  8.02 .   .   . . .   . . .  .  .
i 9 + .  <  8.02 .   .   . . .   . . .  .  .
i 9 + .  <  8.02 .   .   . . .   . . .  .  .
i 9 . .  90 8.04 .   .   . . .   . . .  .  .

s

i 8 0    7  76 8.07 .99 .99 .5 14 .5 3 3 .2 0  .01
i 8 6    6  78 8.09 .6  .9  2  20 .9 3 3 .1 1  .01
i 8 12   18 78 8.11 .5  .1  4  24 .2 3 1 .3 .5 .01
i 8 29.9 8  78 9.00 .9  .9  6  32 .5 3 1 .2 .5 .01
i 8 7.9  8  78 9.00 .9  .9  3  24 .5 1 3 .7 .5 .01

s

i 9  0     .4 70 8.00 .1 .9 8   0  .01 1 4 .9 .5 0
i 10 .21   .4 70 8.02 .1 .9 8   0  .01 1 4 .9 .5 0
i 7  .42   .4 72 8.00 .4 .9 8   0  .01 1 4 .9 .5 0
i 8  .63   .4 92 8.02 .4 .9 8   0  .01 1 4 .9 .5 0
i 9  .84   .4 74 8.00 .8 .9 8   0  .01 1 4 .9 .5 0
i 10 1.05  .4 76 8.02 .8 .9 8   0  .01 1 4 .9 .5 0
i 7  1.26  .4 78 8.00 .6 .9 8   0  .01 1 4 .9 .5 0
i 8  1.47  .4 90 8.02 .6 .9 8   0  .01 1 4 .9 .5 0
i 9  1.68  .4 72 8.00 .2 .9 8   0  .01 1 4 .9 .5 0
i 10 1.89  .4 72 8.02 .2 .9 8   0  .01 1 4 .9 .5 0
i 7  2.10  .4 71 8.00 .1 .9 8   0  .01 1 4 .9 .5 0
i 8  2.31  .4 80 8.02 .1 .9 8   0  .01 1 4 .9 .5 0
i 9  2.52  .4 70 8.00 .4 .9 8   0  .01 1 4 .9 .5 0
i 10 2.73  .4 70 8.02 .4 .9 8   0  .01 1 4 .9 .5 0
i 7  2.94  .4 68 8.00 .6 .9 8   0  .01 1 4 .9 .5 0
i 8  3.15  .4 76 8.02 .6 .9 8   0  .01 1 4 .9 .5 0
i 9  3.36  .4 64 8.00 .8 .9 8   0  .01 1 4 .9 .5 0
i 10 3.57  .4 62 8.02 .8 .9 8   0  .01 1 4 .9 .5 0
i 7  3.78  16 64 8.02 .9 .9 2   25 .8  2 4 .4 .5 0
i 8  3.78  16 64 8.04 .9 .9 2   25 .4  2 4 .8 .5 0
i 9  19.00 16 66 8.00 .9 .9 .4  28 .6  2 1 .8 1  0
i 10 19.00 16 66 8.02 .9 .9 .9  24 1   2 3 .4 0  0
i 9  34.50 16 68 7.11 .9 .9 .1  8  .9  2 1 .8 0  0
i 10 34.50 16 68 8.01 .9 .9 .2  4  1   1 3 .4 1  0
i 9  49.00 16 66 7.10 .9 .9 .01 2  .9  1 1 .8 1  0
i 10 49.00 16 66 8.00 .9 .9 .02 2  1   1 1 .4 0  0
</CsScore>
</CsoundSynthesizer>
