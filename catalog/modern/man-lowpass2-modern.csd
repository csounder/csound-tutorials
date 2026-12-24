<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// man-lowpass2-modern.csd: Lowpass2
// Sean Costello. From The Csound Catalog: Csound Reference Manual. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 8192, 9, 1, 1, .25)

// by Sean Costello

instr 1

  dur:i = p3
  ifreq:i = p4
  amp:i = p5
  harms:i = (sr * 0.4) / ifreq
  sig:a = gbuzz(0.3, ifreq, harms, 1, 0.9, 1)            // Sawtooth-like waveform
  kfreq:k = linseg:k(1, dur * 0.5, 5000, dur * 0.5, 1)   // Envelope to control filter cutoff
  filt:a = lowpass2(sig, kfreq, 30)
  env:k = linseg:k(0, 0.1, amp, dur - 0.2, amp, 0.1, 0)  // Simple amplitude envelope
  outs filt * env, filt * env

endin
</CsInstruments>
<CsScore>
//        frq     amp
i 1 0 5 100 .15
i 1 5 5 200 .12
e
</CsScore>
</CsoundSynthesizer>
