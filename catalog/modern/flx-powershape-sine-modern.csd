<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// flx-powershape-sine-modern.csd: Powershape on a Sine
// Joachim Heintz. From The Csound Catalog: Csound FLOSS Manual, Newer Examples. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

instr Powershape
  Amp:i = 0.2
  Freq:i = 300
  aIn:a = poscil:a(Amp, Freq)
  fullscale:i = Amp
  ShapeAmount:k = linseg:k(1, 1.5, 1, 0.5, p4, 1.5, p4, 0.5, p5)
  aOut:a = powershape(aIn, ShapeAmount, fullscale)
  outs aOut * 4.3, aOut * 4.3
endin
</CsInstruments>
<CsScore>
i "Powershape" 0 6 2.5 50
i "Powershape" 7 6 0.5 0.1
</CsScore>
</CsoundSynthesizer>
