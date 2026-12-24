<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// man-svfilter-modern.csd: Resonant Filter with Three Outputs
// Csound Reference Manual. From The Csound Catalog: Csound Reference Manual. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 8192, 9, 1, 1, .25)

instr 1

  dur:i = p3
  ifreq:i = p4
  amp:i = p5
  lowamp:i = p6                                         // determines amount of lowpass output in signal
  highamp:i = p7                                        // determines amount of highpass output in signal
  bandamp:i = p8                                        // determines amount of bandpass output in signal
  iq:i = p9                                             // value of q

  harms:i = (sr * 0.4) / ifreq

  sig:a = gbuzz(0.4, ifreq, harms, 1, 0.9, 1)           // Sawtooth-like waveform
  kfreq:k = linseg:k(1, dur * 0.5, 4000, dur * 0.5, 1)  // Envelope to control filter cutoff

  low:a, high:a, band:a svfilter sig, kfreq, iq

  out1:a = low * lowamp
  out2:a = high * highamp
  out3:a = band * bandamp
  asum:a = out1 + out2 + out3
  env:k = linseg:k(0, 0.1, amp, dur - 0.2, amp, 0.1, 0) // Simple amplitude envelope
  outs (asum * env) * 0.86, (asum * env) * 0.86

endin
</CsInstruments>
<CsScore>
i 1 0  5 100 .1 1 0 0 5  // lowpass sweep
i 1 5  5 200 .1 1 0 0 30  // lowpass sweep, octave higher, higher q
i 1 10 5 100 .1 0 1 0 5  // highpass sweep
i 1 15 5 200 .1 0 1 0 30  // highpass sweep, octave higher, higher q
i 1 20 5 100 .1 0 0 1 5  // bandpass sweep
i 1 25 5 200 .1 0 0 1 30  // bandpass sweep, octave higher, higher q
e
</CsScore>
</CsoundSynthesizer>
