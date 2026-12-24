<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// man-butterbp-modern.csd: Butterworth Band-Pass
// Csound Reference Manual. From The Csound Catalog: Csound Reference Manual. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

instr 1                             // White noise signal

  sig:a = rand:a(0.6)
  outs sig, sig

endin

instr 2                             // filtered noise

  sig:a = rand:a(1)
  abp:a = butterbp(sig, 2000, 100)  // passing only 1950 to 2050 Hz
  outs abp, abp

endin
</CsInstruments>
<CsScore>
i 1 0   2
i 2 2.5 2
e
</CsScore>
</CsoundSynthesizer>
