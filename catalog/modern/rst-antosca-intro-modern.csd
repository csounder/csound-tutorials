<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// rst-antosca-intro-modern.csd: Intro: Plucks, Echoes and Swells
// Steve Antosca. From The Csound Catalog: Csoundy Days: Pieces, Effects and Experiments. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 1024, 10, 1)  // sine wave
Tab2@global:i = ftgen(2, 0, 1024, 11, 1)  // cosine wave
Tab3@global:i = ftgen(3, 0, 1024, -12, 20.0)  // unscaled ln(I(x)) from 0 to 20.0

// INTRO.ORC         ; first 61seconds

grvbsig@global:a init 0                            // global audio reverb signal initialization

instr 50                                           // percussive drum instrument
  sig:a = pluck(0.0401, 100, 45, 0, 4, 0.5, 9)     // Karplus-Strong drum algorithm
  outs sig, sig                                    // left & right output of direct audio
  grvbsig = grvbsig + sig                          // add audio to audio receiver prior to pan
endin

instr 99                                           // global reverb instrument
  rvbtime:i = p4                                   // seconds for signal to decay 60 dB
  sig2:a = reverb(grvbsig, rvbtime)                // put global sig into reverb
  outs1 sig2                                       // output reverb signal left
  outs2 sig2                                       // output reverb signal right
  grvbsig = 0                                      // reinitialize
endin

instr 1
  shift:i = p4                                     // pitch shift
  pch:i = cpspch(p5)                               // converts p5 to cps
  oct:i = octpch(p5)                               // converts p5 to oct
  kadsr:k = linseg:k(0, p3 / 3, 1.0, p3 / 3, 1.0, p3 / 3, 0) // ADSR envelope
  modi:k = linseg:k(0, p3 / 3, 5, p3 / 3, 3, p3 / 3, 0) // ADSR envelope for I
  modr:k = linseg:k(p6, p3, p7)                    // lineseg from p6 to p7 in p3 seconds
  a1:a = modi * (modr - 1 / modr) / 2
  a1ndx:a = abs(a1 * 2 / 20)                       // normalized from 0-1
  a2:a = modi * (modr + 1 / modr) / 2
  a3:a = tablei:a(a1ndx, 3, 1)                     // interpolated table lookup
  // index, ifn, ixmode (normalized =1)
  ao1:a = oscil:a(a1, pch, 2)                      // cosine table
  a4:a = exp(-0.5 * a3 + ao1)                      // exp increase for oscil amp
  ao2:a = oscil:a(a2 * pch, pch, 2)                // cosine table
  outl:a = oscil:a(0.0032 * kadsr * a4, ao2 + cpsoct(oct + shift), 1) // left output
  outr:a = oscil:a(0.0032 * kadsr * a4, ao2 + cpsoct(oct - shift), 1) // right output
  outs outl, outr
endin

instr 2
  shift:i = p4                                     // pitch shift
  pch:i = cpspch(p5)                               // converts p5 to cps
  oct:i = octpch(p5)                               // converts p5 to oct
  vib:k = oscil:k(1 / 120, pch / 50, 1)            // vibrato
  ag:a = pluck(p6, cpsoct(oct + vib), 1000, 1, 1)  // amp, kcps, icps, ifn, imeth (1 - 6)
  glt:a = pluck(p6, cpsoct(oct + shift), 1000, 1, 1)
  grt:a = pluck(p6, cpsoct(oct - shift), 1000, 1, 1)
  dump:a delayr 0.3                                // delay time of 0.3 sec
  ad1:a = deltap(0.2)                              // delay 200 msec.
  ad2:a = deltap(0.25)                             // delay 250 msec.
  delayw ag                                        // put source signal into delay line
  outs glt + ad1, grt + ad2                        // left & right outputs combined with tap delay
endin

instr 3
  shift:i = p4                                     // pitch shift
  pch:i = cpspch(p5)                               // converts p5 to cps
  oct:i = octpch(p5)                               // converts p5 to oct
  kadsr:k = linseg:k(0, p3 / 3, 1.5, p3 / 3, 1.5, p3 / 3, 0) // ADSR envelope
  modi:k = linseg:k(0, p3 / 3, 6, p3 / 3, 4, p3 / 3, 0) // ADSR envelope for I
  modr:k = linseg:k(p6, p3, p7)                    // lineseg from p6 to p7 in p3 seconds
  a1:a = modi * (modr - 1 / modr) / 2
  a1ndx:a = abs(a1 * 2 / 20)                       // a1*2 is arg normalized from 0-1
  a2:a = modi * (modr + 1 / modr) / 2
  a3:a = tablei:a(a1ndx, 3, 1)                     // interpolated table lookup
  // index, ifn, ixmode (normalized =1)
  ao1:a = oscil:a(a1, pch, 2)                      // cosine table
  a4:a = exp(-0.5 * a3 + ao1)                      // exp increase for oscil amp
  ao2:a = oscil:a(a2 * pch, pch, 2)                // cosine table
  outl:a = oscil:a(0.0032 * kadsr * a4, ao2 + cpsoct(oct + shift), 1) // left output
  outr:a = oscil:a(0.0032 * kadsr * a4, ao2 + cpsoct(oct - shift), 1) // right output
  outs outl, outr
endin

instr 4
  shift:i = p4                                     // pitch shift
  pch:i = cpspch(p5)                               // converts p5 to cps
  oct:i = octpch(p5)                               // converts p5 to oct
  vib:k = oscil:k(1 / 60, pch / 25, 1)             // vibrato
  ag:a = pluck(p6, cpsoct(oct + vib), 1000, 1, 1)  // amp, kcps, icps, ifn, imeth (1 - 6)
  glt:a = pluck(p6, cpsoct(oct + shift), 1000, 1, 1)
  grt:a = pluck(p6, cpsoct(oct - shift), 1000, 1, 1)
  dump:a delayr 0.5                                // delay time of 500 msec
  ad1:a = deltap(0.2)                              // delay 200 msec
  ad2:a = deltap(0.25)                             // delay 250 msec
  delayw ag                                        // put source signal into delay line
  outs glt + ad1, grt + ad2                        // left & right outputs combined with tap delay
endin

instr 51                                           // percussive drum instrument
  sig:a = pluck(0.0401, 75, 25, 0, 4, 0.5, 1)      // Karplus-Strong drum algorithm
  outs sig, sig                                    // left & right output of direct audio
  grvbsig = grvbsig + sig                          // add audio to audio receiver prior to pan
endin

instr 98                                           // global reverb instrument
  rvbtime:i = p4                                   // seconds for signal to decay 60 dB
  sig2:a = reverb(grvbsig, rvbtime)                // put global sig into reverb
  outs1 sig2                                       // output reverb signal left
  outs2 sig2                                       // output reverb signal right
  grvbsig = 0                                      // reinitialize
endin

instr 5
  shift:i = p4                                     // pitch shift
  pch:i = cpspch(p5)                               // converts p5 to cps
  oct:i = octpch(p5)                               // converts p5 to oct
  kadsr:k = linseg:k(0, p3 / 3, 2, p3 / 3, 2.75, p3 / 3, 0) // ADSR envelope
  modi:k = linseg:k(0, p3 / 3, 7, p3 / 3, 5, p3 / 3, 0) // ADSR envelope for I
  modr:k = linseg:k(p6, p3, p7)                    // lineseg from p6 to p7 in p3 seconds
  a1:a = modi * (modr - 1 / modr) / 2
  a1ndx:a = abs(a1 * 2 / 20)                       // a1*2 is arg normalized from 0-1
  a2:a = modi * (modr + 1 / modr) / 2
  a3:a = tablei:a(a1ndx, 3, 1)                     // interpolated table lookup
  // index, ifn, ixmode (normalized =1)
  ao1:a = oscil:a(a1, pch, 2)                      // cosine table
  a4:a = exp(-0.5 * a3 + ao1)                      // exp increase for oscil amp
  ao2:a = oscil:a(a2 * pch, pch, 2)                // cosine table
  outl:a = oscil:a(0.000641 * kadsr * a4, ao2 + cpsoct(oct + shift), 1) // left output
  outr:a = oscil:a(0.000641 * kadsr * a4, ao2 + cpsoct(oct - shift), 1) // right output
  outs outl, outr
endin

instr 6
  shift:i = p4                                     // pitch shift
  pch:i = cpspch(p5)                               // converts p5 to cps
  oct:i = octpch(p5)                               // converts p5 to oct
  vib:k = oscil:k(1 / 30, pch / 25, 1)             // vibrato
  ag:a = pluck(p6, cpsoct(oct + vib), 1000, 1, 1)  // amp, kcps, icps, ifn, imeth (1 - 6)
  glt:a = pluck(p6, cpsoct(oct + shift), 1000, 1, 1)
  grt:a = pluck(p6, cpsoct(oct - shift), 1000, 1, 1)
  dump:a delayr 0.3                                // delay time of 300 msec
  ad1:a = deltap(0.25)                             // delay 250 msec
  ad2:a = deltap(0.2)                              // delay 200 msec
  delayw ag                                        // put source signal into delay line
  outs glt + ad1, grt + ad2                        // left & right outputs combined with tap delay
endin
</CsInstruments>
<CsScore>
// INTRO.SCO ; first 61 seconds

// p4 = pre-normalized

// DRUM1
// p1   p2   p3   p4
//instr strt dur rvbtime
i 99    0    12  6

i 50 0 6

// p1 p2 p3 p4 p5 p6 p7
//instr start dur ptchift note pointA pointB
i 1     0     22  .01     7.06 2      .2  // F# .008 = 10 cents
i 1     .     .   .       8.01 .      .  // C#
i 1     .     .   .       8.06 .      .  // F#
i 1     .     .   .       8.10 .      .  // A#
i 1     .     .   .       8.11 .      .  // B
i 1     .     .   .       9.04 .      .  // E

// p1 p2 p3 p4 p5 p6
//instr start dur   ptchift note amp
i 2     7     15    .01     7.07 .00385  // G
i 2     7.5   14.5  .04     8.03 .00401  // D
i 2     7.75  14.25 .07     8.05 .00417  // F
i 2     8     14    1       8.09 .00433  // A
i 2     8.25  13.75 1.5     8.10 .00449  // Bb
i 2     8.5   13.5  1.75    9.03 .00481  // D

// p1 p2 p3 p4 p5 p6 p7
//instr start dur ptchift note pointA pointB
i 3     15    20  .01     7.00 2      .2  // C .01 = 12 cents
i 3     .     .   .       8.00 .      .  // C
i 3     .     .   .       8.06 .      .  // F#
i 3     .     .   .       8.10 .      .  // A#
i 3     .     .   .       9.03 .      .  // D#
i 3     .     .   .       9.09 .      .  // A

// p1 p2 p3 p4 p5 p6
//instr start dur   ptchift note amp
i 4     21    14    .01     7.10 .00385  // A#
i 4     21.25 13.75 .015    8.01 .00417  // C#
i 4     21.5  13.5  .02     8.02 .00449  // D
i 4     21.8  13.2  .025    8.06 .00497  // F#
i 4     22.25 12.75 .015    9.02 .00529  // D
i 4     22.45 12.55 .02     8.10 .00545  // A#
i 4     22.75 12.25 .01     8.08 .00561  // G#
i 4     22.95 12.05 .01     8.07 .00577  // G
i 4     23.25 11.75 .015    9.02 .00593  // D
i 4     23.35 11.65 .01     8.05 .00609  // F
i 4     23.5  11.5  .02     8.08 .00625  // G#
i 4     23.95 11.05 .025    8.07 .00625  // G

// drum2
// p1 p2 p3 p4
//instr strt dur rvbtime
i 98    32   8   10

i 51 32 7

// p1 p2 p3 p4 p5 p6 p7
//instr start dur ptchift note pointA pointB
i 5     37    3   .02     7.05 3      .1  // F .02 = 24 cents (Pythagorean comma)
i 5     .     3   .       8.02 .      .  // D
i 5     .     3   .       8.07 .      .  // G
i 5     .     3   .       8.10 .      .  // A#
i 5     .     3   .       9.03 .      .  // D#
i 5     .     3   .       9.09 .      .  // A

// p1 p2 p3 p4 p5 p6
// instr start dur ptchift note amp
e
</CsScore>
</CsoundSynthesizer>
