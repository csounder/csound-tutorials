<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// man-triglinseg-modern.csd: An Envelope with a Trigger
// Csound Reference Manual. From The Csound Catalog: Csound Reference Manual. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

instr 1
  Env:a = linseg:a(0, 0.2, 1, 0.2, 0.5, 0.2, 0.7, 0.2, 0)
  a1:a = oscili:a(Env, 400)
  outs a1 * 0.85, a1 * 0.85
endin

instr 2
  Trig:k = metro(1)
  Env:a = trigLinseg:a(Trig, 0, 0.2, 1, 0.2, 0.5, 0.2, 0.7, 0.2, 0)
  a1:a = oscili:a(Env, 400)
  outs a1 * 0.85, a1 * 0.85
endin
</CsInstruments>
<CsScore>
i 1 0 1
i 2 1 10
</CsScore>
</CsoundSynthesizer>
