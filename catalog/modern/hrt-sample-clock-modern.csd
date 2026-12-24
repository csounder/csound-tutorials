<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// hrt-sample-clock-modern.csd: A Clock Starts Notes
// Unknown author. From The Csound Catalog: Dr.B's Models: Triggers, Toggles and Tools. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

instr 1  // Schedkwhen Generator

  clock:k = lfo:k(1, 2, 3)
  trig:k = trigger(clock, 0.5, 0)
  schedkwhen trig, 0, 0, 2, 0, 0.1

endin

instr 2  // 32-Bit LFO

  amp:k = linseg:k(0, 0.01, 5000, p3 - 0.01, 0)
  freq:i = rnd31:i(440, 0)
  a1:a = lfo:a(amp, 880 + freq)
  outall a1 / 5851

endin
</CsInstruments>
<CsScore>
i 1 0 40
e
</CsScore>
</CsoundSynthesizer>
