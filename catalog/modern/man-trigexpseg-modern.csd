<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// man-trigexpseg-modern.csd: An Envelope You Can Start Again
// Csound Reference Manual. From The Csound Catalog: Csound Reference Manual. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

instr 1
  Env:a = expseg:a(0.0001, 0.2, 1, 0.2, 0.5, 0.2, 0.7, 0.2, 0.0001)
  a1:a = oscili:a(Env, 400)
  outs a1 * 0.85, a1 * 0.85
endin

instr 2
  Trig:k = metro(1)
  Env:a = trigexpseg:a(Trig, 0.0001, 0.2, 1, 0.2, 0.5, 0.2, 0.7, 0.2, 0.0001)
  a1:a = oscili:a(Env, 400)
  outs a1 * 0.85, a1 * 0.85
endin
</CsInstruments>
<CsScore>
i 1 0 1
i 2 3 8
</CsScore>
</CsoundSynthesizer>
