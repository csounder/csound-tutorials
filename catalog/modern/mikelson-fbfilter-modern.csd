<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// mikelson-fbfilter-modern.csd: Two Feedback Filters
// Hans Mikelson. From The Csound Catalog: Mikelson Collection. Modern (Csound 7) style.

sr = 44100
ksmps = 10
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 8192, 10, 1)  // Sine
Tab2@global:i = ftgen(2, 0, 1024, 7, 1, 512, 1, 0, -1, 512, -1)  // Square
Tab3@global:i = ftgen(3, 0, 1024, 7, 1, 1024, -1)  // Triangle
Tab6@global:i = ftgen(6, 0, 1025, 7, 1, 128, .2, 128, .15, 256, .04, 256, .02, 257, .001)
Tab10@global:i = ftgen(10, 0, 1024, 7, .2, 256, 1, 256, .6, 512, .2)
Tab11@global:i = ftgen(11, 0, 1024, 7, .5, 256, .2, 256, 1, 512, .6)
Tab12@global:i = ftgen(12, 0, 1024, 7, .8, 256, .5, 256, .2, 512, 1)
Tab15@global:i = ftgen(15, 0, 1024, 7, 0, 64, 1, 896, 1, 64, 0)
Tab16@global:i = ftgen(16, 0, 1024, 7, 1, 512, 0, 512, 1)

zakinit 30, 30

// feedback filter 1
instr 1

  dur:i = p3
  amp:i = p4
  fqc:i = cpspch(p5)
  itab:i = p6
  tabc:i = p7
  feedbk:i = p8

  dclick:k = linseg:k(0, 0.002, 1, dur - 0.004, 1, 0.002, 0)
  fco:k = linseg:k(500, 0.1 * dur, 5000, 0.4 * dur, 1000, 0.4 * dur, 500, 0.1 * dur, 500)

  sig:a = oscil:a(dclick, fqc, itab)
  filt:a = tone(sig, fco)

  fdbk:a = filt / 10                     // reduce original signal
  deli:a delayr 0.2                      // feed back delay
  del1:a = deltapi(1 / fco)
  filt2:a = butterbp(del1, fco, fco / 4) // filter the delayed signal
  amprms:k = rms(filt2)                  // find RMS level
  ampn:k = amprms / 6                    // normalize RMS level 0-1.
  comp:k = tablei:k(ampn, tabc, 1, 0)    // look up compression value in table
  delayw fdbk + comp * feedbk * filt2    // add limited feedback
  aout:a = del1 * 10 * dclick * amp

  outs aout, aout

endin

// Feedback Filter 2
instr 2

  dur:i = p3
  amp:i = p4
  fqc:i = cpspch(p5)
  itab:i = p6
  tabc:i = p7
  feedbk:i = p8 / 2

  dclick:k = linseg:k(0, 0.002, amp, dur - 0.004, amp, 0.002, 0)
  fco:k = linseg:k(500, 0.1 * dur, 5000, 0.4 * dur, 1000, 0.4 * dur, 500, 0.1 * dur, 500)

  sig:a = oscil:a(1, fqc, itab)
  filt:a = tone(sig, fco)

  fdbk:a = filt / 10                     // reduce original signal
  deli:a delayr 0.2                      // feed back delay
  del1:a = deltapi(1 / fco)
  filt3:a = reson(del1, fco, fco / 4)    // filter the delayed signal
  filt2:a = balance(filt3, del1)
  amprms:k = rms(filt2)                  // find RMS level
  ampn:k = amprms / 6                    // normalize RMS level 0-1.
  comp:k = tablei:k(ampn, tabc, 1, 0)    // look up compression value in table
  delayw fdbk + comp * feedbk * filt2    // add limited feedback
  aout:a = del1 * 10 * dclick

  outs aout, aout

endin

// standard tone/butterbp combo filter
instr 3

  dur:i = p3
  amp:i = p4
  fqc:i = cpspch(p5)
  itab:i = p6
  tabc:i = p7
  feedbk:i = p8

  dclick:k = linseg:k(0, 0.002, 1, dur - 0.004, 1, 0.002, 0)
  fco:k = linseg:k(500, 0.1 * dur, 5000, 0.4 * dur, 1000, 0.4 * dur, 500, 0.1 * dur, 500)

  sig:a = oscil:a(dclick, fqc, itab)
  filt:a = tone(sig, fco)
  filt2:a = butterbp(filt, fco, fco / 8 / feedbk) // filter the delayed signal
  aout:a = (filt / 2 + filt2 * feedbk * 6) * dclick * amp

  outs aout, aout

endin

// oscillator module
instr 10

  dur:i = p3
  amp:i = p4
  fqc:i = cpspch(p5)
  itab:i = p6
  ioutch:i = p7

  dclick:k = linseg:k(0, 0.002, amp, dur - 0.004, amp, 0.002, 0)
  sig:a = oscil:a(dclick, fqc, itab)
  zaw sig, ioutch

endin

// feedback filter module
instr 20

  dur:i = p3
  ifco:i = p4
  modtab:i = p5
  feedbk:i = p6
  cmptab:i = p7
  iinch:i = p8
  ioutch:i = p9

  kfco:k = oscil:k(ifco, 1 / dur, modtab)

  sig:a = zar(iinch)
  filt:a = tone(sig, kfco)

  fdbk:a = filt / 10                     // reduce original signal
  deli:a delayr 0.2                      // feed back delay
  del1:a = deltapi(1 / kfco)
  filt2:a = butterbp(del1, kfco, kfco / 4) // filter the delayed signal
  amprms:k = rms(filt2)                  // find RMS level
  ampn:k = amprms / 6                    // normalize RMS level 0-1.
  comp:k = tablei:k(ampn, cmptab, 1, 0)  // look up compression value in table
  delayw fdbk + comp * feedbk * filt2    // add limited feedback
  zaw del1 * 10, ioutch

endin

// output amplifier module
instr 99

  dur:i = p3
  iamp:i = p4
  amptab:i = p5
  pantab:i = p6
  iinch:i = p7

  kamp:k = oscil:k(iamp, 1 / dur, amptab)
  kpan:k = oscil:k(1, 1 / dur, pantab)

  sig:a = zar(iinch)
  outs sig * kamp * sqrt(kpan), sig * kamp * sqrt(1 - kpan)

endin

// clear the zaks
instr 100
  zacl 0, 30
endin
</CsInstruments>
<CsScore>
// Waveforms

// Compression Curve

// Audio Oscillator
i 10 0 .15 2   7.00 2 1
i 10 + .15 1   7.05 . .
i 10 . .15 .   6.07 . .
i 10 . .15 1.5 7.10 . .
i 10 . .15 1   8.05 . .
i 10 . .15 .   7.07 . .
i 10 . .15 2   7.00 3 1
i 10 . .15 1   7.05 . .
i 10 . .15 .   6.07 . .
i 10 . .15 1.5 7.10 . .
i 10 . .15 1   8.05 . .
i 10 . .15 .   7.07 . .
i 10 . .15 2   7.00 2 1
i 10 . .15 1   7.05 . .
i 10 . .15 .   6.07 . .
i 10 . .15 1.5 7.10 . .
i 10 . .15 1   8.05 . .
i 10 . .15 .   7.07 . .
i 10 . .15 2   7.00 3 1
i 10 . .15 1   7.05 . .
i 10 . .15 .   6.07 . .
i 10 . .15 1.5 7.10 . .
i 10 . .15 1   8.05 . .
i 10 . .15 .   7.07 . .
// i10 .    .15   2     7.00   2         1
// i10 .    .15   1     7.05   .         .
// i10 . .15 . 6.07 . .
// i10 .    .15   1.5   7.10   .         .
// i10 .    .15   1     8.05   .         .
// i10 . .15 . 7.07 . .
// i10 .    .15   2     7.00   3         1
// i10 .    .15   1     7.05   .         .
// i10 . .15 . 6.07 . .
// i10 .    .15   1.5   7.10   .         .
// i10 .    .15   1     8.05   .         .
// i10 . .15 . 7.07 . .
// i10 .    .15   2     7.00   2         1
// i10 .    .15   1     7.05   .         .
// i10 . .15 . 6.07 . .
// i10 .    .15   1.5   7.10   .         .
// i10 .    .15   1     8.05   .         .
// i10 . .15 . 7.07 . .
// i10 .    .15   2     7.00   3         1
// i10 .    .15   1     7.05   .         .
// i10 . .15 . 6.07 . .
// i10 .    .15   1.5   7.10   .         .
// i10 .    .15   1     8.05   .         .
// i10 . .15 . 7.07 . .

// Filter Module
//   Sta Dur Fco  ModTab FeedBk CompTab InCh OutCh
i 20 0   3.6 1000 10     1.20   6       1    2
i 20 0   3.6 3000 11     1.20   6       1    3
i 20 0   3.6 6000 12     1.20   6       1    4

// Output Module
//   Sta Dur Amp  AmpTab PanTab InCh
i 99 0   3.6 .061 15     16     2
i 99 0   3.6 .061 15     16     3
i 99 0   3.6 .061 15     16     4

// Clear the Zaks
i 100 0 3.6
</CsScore>
</CsoundSynthesizer>
