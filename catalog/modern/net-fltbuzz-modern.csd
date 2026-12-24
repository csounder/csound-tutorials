<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// net-fltbuzz-modern.csd: Buzz through a Moving Filter
// Unknown author. From The Csound Catalog: Internet Collections. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 4096, 10, 1)

instr 1
  attack:i = 0.01
  irelease:i = 0.2
  white:i = 10000
  dur:i = p3
  iamp:i = ampdbfs(p4)
  fund:i = p5
  sweepstart:i = p6
  sweepend:i = p7
  bandwidth:i = p8
  noh:i = sr / 2 / fund  // creates a bandlimited pulse
  fun:i = 1

  kamp:k = linen:k(iamp, attack, dur, irelease)
  sweep:k = line:k(sweepstart, dur, sweepend)
  sig:a = buzz(1, fund, noh, fun)
  fltsig:a = reson(sig, sweep, bandwidth)
  rampsig:a = kamp * fltsig
  outall rampsig
endin
</CsInstruments>
<CsScore>
// buzzflt.sco

f 0 1
f 0 2
f 0 3
f 0 4
f 0 5

//  strt dur amp(dB) fndfrq stsweep ndsweep bndw
i 1 0    5   -22.8   200    650     650     100
i 1 0    5   -30.8   200    1100    1100    200
i 1 0    5   -35.8   200    2860    2860    600
i 1 0    5   -34.8   200    3300    3300    800
i 1 0    5   -41.8   200    4500    4500    900
e
</CsScore>
</CsoundSynthesizer>
