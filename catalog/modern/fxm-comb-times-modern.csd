<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// fxm-comb-times-modern.csd: The Same Comb, Shorter and Shorter
// Unknown author. From The Csound Catalog: Dr.B's Models: Effects and Space. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

instr 1
  loop:i = 1 / p6
  time:i = p5
  env:k = linen:k(1, 0.05, p3, 0.1)
  // a1      soundin   5
  a1:a = diskin2:a("fox.wav", 1, 0, 1)  // the live input
  a2:a = comb(a1 * 0.8 * p4 * env, time, loop, 0)
  outall (a1 + a2) * 0.76
endin
</CsInstruments>
<CsScore>
//p1 p2 p3 p4 p5 p6
i 1  0  8  1  2  .1
s
i 1 0 8 1 2 .05
s
i 1 0 8 1 2 .01
s
i 1 0 8 1 2 .005
s
i 1 0 8 1 2 .001
s
i 1 0 8 1 2 1.5
</CsScore>
</CsoundSynthesizer>
