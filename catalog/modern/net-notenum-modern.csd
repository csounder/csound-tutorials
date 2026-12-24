<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// net-notenum-modern.csd: High Notes Right, Low Notes Left
// Unknown author. From The Csound Catalog: Internet Collections. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 8192, 10, 1)

// I never came across this one, so in case anyone is thinking about
// {"notenumber" (here in cps) to panorama position}:
// this is a very easy way to get a full stereo image whithout having to
// add any special parameters
// orchestra

instr 1

  ipan:i = (0.0005681 * p4)  // multiplier:"notenumber"(CPS!) to pan
  // adapt for greater values:1/freq;(CPS)
  a1:a = oscil:a(0.366, p4, 1)
  outs a1 * ipan, a1 * (1 - ipan)

endin
</CsInstruments>
<CsScore>
// score

i 1 0 10 55
i 1 0 10 110
i 1 0 10 220
i 1 0 10 440
i 1 0 10 880
i 1 0 10 1760

e
</CsScore>
</CsoundSynthesizer>
