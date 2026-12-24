<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// mikelson-chorus-modern.csd: Chorus Moved by Lorenz
// Hans Mikelson. From The Csound Catalog: Mikelson Collection. Modern (Csound 7) style.

sr = 44100
ksmps = 2
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 8192, 10, 1)
Tab2@global:i = ftgen(2, 0, 8192, 7, -1, 4096, 1, 4096, -1)
Tab4@global:i = ftgen(4, 0, 8192, 7, 0, 4096, 1, 4096, 0)

// chorus effects

zakinit 30, 30

// pluck physical model
instr 2

  amp:i = p4                         // amplitude
  fqc:i = cpspch(p5)                 // convert to frequency
  tab1:i = p6                        // initial table
  meth:i = p7                        // decay method
  ioutch:i = p8                      // output channel

  plk:a = pluck(amp, fqc, fqc, tab1, meth) // pluck waveguide model
  zawm plk, ioutch                   // write to output
endin

// LFO
instr 7
  amp:i = p4
  fqc:i = p5
  tab1:i = p6
  phase:i = p7
  offset:i = p8
  iout:i = p9

  koscil:k = oscil:k(amp, fqc, tab1, phase) // table oscillator
  kout:k = koscil + offset

  zkw kout, iout                     // send to output channel

endin

// lorenz attractor
instr 8

  amp:i = p4 / 40
  kx:k init p5
  ky:k init p6
  kz:k init p7
  is:i = p8
  ir:i = p9
  ib:i = p10
  ih:i = p11 / 10000
  ioutch:i = p12
  offset:i = p13

  xnew:k = kx + ih * is * (ky - kx)
  ynew:k = ky + ih * (-kx * kz + ir * kx - ky)
  znew:k = kz + ih * (kx * ky - ib * kz)

  kx = xnew
  ky = ynew
  kz = znew

  printk 0.5, kx
  printk 0.5, ky
  printk 0.5, kz

  zkw kx * amp + offset, ioutch
endin

// chorus
instr 35

  mixch:i = p4                       // mix of chorused signal
  mix:i = 1 - mixch                  // mix of direct signal
  zin:i = p5                         // input channel
  zout:i = p6                        // output channel
  kin:i = p7                         // input k channel

  sig:a = zar(zin)                   // read input channel
  insig:k = zkr(kin)                 // read k input

  del1:a = vdelay(sig, insig, 100)   // variable delay tap
  aout:a = del1 * mixch + sig * mix  // mix direct and chorused signals

  // aout     =        kinsig*500
  zaw aout, zout                     // write to output channel

endin

// mixer section
instr 100

  sig1:a = zar(p4)                   // read input channel 1
  gl1:i = p5 * sqrt(p6)              // left gain
  gr1:i = p5 * sqrt(1 - p6)          // right gain

  dclick:k = linseg:k(0, 0.001, 1, p3 - 0.002, 1, 0.001, 0) // declick

  sigl:a = sig1 * gl1                // scale and sum
  sigr:a = sig1 * gr1

  outs dclick * sigl, dclick * sigr  // output stereo pair

endin

// clear audio & control channels
instr 110

  zacl 0, 30                         // clear audio channels 0 to 30
  zkcl 0, 30                         // clear control channels 0 to 30

endin
</CsInstruments>
<CsScore>
// WAVEFORMS
// SINE WAVE
// TRIANGLE WAVE
// TRIANGLE WAVE

// PLUCK
//  Sta Dur Amp  Fqc  Func Meth OutCh
i 2 0.0 1.6 .488 7.00 0    1    1
i 2 0.2 1.4 .366 7.05 .    .    .
i 2 0.4 1.2 .317 8.00 .    .    .
i 2 0.6 1.0 .366 8.05 .    .    .
i 2 0.8 0.8 .488 7.00 .    .    .
i 2 1.0 0.6 .366 7.05 .    .    .
i 2 1.2 0.4 .317 8.00 .    .    .
i 2 1.4 0.2 .366 8.05 .    .    .
i 2 1.6 1.6 .488 7.00 0    1    1
i 2 1.8 1.4 .366 7.07 .    .    .
i 2 2.0 1.2 .317 8.03 .    .    .
i 2 2.2 1.0 .366 8.00 .    .    .
i 2 2.4 0.8 .488 7.05 .    .    .
i 2 2.6 0.6 .366 7.05 .    .    .
i 2 2.8 0.4 .317 8.07 .    .    .
i 2 3.0 0.2 .366 8.00 .    .    .
i 2 3.2 1.6 .488 7.00 0    1    1
i 2 3.4 1.4 .366 7.05 .    .    .
i 2 3.6 1.2 .317 8.00 .    .    .
i 2 3.8 1.0 .366 8.05 .    .    .
i 2 4.0 0.8 .488 7.00 .    .    .
i 2 4.2 0.6 .366 7.05 .    .    .
i 2 4.4 0.4 .317 8.00 .    .    .
i 2 4.6 0.2 .366 8.05 .    .    .
i 2 4.8 1.6 .488 7.07 0    1    1
i 2 5.0 1.4 .366 7.03 .    .    .
i 2 5.2 1.2 .317 8.05 .    .    .
i 2 5.4 1.0 .366 7.00 .    .    .
i 2 5.6 0.8 .488 7.05 .    .    .
i 2 5.8 0.6 .366 7.03 .    .    .
i 2 6.0 0.4 .317 7.10 .    .    .
i 2 6.2 0.2 .366 8.00 .    .    .

// LFO
//    Sta  Dur  Amp  Fqc  Table  Phase  Offset  OutKCh
// I7  0    1.6  3    .6   1      0      25      1
// I7  0    1.6  3    .6   1      .25    26      2

// LORENZ OSCILLATOR
//  Sta Dur Amp X    Y     Z    S  R  B     h(rate) OutKCh Offset
i 8 0   6.4 2.5 7.8  1.1   33.4 10 28 2.667 .5      1      25
i 8 0   6.4 2.5 14.1 20.7  26.6 10 28 2.667 .5      2      26
i 8 0   6.4 2.5 14.0 20.2  26.4 10 28 2.667 .5      3      26
i 8 0   6.4 2.5 -6.3 -12.4 8.2  10 28 2.667 .5      4      26

// CHORUS
//   Sta Dur Mix InCh OutCh InKCh
i 35 0   6.4 .5  1    2     1
i 35 0   6.4 .5  1    3     2
i 35 0   6.4 1   2    4     3
i 35 0   6.4 1   3    5     4

// MIXER
//    Sta Dur Ch Gain Pan
i 100 0   6.4 2  1    1
i 100 0   6.4 3  1    0
i 100 0   6.4 4  1    1
i 100 0   6.4 4  1    0

i 110 0 6.4
</CsScore>
</CsoundSynthesizer>
