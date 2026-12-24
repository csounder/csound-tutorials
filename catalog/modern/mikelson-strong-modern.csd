<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// mikelson-strong-modern.csd: The Karplus-Strong Algorithm
// Hans Mikelson. From The Csound Catalog: Mikelson Collection. Modern (Csound 7) style.

sr = 44100
ksmps = 10
nchnls = 2
0dbfs = 1

// Physical Model 1 Karplus Strong Algorithm
// coded:  1/22/97 by Hans Mikelson

instr 1
  kcount:k init 0
  k1:k = (kcount <= 110 ? 1 : 0)
  a1:a = rand:a(p4)
  a2:a delayr 0.005
  a3:a = delay1(a2)
  delayw (a2 + a3) / 2 + a1 * k1
  outall a3
  kcount = kcount + 1
endin
</CsInstruments>
<CsScore>
// Begin Score
//  istart idur iamp
i 1 0      2    .305

e
</CsScore>
</CsoundSynthesizer>
