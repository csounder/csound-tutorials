<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// net-pink-modern.csd: Pink Noise in Motion
// Brandon Nelson. From The Csound Catalog: Internet Collections. Modern (Csound 7) style.

sr = 44100
ksmps = 10
nchnls = 2
0dbfs = 1

// function tables
Tab2@global:i = ftgen(2, 0, 1025, -7, 100, 129, 2000, 128, 10000, 56, 200, 100, 15000, 100, 300, 200, 2000, 56, 10000, 256, 500)
Tab3@global:i = ftgen(3, 0, 1025, -5, 100, 1000, 10000, 25, 100)
Tab4@global:i = ftgen(4, 0, 1025, -5, 400, 513, 10000, 512, 400)
Tab5@global:i = ftgen(5, 0, 1025, -7, 5000, 25, 200, 1000, 5000)
Tab6@global:i = ftgen(6, 0, 1025, -7, 200, 50, 440, 925, 440, 50, 200)

instr 1
  isc:i = 0.6                                  // scalar chosen to match white noise amplitude

  ksw:k = expseg:k(30, p3, 18000)              // sweep filter from 30HZ to 18000HZ

  a1:a init 0
  a2:a init 0
  a3:a init 0
  a4:a init 0
  a5:a init 0
  a6:a init 0
  anz:a = trirand:a(0.659)                     // white noise
  a1 = 0.997 * a1 + isc * 0.029591 * anz
  a2 = 0.985 * a2 + isc * 0.032534 * anz
  a3 = 0.950 * a3 + isc * 0.048056 * anz
  a4 = 0.850 * a4 + isc * 0.090579 * anz
  a5 = 0.620 * a5 + isc * 0.108990 * anz
  a6 = 0.250 * a6 + isc * 0.255784 * anz
  pnz:a = a1 + a2 + a3 + a4 + a5 + a6
  pnz = butterbp(pnz, ksw, ksw * 0.05)         // sweep filter
  pnz = butterlp(pnz, ksw * 1.2)               // remove high end which passes thru
  outs pnz, pnz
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

  outs (pnz1 + pnz2) * dclk, (pnz1 + pnz3) * dclk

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

  outs a1 * dclk / 1000, a1 * dclk / 1000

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

  outs (a1 + a2) * dclk / 3000, (a1 + a3) * dclk / 3000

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

  outs aout * dclk / 5000, aout * dclk / 5000  // scale, amp and output

endin
</CsInstruments>
<CsScore>
t0 0 100

//  STA DUR AMP PITCH FQCTAB SWEEP FADE
i 2 0   16  .22 7.00  3      64    .01
i 2 4   12  .   5.00  3      24    .5
i 2 8   8   .   7.00  4      8     .3
i 2 12  4   .   8.00  5      2     .5
s
//  STA DUR AMP PITCH FQCTAB SWEEP FADE
i 2 4   2   .22 8.00  6      1     .1
i 2 6   2   .   9.00  .      .     .1
i 2 7   2   .   6.00  .      .     .1
i 2 8   2   .   9.00  .      .     .1
</CsScore>
</CsoundSynthesizer>
