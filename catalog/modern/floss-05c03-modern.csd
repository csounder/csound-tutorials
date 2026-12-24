<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// floss-05c03-modern.csd: Two Bandpass Filters
// Iain McCurdy. From The Csound Catalog: Csound FLOSS Manual. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// Example by Iain McCurdy

instr 1
  Sig:a = vco2(0.5, 150)          // input signal is a sawtooth waveform
  kcf:k = expon:k(20, p3, 10000)  // rising cutoff frequency
  Sig = reson(Sig, kcf, kcf * 0.1, 1) // filter audio signal
  outall Sig                      // send filtered audio to output
endin

instr 2
  Sig:a = vco2(0.5, 150)          // input signal is a sawtooth waveform
  kcf:k = expon:k(20, p3, 10000)  // rising cutoff frequency
  Sig = butbp(Sig, kcf, kcf * 0.1) // filter audio signal
  outall Sig                      // send filtered audio to output
endin

instr 3
  Sig:a = pinkish(0.5)            // input signal is pinkish
  kbw:k = expon:k(10000, p3, 8)   // contracting bandwidth
  Sig = reson(Sig, 5000, kbw, 2)  // filter audio signal
  outall Sig                      // send filtered audio to output
endin

instr 4
  Sig:a = pinkish(0.5)            // input signal is pinkish
  kbw:k = expon:k(10000, p3, 8)   // contracting bandwidth
  Sig = butbp(Sig, 5000, kbw)     // filter audio signal
  outall Sig                      // send filtered audio to output
endin
</CsInstruments>
<CsScore>
i 1 0  3  // reson - cutoff frequency rising
i 2 4  3  // butbp - cutoff frequency rising
i 3 8  6  // reson - bandwidth increasing
i 4 15 6  // butbp - bandwidth increasing
e
</CsScore>
</CsoundSynthesizer>
