<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// jou-cross-fm-2-modern.csd: Eighty Seconds of Cross Phase Modulation
// François Pinot. From The Csound Catalog: The Csound Journal. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 16384, 10, 1)
Tab2@global:i = ftgen(2, 0, 16384, 10, 1000, 0, 333.333, 0, 200, 0, 142.857, 0, 111.111, 0, 90.909, 0, 76.923, 0, 66.667, 0, 58.824, 0, 52.632, 0)
Tab3@global:i = ftgen(3, 0, 16384, 10, 1000, 0, 111.111, 0, 40, 0, 20.408, 0, 12.346, 0, 8.264, 0, 5.917, 0, 4.444, 0, 3.46, 0, 2.77, 0)
Tab4@global:i = ftgen(4, 0, 16384, 10, 1000, 500, 333.333, 250, 200, 166.667, 142.857, 125, 111.111, 100, 90.909, 83.333, 76.923, 71.429, 66.667, 62.5, 58.824, 55.556, 52.632, 50)

instr 1999  // the end
  event_i "e", 0, 30
endin

instr 2
  dur:i = p3
  amp:i = p4
  fq1a:i = p5
  fq1b:i = p6
  fq2a:i = p7
  fq2b:i = p8
  nx1a:i = p9
  nx1b:i = p10
  nx2a:i = p11
  nx2b:i = p12
  cpsa:i = p13
  cpsb:i = p14
  fn1:i = p15
  fn2:i = p16
  phs1:i = p17
  phs2:i = p18
  frq1:k = line:k(fq1a, dur, fq1b)
  frq2:k = line:k(fq2a, dur, fq2b)
  ndx1:k = line:k(nx1a, dur, nx1b)
  ndx2:k = line:k(nx2a, dur, nx2b)
  cps:k = line:k(cpsa, dur, cpsb)
  env:k = linen:k(amp, 5, dur, 15)
  a1:a, a2:a crosspm frq1, frq2, ndx1, ndx2, cps, fn1, fn2, phs1, phs2
  outs a1 * env, a2 * env
endin
</CsInstruments>
<CsScore>
i 1999 0 30  // stops after 30 seconds
// sine wave
// pseudo square wave
// pseudo triangle wave
// pseudo sawtooth wave

i 2 0    40    0.4 55 109 109.927 55.927 0.576 1.576 0.759 1.759 1 1 4 4 0 0
i 2 0.05 39.95 0.4 55 109 109.927 55.927 0.576 1.576 0.759 1.759 1 1 4 4 0 0
</CsScore>
</CsoundSynthesizer>
