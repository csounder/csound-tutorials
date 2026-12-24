<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// man-resony-modern.csd: Reson Bank
// Csound Reference Manual. From The Csound Catalog: Csound Reference Manual. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

instr 1                                          // unfiltered noise

  env:k = linseg:k(0, p3 * 0.5, 1, p3 * 0.5, 0)  // envelope
  sig:a = rand:a(0.7)                            // white noise
  outs (sig * env) * 0.51, (sig * env) * 0.51

endin

instr 2                                          // filtered noise

  sep:k = p4                                     // vary seperation of center frequency of filters in octaves
  env:k = linseg:k(0, p3 * 0.5, 1, p3 * 0.5, 0)  // envelope
  sig:a = rand:a(0.7)
  kbf:k = line:k(300, p3, 2000)                  // vary base frequency
  filt:a = resony(sig, kbf, 300, 4, sep)
  sig = balance(filt, sig)
  outs (sig * env) * 0.51, (sig * env) * 0.51

endin
</CsInstruments>
<CsScore>
i 1 0 2
i 2 3 2 1
i 2 6 2 3

e
</CsScore>
</CsoundSynthesizer>
