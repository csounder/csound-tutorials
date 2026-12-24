<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// fxm-wide-delay-modern.csd: Wide with One Delay
// Unknown author. From The Csound Catalog: Dr.B's Models: Effects and Space. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

instr 1
  a1:a = diskin2:a("fox.wav", 1, 0, 1)  // the live input
  delt:a = a(10)
  amt:k = 0.3
  del:a = vdelayx(a1, delt * 0.001, 0.1, 4)
  aL:a = a1 + (del * amt)
  aR:a = a1 - (del * amt)
  outs aL * 0.76, aR * 0.76
endin
</CsInstruments>
<CsScore>
i 1 0 30
</CsScore>
</CsoundSynthesizer>
