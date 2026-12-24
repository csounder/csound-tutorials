<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// fxm-amdf-modern.csd: A Sine Sings with the Voice
// Unknown author. From The Csound Catalog: Dr.B's Models: Effects and Space. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 16384, 10, 1)

instr 3                                  // Method 3 (from pitchamdf.csd)
  ain:a = diskin2:a("fox.wav", 1, 0, 1)  // the live input
  ain = dcblock(ain)
  sig:a = tone(ain, 1000)
  cps:k, amp:k pitchamdf sig, 150, 500, 200
  amp2:k = amp
  // Synthesize
  aout:a = oscil:a(amp2, cps, 1)
  env:a = linen:a(1, 0.01, p3, 0.246)
  aout = aout * env
  outs aout, aout
endin
</CsInstruments>
<CsScore>
// p1 p2 p3
// i# strt dur
i 3 0 20
</CsScore>
</CsoundSynthesizer>
