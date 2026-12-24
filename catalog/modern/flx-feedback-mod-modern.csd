<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// flx-feedback-mod-modern.csd: Feedback in Frequency
// Alex Hofmann. From The Csound Catalog: Csound FLOSS Manual, Newer Examples. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

gSine@global:i = ftgen(0, 0, 8192, 10, 1)

instr feedback_PM
  CarFreq:k = 200
  FeedbackAmountEnv:k = linseg:k(0, 2, 0.2, 0.1, 0.3, 0.8, 0.2, 1.5, 0)
  AmpEnv:a = expseg:a(0.001, 0.001, 1, 0.3, 0.5, 8.5, 0.001)
  Phase:a = phasor:a(CarFreq)
  Carrier:a init 0  // init for feedback
  Carrier = tablei:a(Phase + (Carrier * FeedbackAmountEnv), gSine, 1, 0, 1)
  outs (Carrier * AmpEnv) * 0.85, (Carrier * AmpEnv) * 0.85
endin
</CsInstruments>
<CsScore>
i "feedback_PM" 0 9
</CsScore>
</CsoundSynthesizer>
