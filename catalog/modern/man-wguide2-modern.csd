<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// man-wguide2-modern.csd: Two Waveguides
// Csound Reference Manual. From The Csound Catalog: Csound Reference Manual. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

instr 1

  aout:a = diskin2:a("beats.wav", 1, 0, 1)  // in signal
  freq1:a = line:a(100, p3, 2000)
  freq2:a = line:a(1200, p3, p4)            // vary second frequency in the score
  cutoff1:k = 3000
  cutoff2:k = 1500
  feedback1:k = 0.25                        // the sum of the two feedback
  feedback2:k = 0.25                        // values should not exceed 0.5
  sig:a = wguide2(aout, freq1, freq2, cutoff1, cutoff2, feedback1, feedback2)
  sig = dcblock2(sig)                       // get rid of DC
  outs sig * 0.44, sig * 0.44

endin
</CsInstruments>
<CsScore>
i 1 0 8 1200  // freqency of afreq2 remains the same
i 1 9 8 100  // freqency of afreq2 gets lower
e
</CsScore>
</CsoundSynthesizer>
