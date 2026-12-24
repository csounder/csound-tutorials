<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// mikelson-comborg-modern.csd: Combo Organ of 1960
// Hans Mikelson. From The Csound Catalog: Mikelson Collection. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 16384, 10, 1)  // Sine

zakinit 30, 30

// low frequency oscillator
instr 1

  amp:i = p4
  ilfo:i = p5
  wave:i = p6
  ioutch:i = p7

  klfo:k = oscil:k(amp, ilfo, wave)
  zkw klfo, ioutch

endin

// rectangle additive wave (band limited impulse train)
instr 10

  dur:i = p3
  amp:i = p4
  ifqc:i = cpspch(p5)
  ifqc2:i = ifqc * p6
  amp2:i = p7
  ifqc3:i = ifqc * p8
  amp3:i = p9
  ifqc4:i = ifqc * p10
  amp4:i = p11
  fco:i = p13

  dclik:k = linseg:k(0, 0.002, amp, dur - 0.004, amp, 0.002, 0)
  klfo:k = zkr(p12)
  kfqc:k = ifqc * (1 + klfo)
  kfqc2:k = kfqc * p6
  kfqc3:k = kfqc * p8
  kfqc4:k = kfqc * p10

  pulse1:a = buzz(1, kfqc, sr / 2 / ifqc, 1)       // avoid aliasing by not going over SR/2/FQC
  pulsd1:a = delay(pulse1, 0.5 / ifqc)
  squar1:a = pulse1 - pulsd1                       // two inverted pulses at variable distance

  pulse2:a = buzz(amp2, kfqc2, sr / 2 / ifqc2, 1)  // avoid aliasing
  pulsd2:a = delay(pulse2, 0.5 / ifqc2)
  squar2:a = pulse2 - pulsd2                       // two inverted pulses at variable distance

  pulse3:a = buzz(amp3, kfqc3, sr / 2 / ifqc3, 1)  // avoid aliasing
  pulsd3:a = delay(pulse3, 0.5 / ifqc3)
  squar3:a = pulse3 - pulsd3                       // two inverted pulses at variable distance

  pulse4:a = buzz(amp4, kfqc4, sr / 2 / ifqc4, 1)  // avoid aliasing
  pulsd4:a = delay(pulse4, 0.5 / ifqc4)
  squar4:a = pulse4 - pulsd4                       // two inverted pulses at variable distance

  square:a = integ:a(squar1 + squar2 + squar3 + squar4)

  aout:a = butterlp(square, fco)

  outs dclik * aout, dclik * aout
endin
</CsInstruments>
<CsScore>
//  Sta Dur Amp  Fqc Wave OutKCh
i 1 0   7.5 .004 6   1    1

//   Sta Dur Amp  Pitch Fqc2 Amp2 Fqc3 Amp3 Fqc4 Amp4 LFOCh Fco
i 10 0   0.6 .305 8.04  1.5  .5   2.0  .7   3.0  .2   1     8000
i 10 +   0.6 .    8.04  .    .    .    .    .    .    .     .
i 10 .   0.3 .    8.07  .    .    .    .    .    .    .     .
i 10 .   0.3 .    8.06  .    .    .    .    .    .    .     .
i 10 .   0.3 .    8.02  .    .    .    .    .    .    .     .
i 10 .   0.6 .    8.04  .    .    .    .    .    .    .     .
i 10 .   0.6 .    8.11  .    .    .    .    .    .    .     .
i 10 .   0.6 .    8.09  .    .    .    .    .    .    .     .
i 10 .   0.6 .    8.07  .    .    .    .    .    .    .     .
i 10 .   0.3 .    8.02  .    .    .    .    .    .    .     .
i 10 .   0.6 .    8.04  .    .    .    .    .    .    .     .
i 10 .   0.6 .    8.04  .    .    .    .    .    .    .     .
i 10 .   0.3 .    8.07  .    .    .    .    .    .    .     .
i 10 .   0.3 .    8.06  .    .    .    .    .    .    .     .
i 10 .   0.3 .    8.02  .    .    .    .    .    .    .     .
i 10 .   0.6 .    8.04  .    .    .    .    .    .    .     .
</CsScore>
</CsoundSynthesizer>
