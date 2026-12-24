<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// jou-cross-fm-1-modern.csd: Cross Frequency Modulation
// François Pinot. From The Csound Catalog: The Csound Journal. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 16384, 10, 1)
Tab2@global:i = ftgen(2, 0, 16384, 10, 1000, 0, 333.333, 0, 200, 0, 142.857, 0, 111.111, 0, 90.909, 0, 76.923, 0, 66.667, 0, 58.824, 0, 52.632, 0)

instr 1999  // the end
  event_i "e", 0, 30
endin

instr 1
  dur:i = p3
  amp:i = p4
  frq1:i = p5
  frq2:i = p6
  nx1a:i = p7
  nx1b:i = p8
  nx2a:i = p9
  nx2b:i = p10
  cps:i = p11
  fn1:i = p12
  fn2:i = p13
  ndx1:k = line:k(nx1a, dur, nx1b)
  ndx2:k = line:k(nx2a, dur, nx2b)
  env:k = linen:k(amp, 0.05, dur, 0.2)
  a1:a, a2:a crossfm frq1, frq2, ndx1, ndx2, cps, fn1, fn2
  outs (a1 * env) * 0.85, (a2 * env) * 0.85
endin
</CsInstruments>
<CsScore>
i 1999 0 30  // stops after 30 seconds
// sine wave
// pseudo square wave

i 1 0.0   5    0.5 1465.604 652.350 2.854 0.749 0.752 4.491 1 1 1
i 1 4.6   6.4  0.5 1465.604 652.350 0.749 2.854 4.491 0.752 1 2 1
i 1 11.0  7    0.5 1465.604 652.350 2.854 0.749 0.752 4.491 1 1 1
i 1 17.44 8.56 0.5 1465.604 653.350 0.749 2.854 4.491 0.752 1 1 1
</CsScore>
</CsoundSynthesizer>
