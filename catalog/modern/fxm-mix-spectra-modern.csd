<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// fxm-mix-spectra-modern.csd: The Louder Bin Wins
// Unknown author. From The Csound Catalog: Dr.B's Models: Effects and Space. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

gsin@global:i = ftgen(1, 0, 2048, 10, 1)

instr 1

  sig1:a = diskin2:a("fox.wav", 1)             // signal in 1
  sig2:a = oscil:a(0.3, 100, gsin)             // signal in 2
  fsig1:f = pvsanal(sig1, 1024, 256, 1024, 0)  // pvoc analysis
  fsig2:f = pvsanal(sig2, 1024, 256, 1024, 0)  // of both signals
  fsall:f = pvsmix(fsig1, fsig2)
  sig:a = pvsynth(fsall)
  outs sig, sig

endin
</CsInstruments>
<CsScore>
i 1 0 3
e
</CsScore>
</CsoundSynthesizer>
