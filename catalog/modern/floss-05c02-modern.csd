<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// floss-05c02-modern.csd: Three Highpass Filters
// Iain McCurdy. From The Csound Catalog: Csound FLOSS Manual. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// Example by Iain McCurdy

instr 1
  Sig:a = vco2(0.2, 150)          // input signal is a sawtooth waveform
  kcf:k = expon:k(20, p3, 20000)  // define envelope for cutoff frequency
  Sig = atone(Sig, kcf)           // filter audio signal
  outall Sig                      // filtered audio sent to output
endin

instr 2
  Sig:a = vco2(0.2, 150)          // input signal is a sawtooth waveform
  kcf:k = expon:k(20, p3, 20000)  // define envelope for cutoff frequency
  Sig = buthp(Sig, kcf)           // filter audio signal
  outall Sig                      // filtered audio sent to output
endin

instr 3
  Sig:a = vco2(0.03, 150)         // input signal is a sawtooth waveform
  kcf:k = expon:k(20, p3, 20000)  // define envelope for cutoff frequency
  Sig = bqrez(Sig, kcf, 30, 1)    // filter audio signal
  outall Sig                      // filtered audio sent to output
endin
</CsInstruments>
<CsScore>
// 3 notes to demonstrate each filter in turn
i 1 0  3  // atone
i 2 5  3  // buthp
i 3 10 3  // bqrez(mode 1)
e
</CsScore>
</CsoundSynthesizer>
