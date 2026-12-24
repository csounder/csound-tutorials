<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// fxm-eq-coefficients-modern.csd: All the Equalizers from One Formula
// Josep M. Comajuncosas. From The Csound Catalog: Dr.B's Models: Effects and Space. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

instr 1
  // audio EQ biquad based on robert bristow-johnsons comp.dsp post
  // ported to csound by josep m comajuncosas / AUG99

  iN:i = 1       // filter number, for a bank of n filters set in=0,1,2...n

  // ainput         rand      8000
  input:a = diskin2:a("dl_break2.aif", 1, 1)
  filterType:i = p4
  // 1= LPF 2= HPF 3= BPF 4= notch 5= peakingeq 6= lowshelf 7= highshelf
  freq:k = p5
  // frequency (center or corner freq., or shelf midpoint freq.
  // depending on the filter type)
  kQ:k = p6      // q of the filter
  kS:k = p7      // shelf slope parameter for shelving filters.
  // when s=1 the shelf slope is as steep as you can get it
  // and remain monotically increasing or decreasing gain with frequency
  dBgain:k = p8  // for shelving & peaking filters

  ipi:i = 3.14159265359
  kA:k = 10^(dBgain / 40)
  omega:k = 2 * ipi * freq / sr
  kcs:k = cos(omega)
  ksn:k = sin(omega)
  kQ = kQ
  alpha:k = ksn * sinh(1 / (2 * kQ))
  beta:k = sqrt((kA^2 + 1) / kS - (kA - 1)^2)

  if filterType == 1 goto LPF
  if filterType == 2 goto HPF
  if filterType == 3 goto BPF
  if filterType == 4 goto Notch
  if filterType == 5 goto PeakingEQ
  if filterType == 6 goto lowShelf
  if filterType == 7 goto highShelf
  turnoff

LPF:
  kb0:k = (1 - kcs) / 2
  kb1:k = 1 - kcs
  kb2:k = (1 - kcs) / 2
  ka0:k = 1 + alpha
  ka1:k = -2 * kcs
  ka2:k = 1 - alpha
  goto iNend
HPF:
  kb0 = (1 + kcs) / 2
  kb1 = -1 - kcs
  kb2 = (1 + kcs) / 2
  ka0 = 1 + alpha
  ka1 = -2 * kcs
  ka2 = 1 - alpha
  goto iNend
BPF:
  kb0 = alpha
  kb1 = 0
  kb2 = -alpha
  ka0 = 1 + alpha
  ka1 = -2 * kcs
  ka2 = 1 - alpha
  goto iNend
Notch:
  kb0 = 1
  kb1 = -2 * kcs
  kb2 = 1
  ka0 = 1 + alpha
  ka1 = -2 * kcs
  ka2 = 1 - alpha
  goto iNend
PeakingEQ:
  kb0 = 1 + alpha * kA
  kb1 = -2 * kcs
  kb2 = 1 - alpha * kA
  ka0 = 1 + alpha / kA
  ka1 = -2 * kcs
  ka2 = 1 - alpha / kA
  goto iNend
lowShelf:
  kb0 = kA * ((kA + 1) - (kA - 1) * kcs + beta * ksn)
  kb1 = 2 * kA * ((kA - 1) - (kA + 1) * kcs)
  kb2 = kA * ((kA + 1) - (kA - 1) * kcs - beta * ksn)
  ka0 = (kA + 1) + (kA - 1) * kcs + beta * ksn
  ka1 = -2 * ((kA - 1) + (kA + 1) * kcs)
  ka2 = (kA + 1) + (kA - 1) * kcs - beta * ksn
  goto iNend
highShelf:
  kb0 = kA * ((kA + 1) + (kA - 1) * kcs + beta * ksn)
  kb1 = -2 * kA * ((kA - 1) + (kA + 1) * kcs)
  kb2 = kA * ((kA + 1) + (kA - 1) * kcs - beta * ksn)
  ka0 = (kA + 1) - (kA - 1) * kcs + beta * ksn
  ka1 = 2 * ((kA - 1) - (kA + 1) * kcs)
  ka2 = (kA + 1) - (kA - 1) * kcs - beta * ksn
iNend:

  aout:a = biquad(input, kb0, kb1, kb2, -ka0, -ka1, -ka2)

  outall aout * 0.29
endin
</CsInstruments>
<CsScore>
// p4=FILTER TYPE
// 1= lpf 2= hpf 3= bpf 4= notch 5= peakingeq 6= lowshelf 7= highshelf
// p5=KFREQ
// P6=q of the filter. in lpf&hpf it behaves like a resonance control
// Be careful:it will affect the amplitude!
// p7 =S (FOR SHELVING FILTERS)
// P8=dbgain (for peaking & shelving filters)

i 1 0 2 1 100  1  0 0
i 1 + . 1 500  1  0 0
i 1 + . 1 1000 1  0 0
i 1 + . 1 1000 5  0 0
i 1 + 4 2 1000 15 0 0
s
i 1 0 2 2 10000 1  0 0
i 1 + . 2 5000  1  0 0
i 1 + . 2 1000  1  0 0
i 1 + . 2 1000  5  0 0
i 1 + 4 2 1000  15 0 0
s
i 1 0 2 3 100  1  0 0
i 1 + . 3 1000 1  0 0
i 1 + . 3 5000 1  0 0
i 1 + . 3 5000 5  0 0
i 1 + 4 3 5000 15 0 0
s
i 1 0 2 4 10000 1  0 0
i 1 + . 4 5000  1  0 0
i 1 + . 4 1000  1  0 0
i 1 + . 4 1000  5  0 0
i 1 + 4 4 1000  15 0 0
e
</CsScore>
</CsoundSynthesizer>
