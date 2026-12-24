<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// man-crossfm-modern.csd: Two Oscillators That Modulate Each Other
// Csound Reference Manual. From The Csound Catalog: Csound Reference Manual. Modern (Csound 7) style.

sr = 44100
ksmps = 10
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 16384, 10, 1, 0)

instr 1
  dur:i = p3
  amp:i = p4
  frq1:i = p5
  frq2:i = p6
  ndx1:i = p7
  ndx2:i = p8
  env:k = linen:k(amp, 0.05, dur, 0.2)
  a1:a, a2:a crossfm frq1, frq2, ndx1, ndx2, 1, 1, 1
  outs a1 * env, a2 * env
endin

instr 2
  kx:k init 0.0
  kdx:k init 0.1
  dur:k init p4
  amp:k init p5
  ndx:k init 0
  kmax:k init p6
  fq1:k init 440.0
  fq2:k init 557.0
  nx1:k init 3.5
  nx2:k init 4.8
  event "i", 1, kx, dur, amp, fq1, fq2, nx1, nx2
  kx = kx + kdx
  nx1 = nx1 - 0.025
  nx2 = nx2 - 0.075
  ndx = ndx + 1
  if (ndx <= kmax) kgoto nextone
  turnoff
nextone:
endin
</CsInstruments>
<CsScore>
i 2 0    2   0.67 0.16 150
i 1 15.1 1.5 0.1  440  557 -0.25 -6.45 0.05 1.2
e
</CsScore>
</CsoundSynthesizer>
