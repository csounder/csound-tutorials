<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// jou-lfo-timbre-modern.csd: Expression: an LFO on the Timbre
// Jim Hearon. From The Csound Catalog: The Csound Journal. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 32768, 10, 1)
Tab2@global:i = ftgen(2, 0, 512, 10, 1, 0, .3, 0, .2, 0, .14, 0, .111)
Tab22@global:i = ftgen(22, 0, 512, 8, 0.000000, 86, 0.400000, 21, 0.150000, 24, 0.880000, 46, 0.30)
Tab23@global:i = ftgen(23, 0, 512, 8, 0.000000, 53, 0.800000, 54, -0.390000, 39, 0.470000, 29, -0.1)

instr 1

  // the lfo
  type:i = p5                                             // lfo waveform
  lfoamp:k = linseg:k(0, p3 * 0.4, p6, p3 * 0.4, 0, p3 * 0.2, 0) // lfo amp
  // kcps  = 5 ;static lfo speed
  cps:k = linseg:k(0, p3 * 0.4, p6, p3 * 0.4, 0, p3 * 0.2, 0) // lfo speed or freq
  a1:a = lfo:a(lfoamp, cps, type)

  // a second sig to modulate timbre
  amp:k = linseg:k(0, p3 * 0.4, 100, p3 * 0.4, 0, p3 * 0.2, 0) // lfo amp
  a2:a = oscil:a(amp, p4, 23)                             // square wave

  amp2:k = linseg:k(0, p3 * 0.4, 1, p3 * 0.4, 0.25, p3 * 0.2, 0)
  // the base signal which sums with lfo
  sig2:a = poscil:a(amp2, p4 + a1 + a2, 1)                // summing
  // asig2 poscil kamp2, p4+a1*a2, 1 ; multiplication

  // stereo outputs
  outs sig2 * 0.85, sig2 * 0.85

endin
</CsInstruments>
<CsScore>
// sine wave.
// Square Wave
// more Spliners

i 1 0  6 300 0 20  // lfo = sine
i 1 7  6 400 2 30  // lfo = square
i 1 14 6 600 5 5  // lfo = saw-tooth down
e
</CsScore>
</CsoundSynthesizer>
