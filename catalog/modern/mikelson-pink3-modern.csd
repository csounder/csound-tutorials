<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// mikelson-pink3-modern.csd: Noise Drum Kit
// Hans Mikelson. From The Csound Catalog: Mikelson Collection. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 1024, 10, 1)

instr 1
  isc:i = 0.6                                  // scalar chosen to match white noise amplitude

  ksw:k = expseg:k(30, p3, 18000)              // sweep filter from 30HZ to 18000HZ

  a1:a init 0
  a2:a init 0
  a3:a init 0
  a4:a init 0
  a5:a init 0
  a6:a init 0
  anz:a = trirand:a(30000)                     // white noise
  a1 = 0.997 * a1 + isc * 0.029591 * anz
  a2 = 0.985 * a2 + isc * 0.032534 * anz
  a3 = 0.950 * a3 + isc * 0.048056 * anz
  a4 = 0.850 * a4 + isc * 0.090579 * anz
  a5 = 0.620 * a5 + isc * 0.108990 * anz
  a6 = 0.250 * a6 + isc * 0.255784 * anz
  pnz:a = a1 + a2 + a3 + a4 + a5 + a6
  pnz = butterbp(pnz, ksw, ksw * 0.05)         // sweep filter
  pnz = butterlp(pnz, ksw * 1.2)               // remove high end which passes thru
  outs pnz / 32768, pnz / 32768
endin

// pink noise instrument
instr 2

  dur:i = p3
  amp:i = p4
  fqc:i = cpspch(p5)
  fctab:i = p6
  swrt:i = p7
  fade:i = p8

  // krtrmp expseg .025, .1*idur, 2, .8*idur, 2, .1*idur, .025
  // krtrmp expseg .025, idur, 2

  maxf:k = expseg:k(0.1, dur, 1)

  // kfc1 oscili 1, iswrt/idur*krtrmp, ifctab
  fc1:k = oscili:k(1, swrt / dur, fctab)
  kfc:k = fc1 * maxf * fqc / 440

  isc:i = 0.6                                  // scalar chosen to match white noise amplitude

  anz:a = trirand:a(amp * 20)                  // white noise

  a1:a = pareq(anz, 625, 0.7079, 0.707, 2)
  a3:a = pareq(a1, 2500, 0.3548, 0.707, 2)
  a5:a = pareq(a3, 10000, 0.1778, 0.707, 2)
  pnz:a = pareq(a5, 20000, 0.1259, 0.707, 2)

  pnz1:a = butterbp(pnz, kfc, kfc * 0.05)      // sweep filter
  pnz2:a = butterbp(pnz, kfc * 1.502, kfc * 0.05) // sweep filter
  pnz3:a = butterbp(pnz, kfc * 1.498, kfc * 0.05) // sweep filter

  dclk:a = linseg:a(0, fade, 1, dur - 2 * fade, 1, fade, 0)

  outs ((pnz1 + pnz2) * dclk) / 32768, ((pnz1 + pnz3) * dclk) / 32768

endin

// noise instrument
instr 3

  dur:i = p3
  amp:i = p4
  ifqc:i = cpspch(p5)
  fade:i = 0.1

  isc:i = 0.6                                  // scalar chosen to match white noise amplitude

  kfqc:k = expseg:k(ifqc, dur, 100 * ifqc)

  anz:a = rand:a(amp)                          // white noise
  kdi:k = oscili:k(0.1, 4, 1)
  // anz  diskin 1, .7

  a1:a = pareq(anz, ifqc * (1 + kdi), 0.1, 20, 1)

  dclk:a = linseg:a(0, fade, amp, dur - 2 * fade, amp, fade, 0)

  outs (a1 * dclk / 1000) / 32768, (a1 * dclk / 1000) / 32768

endin

// noise instrument
instr 4

  dur:i = p3
  amp:i = p4
  fqc:i = cpspch(p5)
  res:i = p6
  vol:i = p7

  isc:i = 0.6                                  // scalar chosen to match white noise amplitude

  fqc1:k = expseg:k(100 * fqc, dur, fqc)
  fqc2:k = expseg:k(95 * fqc, dur, fqc * 1.05)
  fqc3:k = expseg:k(105 * fqc, dur, fqc * 0.95)

  anz:a = rand:a(amp)                          // white noise
  a1:a = pareq(anz, fqc1, vol, res, 1)
  a2:a = pareq(anz, fqc2, vol, res, 1)
  a3:a = pareq(anz, fqc3, vol, res, 1)

  dclk:a = expseg:a(1, 0.002, amp, dur - 0.002, 1)

  outs ((a1 + a2) * dclk / 3000) / 32768, ((a1 + a3) * dclk / 3000) / 32768

endin

// noise drum
instr 5

  dur:i = p3                                   // duration
  amp:i = p4                                   // amplitude
  fqc:i = cpspch(p5)                           // pitch
  iq:i = p6                                    // quality factor
  vol:i = p7                                   // volume
  ton:i = p8                                   // drum tone

  fqcl:k = expseg:k(0.1 * fqc, dur, 2 * fqc)   // low shelf frequency
  kq:k = expseg:k(0.1 * fqc, dur, 2 * fqc)     // EQ sweep quality
  fqch:k = expseg:k(10 * fqc, dur, 0.5 * fqc)  // high shelf frequency

  anz:a = rand:a(amp)                          // white noise

  a1:a = pareq(anz, fqcl, vol, iq, 1)          // low shelf sweep
  a2:a = pareq(anz, fqc, 1 / vol, kq, 0)       // EQ sweep
  a3:a = pareq(anz, fqch, vol, iq, 2)          // high shelf sweep

  dclk:a = expseg:a(amp / 10, 0.002, amp, dur - 0.002, amp / 100) // amplitude envelope

  aout:a = ((a2 - a3) + (a2 - a1) * ton)       // mix it up to sound nice

  outs (aout * dclk / 5000) / 32768, (aout * dclk / 5000) / 32768 // scale, amp and output

endin
</CsInstruments>
<CsScore>
//  Sta Dur Amp  Pitch Q Cut/Boost Tone
i 5 0   .2  9000 8.00  1 .1        1
i 5 +   .   .    8.00  1 .1        4
i 5 .   .   .    8.00  1 .1        6
i 5 .   .   .    8.00  1 .1        10
i 5 .   .2  9000 8.00  1 .1        8
i 5 .   .   .    7.00  1 .1        6
//  Sta Dur Amp  Pitch Q Cut/Boost Tone
i 5 .1  .2  9000 8.00  1 .1        1
i 5 +   .   .    8.00  1 .1        4
i 5 .   .   .    8.00  1 .1        6
i 5 .   .   .    8.00  1 .1        10
//  Sta Dur Amp  Pitch Q Cut/Boost Tone
i 5 .55 .1  9000 8.00  1 .1        1
i 5 +   .   .    8.00  1 .1        4
i 5 .   .   .    8.00  1 .1        6
i 5 .   .   .    8.00  1 .1        10

//  Sta Dur Amp  Pitch Q Cut/Boost Tone
i 5 1.6 .2  9000 8.00  1 .1        1
i 5 +   .   .    8.00  1 .1        4
i 5 .   .   .    8.00  1 .1        6
i 5 .   .   .    8.00  1 .1        10
i 5 .   .2  9000 8.00  1 .1        8
i 5 .   .   .    7.00  1 .1        6
//  Sta Dur Amp  Pitch Q Cut/Boost Tone
i 5 1.7 .2  9000 8.00  1 .1        1
i 5 +   .   .    8.00  1 .1        4
i 5 .   .   .    8.00  1 .1        6
i 5 .   .   .    8.00  1 .1        10

//  Sta Dur Amp  Pitch Q  Cut/Boost Tone
i 5 3.2 .2  9000 8.00  1  .1        1
i 5 +   .   .    8.00  1  .1        4
i 5 .   .   .    6.07  1  .1        4
i 5 .   .   .    6.00  1  .1        2
i 5 .   .2  9000 8.00  1  .1        1
i 5 .   .   .    7.00  10 .2        4
i 5 .   .   .    6.07  20 .3        6
i 5 .   .   .    6.00  40 .4        10

i 5 4.1 .2 9000 7.00 10 .2 4
i 5 +   .  .    6.07 20 .3 6
i 5 .   .  .    6.00 40 .4 10
</CsScore>
</CsoundSynthesizer>
