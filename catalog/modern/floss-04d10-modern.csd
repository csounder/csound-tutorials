<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// floss-04d10-modern.csd: An Oscillator That Modulates Itself
// Alex Hofmann. From The Csound Catalog: Csound FLOSS Manual. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 1024, 10, 1)  // Sine wave for table 1

// written by Alex Hofmann (Mar. 2011)

instr 1             // feedback PM
  CarFreq:k = 200
  FeedbackAmountEnv:k = linseg:k(0, 2, 0.2, 0.1, 0.3, 0.8, 0.2, 1.5, 0)
  AmpEnv:a = expseg:a(0.001, 0.001, 1, 0.3, 0.5, 8.5, 0.001)
  Phase:a = phasor:a(CarFreq)
  Carrier:a init 0  // init for feedback
  Carrier = tablei:a(Phase + (Carrier * FeedbackAmountEnv), 1, 1, 0, 1)
  outs (Carrier * AmpEnv) * 0.85, (Carrier * AmpEnv) * 0.85
endin
</CsInstruments>
<CsScore>
i 1 0 9
</CsScore>
</CsoundSynthesizer>
