<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// bks-modfm-resonance-modern.csd: Resonance without a Filter
// Victor Lazzarini. From The Csound Catalog: Books: Zucco and Lazzarini. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 2048, 10, 1)
Tab2@global:i = ftgen(2, 0, 8, -2, 0, 5, 10, 0, 9, 2, 7, 5)
Tab4@global:i = ftgen(4, 0, 131072, 7, 0, 10000, 1, 121072, 0)

// by Victor Lazzarini

ifn:i = ftgen(3, 0, 131072, "exp", 0, -14, 1)

opcode ModFM(amp:k, kfo:k, kfc:k, kbw:k, itab:i):a

  itm:i = 14
  cor:i = 4.*exp(-1)

  // ktrig changed kbw,kfo
  // if ktrig == 1 then
  k2:k = exp(-kfo / (0.29 * kbw * cor))
  kg2:k = 2 * sqrt(k2) / (1.-k2)
  ndx:k = kg2 * kg2 / 2.
  // endif

  aph:a = phasor:a(kfo)
  acos:a = tablei:a(aph, 1, 1, 0.25, 1)

  kf:k = kfc / kfo
  fin:k = int(kf)
  ka:k = kf - fin

  aexp:a = table:a(ndx * (1 - acos) / itm, 3, 1)
  exp2:a = exp:a(-ndx * (1 - acos))
  // printk 1, k(aexp)*1000
  // printk 1, k(aexp2)*1000

  off:i = 0.25
  cos1:a = tablei:a(aph * fin, itab, 1, off, 1)
  cos2:a = tablei:a(aph * (fin + 1), itab, 1, off, 1)
  sig:a = (ka * cos2 + (1 - ka) * cos1) * aexp

  xout sig * amp

endop

instr 1

  low:i = p5
  bas:i = p6 / 8
  iamp:i = p4

  kph:k = phasor:k(bas / 16)
  kamp:k = table:k(-kph * 128, 4, 1, 0.05, 1)
  mod:k = table:k(kph, 1, 1, p8, 1)
  frq:k = table:k(kph, 2, 1, 0, 1)
  kint:k = table:k(kph * 16, 2, 1, 0, 1)

  mod = ((mod + 1) / 2) * low * 20 + low * 4
  frq = pow:k(2, frq / 12)
  kfo:k = frq * low
  kp:k = pow:k(2, kint / 12)
  kfo = port(kp * kfo, 0.01)

  a3:a = ModFM(iamp, kfo, mod, (mod - kfo) * 2, 1)
  k1:k = portk(kamp, 0.01)

  fade:k = linseg:k(0, 3, 1, p3 - 6, 1, 3, 0)

  outs (a3 * k1 * (1 - p7) * fade) / 32768, (a3 * k1 * p7 * fade) / 32768

endin
</CsInstruments>
<CsScore>
// f3 0 131072 "exp" 0 -14 1

i 1 0 38 10000 200 8 0 0.75

i 1 0 39 10000 400 8.025 0.25 0.75
i 1 0 40 10000 200 8.05  0.5  0.75
i 1 0 41 10000 400 8.075 0.75 0.75
i 1 0 43 10000 200 8.1   1    0.75

i 1 20 40 10000 100 8     0    0
i 1 20 38 10000 200 8.025 0.25 0.25
i 1 20 39 10000 400 8.05  0.5  0.5
i 1 20 40 10000 200 8.075 0.75 0.75
i 1 20 41 10000 100 8.1   1    0
</CsScore>
</CsoundSynthesizer>
