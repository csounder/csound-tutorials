<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// accci-50_11_1-modern.csd: Bands of Noise
// John-Philipp Gather. From The Csound Catalog: Amsterdam Catalog (ACCCI). Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab31@global:i = ftgen(31, 0, 512, 7, 0, 512, 1)

// accci:     50_11_1.orc
// timbre:    bands of noise
// synthesis: subtractive synthesis(50)
// continuous control cf and bw(11)
// glissandoing noise bands(1)
// source:    Dodge (1985)
// coded:     jpg 11/93

instr 1                                   // *****************************************************************
  dur:i = p3
  amp:i = p4
  mincfq:i = cpspch(p5)
  maxcfq:i = cpspch(p6)
  ratio:i = maxcfq / mincfq
  minbw:i = p7
  rangebw:i = p8

  cfq:k = expon:k(1, dur, ratio)          // control center frequency
  cfq = cfq * mincfq

  kbw:k = oscili:k(rangebw, 1 / dur, 31)  // control bw
  kbw = (kbw + minbw) * cfq

  anoise:a = rand:a(amp)                  // white noise
  a1:a = reson(anoise, cfq, kbw, 2)       // filter
  a1 = linen:a(a1, 0.1, dur, 0.1)
  outs a1, a1

endin
</CsInstruments>
<CsScore>
// ACCCI: 50_11_1.SCO
// coded: jpg 11/93

// GEN functions
// envelopes

// score

// center freq.... bandwidth......
//  start idur iamp iminpch imaxpch iminbw irangebw
i 1 0     4    .244 7.00    8.06    .05    .45
i 1 4     4    .244 7.07    10.00   .05    .45
i 1 8     6    .305 12.00   5.00    .05    .3

e
</CsScore>
</CsoundSynthesizer>
