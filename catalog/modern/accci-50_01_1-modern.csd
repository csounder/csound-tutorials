<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// accci-50_01_1-modern.csd: Filtered Noise
// John-Philipp Gather. From The Csound Catalog: Amsterdam Catalog (ACCCI). Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// accci:     50_01_1.orc
// timbre:    bands of noise
// synthesis: subtractive synthesis(50)
// basic design(01)
// RAND source(1)
// coded:     jpg 11/93

instr 1                              // *****************************************************************
  dur:i = p3
  amp:i = p4
  cfq:i = cpspch(p5)
  ibw:i = p6 * cfq

  anoise:a = rand:a(amp)             // white noise
  a1:a = reson(anoise, cfq, ibw, 2)  // filter
  a1 = linen:a(a1, 0.1, dur, 0.1)
  outs a1, a1

endin
</CsInstruments>
<CsScore>
// ACCCI: 50_01_1.SCO
// coded: jpg 11/93

// score

//  start idur iamp ipch  iperc
i 1 0     1    .244 11.00 .05
i 1 1.1   .    .    10.00 .
i 1 2.3   8    .    9.00  .
i 1 3     2    .122 10.07 .
i 1 3     2    .153 8.00  .
i 1 3     2    .107 12.04 .
i 1 6     .3   .122 14.07 .
i 1 6     .    .153 13.00 .
i 1 6     .    .107 13.04 .
i 1 6.3   .4   .122 10.07 .
i 1 6.3   .    .153 9.00  .
i 1 6.3   .    .107 11.04 .
i 1 8.1   1    .305 11.04 .

e
</CsScore>
</CsoundSynthesizer>
