<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// man-dconv-modern.csd: Noise through a Changing Table
// Csound Reference Manual. From The Csound Catalog: Csound Reference Manual. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 16, 10, 1)

instr 1
  itable:i = 1
  iseed:i = 0.6
  size:i = ftlen(itable)
  kfq:k = line:k(1, p3, 10)

  kout:k = randi:k(1, kfq, 0 * 0.001 + iseed, 1)
  tablew kout, 0, itable
  kout = randi:k(1, kfq, 1 * 0.001 + iseed, 1)
  tablew kout, 1, itable
  kout = randi:k(1, kfq, 2 * 0.001 + iseed, 1)
  tablew kout, 2, itable
  kout = randi:k(1, kfq, 3 * 0.001 + iseed, 1)
  tablew kout, 3, itable
  kout = randi:k(1, kfq, 4 * 0.001 + iseed, 1)
  tablew kout, 4, itable
  kout = randi:k(1, kfq, 5 * 0.001 + iseed, 1)
  tablew kout, 5, itable
  kout = randi:k(1, kfq, 6 * 0.001 + iseed, 1)
  tablew kout, 6, itable
  kout = randi:k(1, kfq, 7 * 0.001 + iseed, 1)
  tablew kout, 7, itable
  kout = randi:k(1, kfq, 8 * 0.001 + iseed, 1)
  tablew kout, 8, itable
  kout = randi:k(1, kfq, 9 * 0.001 + iseed, 1)
  tablew kout, 9, itable
  kout = randi:k(1, kfq, 10 * 0.001 + iseed, 1)
  tablew kout, 10, itable
  kout = randi:k(1, kfq, 11 * 0.001 + iseed, 1)
  tablew kout, 11, itable
  kout = randi:k(1, kfq, 12 * 0.001 + iseed, 1)
  tablew kout, 12, itable
  kout = randi:k(1, kfq, 13 * 0.001 + iseed, 1)
  tablew kout, 13, itable
  kout = randi:k(1, kfq, 14 * 0.001 + iseed, 1)
  tablew kout, 14, itable
  kout = randi:k(1, kfq, 15 * 0.001 + iseed, 1)
  tablew kout, 15, itable

  sig:a = rand:a(0.305, 0.5, 1)
  sig = butlp(sig, 5000)
  sig = dconv:a(sig, size, itable)

  outall sig * 0.5
endin
</CsInstruments>
<CsScore>
i 1 0 10
e
</CsScore>
</CsoundSynthesizer>
