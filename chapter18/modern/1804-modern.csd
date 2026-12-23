<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// 1804-modern.csd: A Simple Analog Synthesizer
// Martin Dupras. From The Csound Book, chapter 18. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables, built once when the orchestra is loaded
Sine@global:i   = ftgen(1, 0, 8193, 10, 1)  // sine
Square@global:i = ftgen(2, 0, 2, 2, 1, -1)  // a square wave in two points

lfo@global:k = init(0)
pitch@global:k = init(0)
env@global:k = init(0)

instr 1807                                   // global LFO
  lfo = oscil(p4, p5, Sine)
endin

instr 1808                                   // global envelope and pitch
  env = linseg(0, p3 * p4, 1, p3 * p5, p6, p3 * p7, 0)
  pitch = cpspch(p8)
endin

instr 1809                                   // three oscillators, slightly out of tune
  freq:k = pitch * (1 + 0.04 * lfo)
  level:i = p4 / 3
  sound:a = oscil(level, freq * (1 - p5), Square)
  sound += oscil(level, freq, Square)
  sound += oscil(level, freq * (1 + p5), Square)
  outall(sound * env)
endin
</CsInstruments>
<CsScore>
// LFO
//ins   strt  dur  depth  rate
i 1807  0     1.8  0.26   4.30

// ENVELOPES AND PITCHES
//ins   strt  dur  attack  decay  sustain  release  pch
i 1808  0     0.6  0.05    0.12   0.43     0.32     8.00
i 1808  +     0.6  0.08    0.12   0.30     0.45     8.02
i 1808  +     0.6  0.08    0.12   0.30     0.45     8.05

// OSCILLATORS
//ins   strt  dur  amp  detune
i 1809  0     1.8  0.6  0.02
</CsScore>
</CsoundSynthesizer>
