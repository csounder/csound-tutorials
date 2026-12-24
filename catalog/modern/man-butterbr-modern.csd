<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// man-butterbr-modern.csd: Butterworth Band-Reject
// Csound Reference Manual. From The Csound Catalog: Csound Reference Manual. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

instr 1                              // White noise

  sig:a = rand:a(0.5)
  outs sig * 0.84, sig * 0.84

endin

instr 2                              // filtered noise

  sig:a = rand:a(0.7)
  abr:a = butterbr(sig, 3000, 2000)  // center frequency = 3000, bandwidth = +/- (2000)/2, so 2000-4000
  outs abr * 0.84, abr * 0.84

endin
</CsInstruments>
<CsScore>
i 1 0   2
i 2 2.5 2

e
</CsScore>
</CsoundSynthesizer>
