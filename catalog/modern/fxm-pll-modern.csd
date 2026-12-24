<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// fxm-pll-modern.csd: Follow the Pitch with a Phase Lock
// Unknown author. From The Csound Catalog: Dr.B's Models: Effects and Space. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 65536, 10, 1)  // sine wave

instr 1

  kd:k = p4
  a1:a = diskin2:a(p5, 1, 0, 1)
  apitch:a, loc:a plltrack a1, kd
  krms:k = rms(a1)
  krms = port(krms, 0.01)
  sig:a = buzz(krms, apitch, 10, 1)
  outs sig, sig  // mix in some dry signal as well

endin
</CsInstruments>
<CsScore>
i 1 0 6 0.1 "sp_fox.wav"
i 1 7 6 0.3 "sp_fox.wav"  // more feedback
s
i 1 0 6 0.1 "mu_singFemale1.aif"
i 1 7 6 0.6 "mu_singFemale1.aif"  // more feedback
s
i 1 0 6 0.1 "mu_oboeScale.aif"
i 1 7 6 0.3 "mu_oboeScale.aif"  // more feedback

e
</CsScore>
</CsoundSynthesizer>
