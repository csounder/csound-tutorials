<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// floss-03c19-modern.csd: Two Clicks per Second
// Joachim Heintz. From The Csound Catalog: Csound FLOSS Manual. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// example by joachim heintz

instr 1              // triggering instrument
  Trig:k = metro(2)  // outputs "1" twice a second
  if Trig == 1 then
  event "i", 2, 0, 1
  endif
endin

instr 2              // triggered instrument
  Sig:a = oscils(0.2, 400, 0)
  Env:a = transeg:a(1, p3, -10, 0)
  outs (Sig * Env) * 4.3, (Sig * Env) * 4.3
endin
</CsInstruments>
<CsScore>
i 1 0 10
</CsScore>
</CsoundSynthesizer>
