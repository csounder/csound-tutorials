<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// book-beast-modern.csd: Beast
// John ffitch. From The Csound Catalog: Csound Book Authors. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 16384, 10, 1)  // A Sine wave
Tab11@global:i = ftgen(11, 0, 512, 9, 10, 1, 0, 16, 1.5, 0, 22, 2, 0, 23, 1.5, 0)
Tab51@global:i = ftgen(51, 0, 513, 5, 256, 512, 1)
Tab52@global:i = ftgen(52, 0, 513, 5, 4096, 512, 1)

// ; instrument 1
// ; Pure sine wave at 333Hz with declicking
instr 1
  env:a = linseg:a(1, p3 - 0.05, 1, 0.05, 0, 0.01, 0)
  a1:a = oscili:a(p4, 333, 1)
  outs a1 * env, a1 * env
endin

// ; instrument 2
// ; White noise at 333Hz with declicking
instr 2
  band:k = line:k(p5, p3, p6)
  env:a = linseg:a(1, p3 - 0.05, 1, 0.05, 0, 0.01, 0)
  a1:a = rand:a(p4)
  a2:a = butterbp(a1, 333, band)
  outs a2 * env, a2 * env
endin

// ; instrument 3
// ; Impure sine wave at 333Hz with declicking
instr 3
  k1:k = gauss:k(p5)
  k2:k = gauss:k(p6)
  env:a = linseg:a(1, p3 - 0.05, 1, 0.05, 0, 0.01, 0)
  a1:a = oscili:a(p4 / 2, 333, 1)
  a2:a = oscili:a(p4 / 2, 333 + k1, 1)
  a3:a = oscili:a(p4 / 2, 333 + k2, 1)
  outs (a1 + a2) * env, (a1 + a3) * env
endin

// ; instrument 4
// ; Pitched drum
instr 4
  dur:i = p3
  amp7:i = p4
  amp2:i = p4 * 0.8
  amp4:i = p4 * 0.3

  a5:a = randi:a(p4, 1500)
  a5 = oscili:a(a5, 1 / dur, 52)
  a5 = oscili:a(a5, 4000, 1)

  a3:a = oscili:a(amp4, 1 / dur, 52)
  a3 = oscili:a(a3, 33.1, 11)

  a1:a = oscili:a(amp2, 1 / dur, 51)
  a1 = oscili:a(a1, 333, 1)

  outs a1 + a3 + a5, a1 + a3 + a5
endin

// ; instrument 5
// ; White noise at 333Hz with amplitude modifications
instr 5
  band:k = line:k(p6, p3, p7)
  env:k = linseg:k(p4, p3 - 0.05, p5, 0.05, 0, 0.01, 0)
  a1:a = rand:a(env)
  a2:a = butterbp(a1, 333, band)
  outs a2, a2
endin
</CsInstruments>
<CsScore>
// Beast is an experiment in 333Hz, or half a beast. The basic tone
// should not change at any time, but the timbre should

// envelopes

// Start of "Music"
i 2 0  10  .305  333    0
i 3 5  10  .153  33     33
i 1 10 10  .153
i 3 15 10  .153  17.5   33
i 3 20 10  .153  33     17.5
i 4 25 0.3 .305
i 3 25 10  .153  333    333
i 2 22 8   .229  333    0
i 1 25 10  .0305
i 4 27 0.1 .305
i 2 27 7   .153  0      666
i 4 29 0.1 .061
i 4 +  .   .
i 4 +  .   .
i 4 +  .   .
i 4 +  .   .
i 4 +  .   .
i 4 +  .   .
i 4 +  .   .
i 4 +  .   .
i 4 +  .   .
i 4 +  .   .
i 4 +  .   .
i 4 +  .   .
i 4 +  .   .
i 4 +  .   .
i 4 +  .   .
i 4 +  .   .
i 4 +  .   .
i 4 +  .   .
i 4 +  .   .
i 5 34 1   .153  .0275  666  333
i 4 35 0.1 .305
i 5 35 9   .137  .00305 333  666

i 3 40    1    .0305  33 33
i 3 +     1    .061   33 33
i 3 +     1    .0916  33 33
i 3 +     1    .122   33 33
i 3 +     1    .153   33 33
i 4 45    0.05 .305
i 3 45    1    .0381  33 33
i 3 45    1    .0381  33 33
i 3 45    1    .0381  33 33
i 3 45    1    .0381  33 33
i 3 46    1    .0305  33 33
i 3 46    1    .0381  33 33
i 3 46    1    .0381  33 33
i 3 46    1    .0381  33 33
i 3 47    1    .0305  33 33
i 3 47    1    .0305  33 33
i 3 47    1    .0381  33 33
i 3 47    1    .0381  33 33
i 3 48    1    .0305  33 33
i 3 48    1    .0305  33 33
i 3 48    1    .0305  33 33
i 3 48    1    .0381  33 33
i 3 49    1    .0305  33 33
i 3 49    1    .0305  33 33
i 3 49    1    .0305  33 33
i 3 49    1    .0305  33 33
i 4 49.75 0.1  .305
i 4 49.85 0.1  .458
i 4 49.95 0.1  .61
i 4 50.05 0.1  .305
i 5 50    10   .0763  0  33 333
i 3 50    1    .0153  33 33
i 3 50    1    .0153  33 33
i 3 50    1    .0153  33 33
i 3 51    1    .0153  33 33
i 3 51    1    .00763 33 33
i 3 51    1    .00763 33 33
i 3 51    1    .00763 33 33
i 3 52    1    .00763 33 33
// The basic pulse, a beat every 2 seconds
i 4 0 2 .107
i 4 + . >
i 4 + . >
i 4 + . >
i 4 + . >
i 4 + . >
i 4 + . >
i 4 + . >
i 4 + . >
i 4 + . >
i 4 + . .229
i 4 + . .
i 4 + . .
i 4 + . .
i 4 + . .
i 4 + . .
i 4 + . >
i 4 + . >
i 4 + . >
i 4 + . >
i 4 + . .305
i 4 + . <
i 4 + . <
i 4 + . <
i 4 + . <
i 4 + . <
i 4 + . <
i 4 + . <
i 4 + . <
i 4 + . .0061
e
</CsScore>
</CsoundSynthesizer>
