<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// jou-live-transposition-modern.csd: Four Voices from One
// Joachim Heintz. From The Csound Catalog: The Csound Journal. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

instr transp
  // input from pd
  aIn:a = diskin2:a("fox.wav", 1, 0, 1)  // the live input
  // transform to frequency domain
  fIn:f = pvsanal(aIn, 1024, 256, 1024, 1)
  // transposition
  fTransp1:f = pvscale(fIn, cent(-600))
  fTransp2:f = pvscale(fIn, cent(-100))
  fTransp3:f = pvscale(fIn, cent(200))
  fTransp4:f = pvscale(fIn, cent(500))
  // back to time domain
  Transp1:a = pvsynth(fTransp1)
  Transp2:a = pvsynth(fTransp2)
  Transp3:a = pvsynth(fTransp3)
  Transp4:a = pvsynth(fTransp4)
  // panning
  aL1:a, aR1:a pan2 Transp1, 0.1
  aL2:a, aR2:a pan2 Transp2, 0.33
  aL3:a, aR3:a pan2 Transp3, 0.67
  aL4:a, aR4:a pan2 Transp4, 0.9
  aL:a = (aL1 + aL2 + aL3 + aL4) / 3
  aR:a = (aR1 + aR2 + aR3 + aR4) / 3
  // output to pd
  outs aL * 2.4, aR * 2.4
endin
</CsInstruments>
<CsScore>
i "transp" 0 36
</CsScore>
</CsoundSynthesizer>
