<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// net-king6-modern.csd: Pink and Blue
// King. From The Csound Catalog: Internet Collections. Modern (Csound 7) style.

sr = 44100
ksmps = 10
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 64, 2, 8.04, 5.07, 9.09, 7.10)
Tab2@global:i = ftgen(2, 0, 8192, 10, 0, 10, 0)
Tab3@global:i = ftgen(3, 0, 64, 2, 4.10, 10.09, 7.10, 9.09)
Tab4@global:i = ftgen(4, 0, 8192, 10, 10, 0, 10)
Tab5@global:i = ftgen(5, 0, 64, 2, 8.09, 9.01, 4.05, 10.03)
Tab6@global:i = ftgen(6, 0, 2049, 10, 7, 3, 0)
Tab7@global:i = ftgen(7, 0, 64, 2, 8.04, 5.02, 9.04, 10.07)
Tab8@global:i = ftgen(8, 0, 2049, 10, 0, 2.5, 5, 10, 0)
Tab9@global:i = ftgen(9, 0, 64, 2, 400, 40, 4, 0.4, 0.04)
Tab10@global:i = ftgen(10, 0, 64, 2, 10.05, 11.01, 10.05, 10.03)

// "pink and blue"

instr 1

  // voltage control amplifier
  rub:i = p4
  kline:k = linseg:k(1, 0.03, 1500, p3, 800, p3 / 2, 0)
  ramp:k = line:k(1, p3, 1011)

  // frequency modulator
  i1:i = p5
  slide:i = p7
  i2:i = p6
  k1:k = phasor:k(i1)
  k3:k = phasor:k(i2)
  pch:k = table:k(k1 * 4, 1)
  pch2:k = table:k(k1 * 4, 3)
  pch3:k = table:k(k1 * 4, 5)
  pch4:k = table:k(k3 * 4, 7)
  pch5:k = table:k(k3 * 4, 10)
  kbw:k = table:k(k1 * 4, 9)

  // voltage control oscilator
  a1:a = oscil:a(kline * slide, cpspch(pch * rub), 2)
  a2:a = oscil:a(kline, cpspch(pch2 * rub), 4)
  a3:a = oscil:a(kline, cpspch(pch * rub), 2)
  a3a:a = buzz(ramp, cpspch(pch3), 3, 6)
  k2:k = cpspch(pch4)
  krand:k = randh:k(1, 10)
  a4:a = oscil:a(kline, cpsoct(krand + k2), 8)
  a5:a = pluck(kline + 1500, cpspch(pch4), 1760, 0, 1)
  a6:a = pluck(kline + 1500, cpspch(pch5), 1760, 0, 1)

  // voltage control filter
  a3b:a = balance(a3a, a1)
  a4b:a = balance(a4, a1)
  a1l:a = a6 + a3b + a2
  a1r:a = a5 + a4b + a3
  left:a = balance(a1l, a1)
  sig1:a = tone(left, 440)
  right:a = balance(a1r, a1)
  sighi:a = atone(right, 440)
  sig2:a = reson(sighi, 1760, 2000)
  outs sig1 / 112993, sig2 / 112993
endin
</CsInstruments>
<CsScore>
t 0 180 4 150 6 90 8 60

// p1 p2 p3  p4  p5 p6        p7
// I on dur  rub      phase 1  phase 2  amp slide
i 1 0 8 4.58697  4 4 1
i 1 4 6 1.237475 2 1 >
i 1 6 5 3.5982   1 3 >
i 1 7 4 1.4      3 2 3
i 1 8 3 2.5868   2 5 1
</CsScore>
</CsoundSynthesizer>
