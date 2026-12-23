<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// 207-modern.csd: Every Note Tuned to the One before It
// Bill Alves. From The Csound Book, CD-ROM chapter 1. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

gref1@global:i = 440
gref2@global:i = 440
gref3@global:i = 440

instr 207                   // voice 1
  if p7 == 0 igoto suc
  gref1 = p7                // if p7 is not 0, it is the new 1/1
  freq:i = gref1 * p5 / p6  // calculate the frequency
  igoto cont                // go on to the rest of the instrument
suc:
  freq = gref1 * p5 / p6    // if p7 is 0, use the last reference
cont:
  gref1 = freq              // and set it to the current frequency
  env:k = linseg:k(0, 0.02, p4, p3 - 0.04, p4 * 0.6, 0.02, 0)
  sig:a = vco2(env, freq, 12)
  sig = butterlp(sig, freq * 5)
  outall sig
endin

instr 2072                  // voice 2
  if p7 == 0 igoto suc
  gref2 = p7                // if p7 is not 0, it is the new 1/1
  freq:i = gref2 * p5 / p6  // calculate the frequency
  igoto cont                // go on to the rest of the instrument
suc:
  freq = gref2 * p5 / p6    // if p7 is 0, use the last reference
cont:
  gref2 = freq              // and set it to the current frequency
  env:k = linseg:k(0, 0.02, p4, p3 - 0.04, p4 * 0.6, 0.02, 0)
  sig:a = vco2(env, freq, 12)
  sig = butterlp(sig, freq * 5)
  outall sig
endin

instr 2073                  // voice 3
  if p7 == 0 igoto suc
  gref3 = p7                // if p7 is not 0, it is the new 1/1
  freq:i = gref3 * p5 / p6  // calculate the frequency
  igoto cont                // go on to the rest of the instrument
suc:
  freq = gref3 * p5 / p6    // if p7 is 0, use the last reference
cont:
  gref3 = freq              // and set it to the current frequency
  env:k = linseg:k(0, 0.02, p4, p3 - 0.04, p4 * 0.6, 0.02, 0)
  sig:a = vco2(env, freq, 12)
  sig = butterlp(sig, freq * 5)
  outall sig
endin
</CsInstruments>
<CsScore>
// THE FIRST TWO MEASURES OF LOU HARRISON'S SIMFONY IN FREE STYLE
//ins  strt  dur   amp  num  den  ref
i 207  0     0.6   .25  1    1    396
i 207  0.6   0.06  .25  10   9    0
i 207  0.66  0.06  .25  9    8    0
i 207  0.72  1.08  .25  8    9    0
i 207  1.8   0.6   .25  9    8    0
i 207  2.4   0.6   .25  8    7    0
i 207  3     3     .25  7    6    0
//ins   strt  dur   amp  num  den  ref
i 2072  3.6   0.6   .25  6    5    396
i 2072  4.2   0.06  .25  10   9    0
i 2072  4.26  0.06  .25  9    8    0
i 2072  4.32  1.08  .25  8    9    0
i 2072  5.4   0.6   .25  9    8    0
i 2072  6     0.6   .25  8    7    0
//ins   strt  dur  amp  num  den  ref
i 2073  4.2   1.2  .25  1    1    110
i 2073  5.4   1.2  .25  6    5    0
</CsScore>
</CsoundSynthesizer>
