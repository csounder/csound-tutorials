<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// flx-one-bin-moves-modern.csd: Four Bands Become Oscillators
// Joachim Heintz. From The Csound Catalog: Csound FLOSS Manual, Newer Examples. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

instr SingleBin
  iBin:i = p4  // bin number
  Sig:a = diskin:a("fox.wav")
  fSig:f = pvsanal(Sig, 1024, 256, 1024, 1)
  Amp:k, Freq:k pvsbin fSig, iBin
  aBin:a = poscil:a(port(Amp, 0.01), Freq)
  aBin *= iBin / 10
  outs aBin, aBin
endin

instr FourBins
  iCount:i = 1
  while iCount < 5 do
  schedule("SingleBin", 0, 3, iCount * 10)
  iCount += 1
  od
endin

instr SlidingBins
  kBin:k = randomi:k(1, 50, 200, 3)
  Sig:a = diskin:a("fox.wav")
  fSig:f = pvsanal(Sig, 1024, 256, 1024, 1)
  Amp:k, Freq:k pvsbin fSig, int(kBin)
  aBin:a = poscil:a(port(Amp, 0.01), Freq)
  aBin *= kBin / 10
  outs aBin, aBin
endin
</CsInstruments>
<CsScore>
i "SingleBin"   0  3 10
i .             +  . 20
i .             +  . 30
i .             +  . 40
i "FourBins"    13 3
i "SlidingBins" 17 3
</CsScore>
</CsoundSynthesizer>
