<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// syn-drummodel-drum-march-modern.csd: A March for Snare and Drums
// Unknown author. From The Csound Catalog: Catalog 3.0: Synthesis. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

instr 1  // hihat

  len:i = p3
  iamp:i = p4

  cutfreq:k = expon:k(10000, 0.1, 2500)
  aamp:a = expon:a(iamp, 0.1, 10)
  arand:a = rand:a(aamp)
  lp1:a = butterlp(arand, cutfreq)
  lp2:a = butterlp(lp1, cutfreq)
  hp1:a = butterhp(lp2, 3500)
  sigpre:a = butterhp(hp1, 3500)
  sig:a = linen:a((sigpre + arand / 2), 0, len, 0.05)

  outs sig / 69719, sig / 69719
endin

instr 2  // snare
  cps0:i = 147
  amp:i = p4 * 0.7

  cps1:i = 2.0 * cps0

  cps:k = port(cps0, 0.007, cps1)
  cpsx:k = cps * 1.5

  fmd:k = port(0.0, 0.01, 0.7)
  env1:a = expon:a(1.0, 0.03, 0.5)
  kenv2:k = port(1.0, 0.008, 0.0)
  aenv2:a = interp(kenv2)
  env3:a = expon:a(1.0, 0.025, 0.5)

  a_:a = oscili:a(1.0, cps, 1)
  a1:a = oscili:a(1.0, cps * (1.0 + a_ * fmd), 1)
  a_ = oscili:a(1.0, cpsx, 1)
  a2:a = oscili:a(1.0, cpsx * (1.0 + a_ * fmd), 1)

  a3:a = unirand:a(2.0)
  a3 = a3 - 1.0
  a3 = butterbp(a3, 5000, 7500)
  a3 = a3 * aenv2

  a0:a = a1 + a2 * env3 + a3 * 1.0
  a0 = a0 * env1

  outs (a0 * amp) / 69719, (a0 * amp) / 69719
endin

instr 3  // kick
  amp:i = p4

  k1:k = expon:k(120, 0.2, 50)
  k2:k = expon:k(500, 0.4, 200)
  a1:a = oscil:a(amp, k1, 1)
  a2:a = reson(a1, k2, 50)
  a3:a = butterlp(a2 + a1, k1, 1)
  a4:a = butterlp(a3, k1, 1)
  a5:a = butterlp(a4, 2500, 1)
  a6:a = butterhp(a5, 50)
  a7:a = butterhp(a6, 50)
  a8:a = linen:a(a7, 0.01, p3, 0.2)

  outs a8 / 69719, a8 / 69719
endin

instr 4
  frq:i = cpspch(p5)
  len:i = p3
  amp:i = p4

  k2:k = expseg:k(3000, 0.08, 9000, len, 1)

  sweep:k = k2 - 3000

  a1:a = oscil:a(amp * 0.40, frq * 0.998 - 0.12, 2)
  a2:a = oscil:a(amp * 0.40, frq * 1.002 - 0.12, 1)
  a3:a = oscil:a(amp * 0.40, frq * 1.002 - 0.12, 2)
  a4:a = oscil:a(amp * 0.70, frq - 0.24, 1)

  all:a = a1 + a2 + a3 + a4
  a6:a = butterlp(all, sweep)
  a8:a = butterlp(a6, sweep)
  a9:a = butterhp(a8, 65)
  a10:a = butterhp(a9, 65)
  a11:a = butterlp(a10, 1000)
  sig:a = linen:a(a11, p6, len, p7)
  outs sig / 69719, (1 - sig) / 69719
endin
</CsInstruments>
<CsScore>
// http://www.united-trackers.org/resources/theory/percussive_theory.htm
f 1 0 65536 10 1
f 2 0 2048 10 1 1 1 1 .7 .5 .3 .1  // pulse

r 4
i 1 0    0.25 5000
i 1 0.25 0.25 5000
i 1 0.5  0.25 5000
i 1 0.75 0.25 5000
i 1 1    0.25 5000
i 1 1.25 0.25 5000
i 1 1.5  0.25 5000
i 1 1.75 0.25 5000
i 1 2    0.25 5000
i 1 2.25 0.25 5000
i 1 2.5  0.25 5000
i 1 2.75 0.25 5000
i 1 3    0.25 5000
i 1 3.25 0.25 5000
i 1 3.5  0.25 5000
i 1 3.75 0.25 5000

i 2 0.5 1  5000
i 2 1.5 1  5000
i 2 2.5 1  5000
i 2 3.5 .5 5000

i 3 0     0.25 100
i 3 0.375 0.25 100
i 3 0.75  0.25 100
i 3 1.25  0.25 100
i 3 2     0.25 100
i 3 2.375 0.25 100
i 3 2.75  0.25 100
i 3 3.25  0.25 100
i 3 3.75  0.25 100

i 4 0     0.25 5000 6.00 .02 .01
i 4 0.375 0.25 .    6.03 .   .
i 4 0.75  0.25 .    6.05 .   .
i 4 1.25  0.25 .    6.06 .   .
i 4 2     0.25 .    6.07 .   .
i 4 2.375 0.25 .    6.04 .   .
i 4 2.75  0.25 .    6.10 .   .
i 4 3.25  0.25 .    6.08 .   .
i 4 3.75  0.25 5500 6.07 .   .
s

i 1 0 0.25 5000
i 2 0 1    5000
i 3 0 0.25 100
i 4 0 3.85 5000 6.00 .02 .01
s
</CsScore>
</CsoundSynthesizer>
