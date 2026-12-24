<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// floss-05c04-modern.csd: A Comb That Tightens
// Iain McCurdy. From The Csound Catalog: Csound FLOSS Manual. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// Example by Iain McCurdy

instr 1
  // generate an input audio signal (noise impulses)
  Env:k = loopseg(1, 0, 0, 1, 0.005, 1, 0.0001, 0, 0.9949, 0) // repeating amplitude envelope
  Sig:a = pinkish(Env * 0.6)                              // pink noise signal - repeating amplitude envelope applied

  // apply comb filter to input signal
  rvt:k = linseg:k(0.1, 5, 2)                             // reverb time envelope for comb filter
  lpt:a = expseg:a(0.005, 5, 0.005, 6, 0.0005, 10, 0.1, 1, 0.1) // loop time envelope for comb filter - using an a-rate variable here will produce better results
  Res:a = vcomb(Sig, rvt, lpt, 0.1)                       // comb filter
  outall Res * 0.47                                       // comb filtered audio sent to output
endin
</CsInstruments>
<CsScore>
i 1 0 25
e
</CsScore>
</CsoundSynthesizer>
