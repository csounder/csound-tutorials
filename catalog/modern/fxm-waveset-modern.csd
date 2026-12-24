<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// fxm-waveset-modern.csd: Repeat Every Wave
// Unknown author. From The Csound Catalog: Dr.B's Models: Effects and Space. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

instr 1
  sig:a = diskin2:a("fox.wav", 1, 0, 1)  // the live input
  kline:k = line:k(1, p3, 40)
  a2:a = waveset(sig, kline)
  outall a2 * 0.85
endin
</CsInstruments>
<CsScore>
i 1 0 20 20
</CsScore>
</CsoundSynthesizer>
