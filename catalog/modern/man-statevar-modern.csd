<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// man-statevar-modern.csd: State Variable Filter
// Csound Reference Manual. From The Csound Catalog: Csound Reference Manual. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 16384, 10, 1)  // sine wave

instr 1

  env:k = linseg:k(0, 0.1, 1, p3 - 0.2, 1, 0.1, 0)  // declick envelope
  sig:a = buzz(0.6 * env, 100, 100, 1)
  kf:k = expseg:k(100, p3 / 2, 5000, p3 / 2, 1000)  // envelope for filter cutoff
  ahp:a, alp:a, abp:a, abr:a statevar sig, kf, 4
  outs alp * 0.88, ahp * 0.88                       // lowpass left, highpass right

endin
</CsInstruments>
<CsScore>
i 1 0 5
e
</CsScore>
</CsoundSynthesizer>
