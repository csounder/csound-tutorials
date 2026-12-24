<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// fxm-one-minute-loop-modern.csd: Record and Loop at Once
// Unknown author. From The Csound Catalog: Dr.B's Models: Effects and Space. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

instr 1
  Mic:a = diskin2:a("fox.wav", 1, 0, 1)  // the live input
  sig:a, rec:k sndloop Mic, 1, 1, 0.6, 0.02
  outall ((Mic * 0.1) + sig) * 0.77
endin
</CsInstruments>
<CsScore>
i 1 0 30
</CsScore>
</CsoundSynthesizer>
