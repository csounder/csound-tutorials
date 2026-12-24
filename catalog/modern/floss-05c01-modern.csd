<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// floss-05c01-modern.csd: Three Lowpass Filters
// Iain McCurdy. From The Csound Catalog: Csound FLOSS Manual. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// Example by Iain McCurdy

instr 1
  Sig:a = vco2(0.5, 150)          // input signal is a sawtooth waveform
  kcf:k = expon:k(10000, p3, 20)  // descending cutoff frequency
  Sig = tone(Sig, kcf)            // filter audio signal
  outall Sig                      // filtered audio sent to output
endin

instr 2
  Sig:a = vco2(0.5, 150)          // input signal is a sawtooth waveform
  kcf:k = expon:k(10000, p3, 20)  // descending cutoff frequency
  Sig = butlp(Sig, kcf)           // filter audio signal
  outall Sig                      // filtered audio sent to output
endin

instr 3
  Sig:a = vco2(0.5, 150)          // input signal is a sawtooth waveform
  kcf:k = expon:k(10000, p3, 20)  // descending cutoff frequency
  Sig = moogladder(Sig, kcf, 0.9) // filter audio signal
  outall Sig                      // filtered audio sent to output
endin
</CsInstruments>
<CsScore>
// 3 notes to demonstrate each filter in turn
i 1 0 3  // tone
i 2 4 3  // butlp
i 3 8 3  // moogladder
e
</CsScore>
</CsoundSynthesizer>
