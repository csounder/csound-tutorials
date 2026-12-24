<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// bks-marimba-by-hand-modern.csd: A Marimba with Four Resonances
// Victor Lazzarini and others. From The Csound Catalog: Books: Zucco and Lazzarini. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

gcos@global:i = ftgen(0, 0, 8192, 11, 1)

opcode MyMarimba(dur:i, frq:i, amp:i):a
  // envelope
  k1:k = expseg:k(0.0001, 0.03, amp, dur - 0.03, 0.001)
  // anticlick
  k25:k = linseg:k(1, 0.03, 1, dur - 0.03, 3)
  // power to partials
  k10:k = linseg:k(2.25, 0.03, 3, dur - 0.03, 2)
  a1:a = gbuzz(k1 * k25, frq, k10, 0, 35, gcos)
  a2:a = reson(a1, 500, 50, 1)    // filt
  a3:a = reson(a2, 1500, 100, 1)  // filt
  a4:a = reson(a3, 2500, 150, 1)  // filt
  a5:a = reson(a4, 3500, 150, 1)  // filt
  a6:a = balance(a5, a1)
  xout a6
endop

instr 1
  ifq:i = cpspch(p4)
  sig:a = MyMarimba(20, ifq, p5)
  outall sig / 59578
endin
</CsInstruments>
<CsScore>
i 1 0  10 8.00 30000
i 1 4  .  8.02 30000
i 1 8  .  8.04 30000
i 1 12 .  8.05 30000
i 1 16 .  8.07 30000
i 1 20 .  8.09 30000
i 1 24 .  8.11 30000
i 1 28 .  9.00 30000
i 1 32 .  8.00 10000
i 1 32 .  8.04 10000
i 1 32 .  8.07 10000
</CsScore>
</CsoundSynthesizer>
