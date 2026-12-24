<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// mikelson-newcymbal-modern.csd: Electronic Cymbal
// Hans Mikelson. From The Csound Catalog: Mikelson Collection. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 65536, 10, 1)

// Mikelson Cymbal ORCHESTRA

// Cymbal
instr 17

  dur:i = p3                                       // Duration
  iamp:i = p4 / (1 + sqrt(p3)) * 0.3 * sqrt(p8)    // Amplitude
  fqc:i = cpspch(p5)
  panl:i = sqrt(p6)                                // Pan left
  panr:i = sqrt(1 - p6)                            // Pan right
  qfqc:i = p7                                      // Primary resonance
  iqq:i = p8                                       // Resonance Q
  qact:i = p9 * 0.02                               // Resonance accent
  otfqc:i = p10                                    // Overtone frequency
  otq:i = p10 * 0.25                               // Overtone bandwidth
  otact:i = 0.02                                   // Overtone accent
  lpfco:i = p10 * 1.25                             // Lowpass
  aact:i = p11 * 0.001                             // Amplitude accent
  pbend:i = p12
  ptim:i = p13

  dclck:a = linseg:a(0, 0.002, 1, dur - 0.004, 1, 0.002, 0) // Declick envelope
  kamp:k = expseg:k(1, dur, aact)
  amp2:k = expseg:k(2, dur, qact)
  amp3:k = expseg:k(1, dur, otact)
  ptch:k = expseg:k(pbend, ptim, 1, dur - ptim, 1)

  arnd:a = rand:a(amp2)

  sig1:a = vco(1, fqc * ptch, 2, 0.5, 1, 2 / fqc)  // Genrate impulse
  sig2:a = vco(1, fqc * 1.3 * ptch, 2, 0.5, 1, 2 / fqc) // Genrate impulse
  // asig3  vco       1, ifqc*.573, 2, .5, 1, 2/ifqc     ; Genrate impulse
  sig:a = (sig1 * sig2 * (1 + arnd)) * iamp * dclck * kamp

  out1:a = rezzy(sig, qfqc, iqq, 1)                // Apply amp envelope and declick
  out2:a = butterbp(out1 * amp3, otfqc, otq)       // Apply amp envelope and declick
  aout:a = butterlp(out1 + out2 * 4, lpfco)        // Apply amp envelope and declick

  outs aout * panl, aout * panr                    // Output the sound

endin
</CsInstruments>
<CsScore>
// SCORE

//   Sta Dur  Amp  Pitch Pan QFqc QQ QAcct OTFqc Accent PBend PBTime
i 17 0.0 0.15 .348 10.00 .5  7000 15 1     14000 1      1.02  .05
i 17 .5  0.15 .348 10.00 .5  .    .  .     .     .      .     .
i 17 1   0.15 .348 10.00 .5  .    .  .     .     .      .     .
i 17 1.5 0.15 .348 10.00 .5  .    .  .     .     .      .     .
i 17 2   2.0  .348 10.00 .5  .    .  .     .     .      .     .
i 17 +   2.0  .348 9.00  .5  .    .  .     .     .      .     .
s

//     Sta   Dur   Amp    Pitch  Pan  QFqc  QQ  QAcct  OTFqc
i 17 0.0 0.15 .232 10.00 .5 7000 35 1 14000 1 1.02 .05
i 17 .5  0.15 .348 10.00 .5 .    15 . .     . .    .
i 17 1   0.15 .348 10.00 .5 .    5  . .     . .    .
i 17 1.5 0.15 .348 10.00 .5 .    2  . .     . .    .
i 17 2   1.0  .29  10.00 .5 .    25 . .     . .    .
i 17 +   1.0  .348 10.00 .5 .    5  . .     . .    .
s

//     Sta   Dur   Amp    Pitch  Pan  QFqc  QQ  QAcct  OTFqc
i 17 0.0 0.15 .348 6.00 .5 7000 15 1   14000 1   1.02 .05
i 17 .5  0.15 .348 6.00 .5 6000 .  .   .     .   .    .
i 17 1   0.15 .348 5.00 .5 5000 .  .   .     .   .    .
i 17 1.5 0.15 .348 8.00 .5 8000 .  .   .     .   .    .
i 17 2   2.0  .348 5.00 .5 5000 .  .   10000 10  .    .
i 17 +   2.0  .348 4.00 .5 4000 .  .   .     .   .    .
i 17 .   2.0  .348 3.00 .5 4000 15 .   .     .   .    .
i 17 .   2.0  .348 4.00 .5 2000 .  100 5000  100 .    .
i 17 .   2.0  .232 3.00 .5 4000 .  .   .     .   .    .
i 17 .   2.0  .348 3.00 .5 2000 .  10  3000  10  .    .
i 17 .   4.0  .348 3.00 .5 2000 .  .   .     .   .    .
i 17 .   4.0  .174 2.00 .5 4500 .  20  10000 200 1.5  .5
s

//     Sta   Dur   Amp    Pitch  Pan  QFqc  QQ  QAcct  OTFqc
i 17 0.0 0.15 .348 6.00  .5 7000 15 1  14000 1  1.02 .05
i 17 .5  0.15 .348 6.00  .5 6000 .  .  .     .  .    .
i 17 1   0.15 .348 5.00  .5 5000 .  .  .     .  .    .
i 17 1.5 0.15 .348 8.00  .5 8000 .  .  .     .  .    .
i 17 2   2.0  .348 9.00  .5 5000 .  .  .     .  .    .
i 17 +   2.0  .348 9.00  .5 4000 .  .  .     .  .    .
i 17 .   2.0  .464 10.00 .5 4000 15 10 .     10 .    .
i 17 .   2.0  .464 10.00 .5 2000 15 1  .     1  .    .
i 17 .   2.0  .464 10.00 .5 3000 15 10 .     10 .8   .2
i 17 .   2.0  .464 11.00 .5 1500 15 .  .     .  1.04 .
s

//     Sta   Dur   Amp    Pitch  Pan  QFqc  QQ  QAcct   OTFqc
i 17 0.0 0.15 .348 10.00 .5 8000 10 1 14000 1 1.02 .05
i 17 +   0.15 .348 10.00 .5 <    .  . .     . .    .
i 17 .   0.15 .348 10.00 .5 <    .  . .     . .    .
i 17 .   0.15 .348 10.00 .5 <    .  . .     . .    .
i 17 .   0.15 .348 10.00 .5 <    .  . .     . .    .
i 17 .   0.15 .348 10.00 .5 <    .  . .     . .    .
i 17 .   0.1  .348 10.00 .5 <    .  . .     . .    .
i 17 .   0.1  .348 10.00 .5 <    .  . .     . .    .
i 17 .   0.1  .348 10.00 .5 <    .  . .     . .    .
i 17 .   0.1  .348 10.00 .5 <    .  . .     . .    .
i 17 .   0.1  .348 10.00 .5 <    .  . .     . .    .
i 17 .   0.1  .348 10.00 .5 <    .  . .     . .    .
i 17 .   0.1  .348 10.00 .5 <    .  . .     . .    .
i 17 .   0.1  .348 10.00 .5 <    .  . .     . .    .
i 17 .   0.1  .348 10.00 .5 <    .  . .     . .    .
i 17 .   0.1  .348 10.00 .5 <    .  . .     . .    .
i 17 .   0.1  .348 10.00 .5 <    .  . .     . .    .
i 17 .   0.1  .348 10.00 .5 <    .  . .     . .    .
i 17 .   0.1  .348 10.00 .5 <    .  . .     . .    .
i 17 .   0.1  .348 10.00 .5 <    .  . .     . .    .
i 17 .   0.1  .348 10.00 .5 <    .  . .     . .    .
i 17 .   0.1  .348 10.00 .5 <    .  . .     . .    .
i 17 .   0.1  .348 10.00 .5 <    .  . .     . .    .
i 17 .   0.1  .348 10.00 .5 <    .  . .     . .    .
i 17 .   1.0  .348 10.00 .5 6000 .  . .     . .    .
</CsScore>
</CsoundSynthesizer>
