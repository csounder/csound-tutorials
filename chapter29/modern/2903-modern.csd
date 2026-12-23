<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// 2903-modern.csd: Analog Synthesizer with a Sub-Oscillator
// Michael A. Pocino. From The Csound Book, chapter 29. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables, built once when the orchestra is loaded
Sine@global:i   = ftgen(1, 0, 1024, 10, 1)  // sine wave for the LFO
Saw@global:i    = ftgen(3, 0, 1024, 7, -1, 1024, 1)  // sawtooth waveform
Square@global:i = ftgen(4, 0, 1024, 7, -1, 512, -1, 0, 1, 512, 1)  // square wave for the sub-oscillator

instr 2903                                   // my shot at a simulated analog synth
  lfoRate:i = 5.1
  lfoDelay:i = 0                             // seconds before the LFO starts
  lfoPitch:i = 0                             // effect of the LFO on the pitch, from 0 to 1
  detune:i = 0.005                           // makes the sound fatter
  noise:i = 0
  highpass:i = 0
  resonance:i = 0                            // needs to be really low, like 0.001
  // the oscillators
  lfo:k = oscil(linseg:k(0, lfoDelay / 2, 0, lfoDelay / 2, 1, 1, 1), lfoRate, Sine)
  bend:k = 1 + lfo * lfoPitch
  waves:a = oscili(0.75, p5 * bend, Saw) + oscil(0.5, p5 / 2 * (1 + detune) * bend, Square) + rand:a(noise)
  // the envelope and the filters
  env:k = linseg(0, p3 * 0.2, 1, p3 * 0.1, 0.8, p3 * 0.5, 0.8, p3 * 0.2, 0)
  cutoff:k = 600 + p5 * 0.1 + 100 * env + 50 * lfo
  high:a = atone(waves, highpass)
  outall(p4 * env * (tone(high, cutoff) + reson(high * resonance, cutoff, cutoff / 10)))
endin
</CsInstruments>
<CsScore>
//ins   strt  dur  amp   freq
i 2903  0     6    0.18  110
i 2903  0     6    0.18  165
i 2903  1     5    0.18  55
i 2903  1     5    0.12  440
i 2903  1     5    0.12  220
i 2903  1     5    0.12  660
i 2903  1     5    0.12  330
i 2903  6     6    0.18  87
i 2903  6     6    0.18  131
i 2903  6     6    0.18  44
i 2903  6     6    0.12  349
i 2903  6     6    0.12  523
i 2903  6     3    0.12  262
i 2903  9     3    0.12  294
i 2903  12    3    0.12  330
i 2903  12    6    0.18  110
i 2903  12    6    0.18  165
i 2903  12    6    0.18  55
i 2903  12    6    0.12  440
i 2903  12    6    0.12  220
i 2903  12    6    0.12  660
</CsScore>
</CsoundSynthesizer>
