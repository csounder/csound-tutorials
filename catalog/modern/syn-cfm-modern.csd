<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// syn-cfm-modern.csd: Two Oscillators Bend Each Other
// Unknown author. From The Csound Catalog: Catalog 3.0: Synthesis. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 16384, 10, 1, 0)

ga1@global:a init 0
ga2@global:a init 0

instr 101
  dur:i = p3
  amp:i = p4
  frq1:i = p5
  frq2:i = p6
  dx1a:i = p7
  dx1b:i = p8
  dx2a:i = p9
  dx2b:i = p10
  ndx1:k = line:k(dx1a, dur, dx1b)
  ndx2:k = line:k(dx2a, dur, dx2b)
  env:k = linen:k(amp, 0.05, dur, 0.2)
  a1:a, a2:a crossfm frq1, frq2, ndx1, ndx2, 1, 1, 1
  a1 = a1 * env
  a2 = a2 * env
  outs a1, a2
  ga1 = ga1 + a1
  ga2 = ga2 + a2
endin

instr 1000
  denorm ga1, ga2
  aL:a, aR:a freeverb ga1, ga2, 0.5, 0.35, sr, 0
  outs aL, aR
  ga1 = 0
  ga2 = 0
endin
</CsInstruments>
<CsScore>
i 101  0 15.1 0.2 440 557 3.5 -0.25 4.8 -6.45
i 1000 0 16
e
</CsScore>
</CsoundSynthesizer>
