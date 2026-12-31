<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// man-atone-modern.csd: Atone
// Csound Reference Manual. From The Csound Catalog: Csound Reference Manual. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

instr 1  // white noise

  sig:a = rand:a(1)
  outs (sig * 0.79)*0.202, (sig * 0.79)*0.202

endin

instr 2  // filtered noise

  sig:a = rand:a(1)
  khp:k init 4000
  sig = atone(sig, khp)
  outs (sig * 0.79)*0.202, (sig * 0.79)*0.202

endin
</CsInstruments>
<CsScore>
i 1 0 2
i 2 2 2
e
</CsScore>
</CsoundSynthesizer>
