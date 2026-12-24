<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// man-resonx-modern.csd: Reson in Layers
// Csound Reference Manual. From The Csound Catalog: Csound Reference Manual. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

instr 1                                          // unfiltered noise

  env:k = linseg:k(0, p3 * 0.5, 1, p3 * 0.5, 0)  // envelope
  sig:a = rand:a(0.7)                            // white noise
  outs (sig * env) * 0.64, (sig * env) * 0.64

endin

instr 2                                          // filtered noise

  env:k = linseg:k(0, p3 * 0.5, 1, p3 * 0.5, 0)  // envelope
  sig:a = rand:a(0.7)
  kcf:k = line:k(300, p3, 2000)
  filt:a = resonx(sig, kcf, 300, 4)
  sig = balance(filt, sig)
  outs (sig * env) * 0.64, (sig * env) * 0.64

endin
</CsInstruments>
<CsScore>
i 1 0 2
i 2 3 2

e
</CsScore>
</CsoundSynthesizer>
