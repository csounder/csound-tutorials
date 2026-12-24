<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// man-atonex-modern.csd: Atone in Layers
// Csound Reference Manual. From The Csound Catalog: Csound Reference Manual. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

instr 1                // unfiltered noise

  sig:a = rand:a(0.7)  // white noise
  outs sig * 0.79, sig * 0.79

endin

instr 2                // filtered noise

  sig:a = rand:a(0.7)
  khp:k = line:k(100, p3, 3000)
  filt:a = atonex(sig, khp, 32)

  // Clip the filtered signal's amplitude to 85 dB.
  a1:a = clip(filt, 2, ampdb(85))
  outs a1 * 0.79, a1 * 0.79
endin
</CsInstruments>
<CsScore>
i 1 0 2
i 2 2 2

e
</CsScore>
</CsoundSynthesizer>
