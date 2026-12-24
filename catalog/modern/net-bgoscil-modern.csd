<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// net-bgoscil-modern.csd: Beginner's Oscillators
// Hans Mikelson. From The Csound Catalog: Internet Collections. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 16384, 10, 1)  // SINE WAVE
Tab2@global:i = ftgen(2, 0, 16384, 10, 1, .5, .333333, .25, .2, .166667, .142857, .125, .111111, .1, .090909, .083333, .076923)  // BANDLIMITED SAWTOOTH WAVE
Tab3@global:i = ftgen(3, 0, 16384, 10, 1, 0, .333333, 0, .2, 0, .142857, 0, .111111, 0, .090909, 0, .076923)  // BANDLIMITED SQUARE WAVE
Tab4@global:i = ftgen(4, 0, 16384, 7, 1, 16385, -1)  // ARITHMETIC SAWTOOTH WAVE
Tab5@global:i = ftgen(5, 0, 16384, 7, 1, 8192, 1, 0, -1, 8192, -1)  // ARITHMETIC SQUARE WAVE
Tab6@global:i = ftgen(6, 0, 1025, 7, 0, 128, 1, 128, .8, 256, .6, 256, .6, 257, 0)  // ADSR TYPE ENVELOPE
Tab7@global:i = ftgen(7, 0, 1025, 7, 0, 13, 1, 1000, 1, 12, 0)  // SIMPLE ENVELOPE

// beginners oscillator demo
// by hans mikelson march 1999
// oscil 1
// stereo detuned oscilators with vibrato
instr 1
  dur:i = p3                                              // duration
  amp:i = p4                                              // amplitude
  fqc:i = cpspch(p5)                                      // convert pitch to frequency
  itable:i = p6                                           // waveform number
  ienv:i = p7                                             // envelope shape number
  klfo:k = oscil:k(0.01, 6, 1)                            // low frequency oscillator for vibrato
  sigl:a = oscil:a(amp, fqc * 0.999 * (1 + klfo), itable) // left signal
  sigr:a = oscil:a(amp, fqc * 1.001 * (1 + klfo), itable) // right signal
  kenv:k = oscili:k(1, 1 / dur, ienv)                     // generate the envelope
  outs sigl * kenv, sigr * kenv                           // shape the signal with the envelope before output
endin

// sci fi 1
instr 2
  dur:i = p3                                              // duration
  amp:i = p4                                              // amplitude
  fqc:i = cpspch(p5)                                      // convert pitch to frequency
  itable:i = p6                                           // waveform number
  ienv:i = p7                                             // envelope shape number
  klfo:k = oscil:k(0.5, 3, 2)                             // low frequency oscillator for frequency sweep
  sigl:a = oscil:a(amp, fqc * 0.998 * (1 + klfo), itable) // left audio signal
  sigr:a = oscil:a(amp, fqc * 1.002 * (1 + klfo), itable) // right audio signal
  kenv:k = oscili:k(1, 1 / dur, ienv)                     // generate the envelope
  outs sigl * kenv, sigr * kenv                           // shape the signal with the envelope before output
endin

// sci fi 2
instr 3
  dur:i = p3                                              // duration
  amp:i = p4                                              // amplitude
  fqc:i = cpspch(p5)                                      // convert pitch to frequency
  itable:i = p6                                           // waveform number
  ienv:i = p7                                             // envelope shape number
  klfo:k = oscil:k(0.1, 4, 3)                             // low frequency oscillator for pitch warble
  sigl:a = oscil:a(amp, fqc * 0.998 * (1 + klfo), itable) // left audio signal
  sigr:a = oscil:a(amp, fqc * 1.002 * (1 + klfo), itable) // right audio signal
  kenv:k = oscili:k(1, 1 / dur, ienv)                     // generate the envelope
  outs sigl * kenv, sigr * kenv                           // shape the signal with the envelope before output
endin

// auto panning
instr 4
  dur:i = p3                                              // duration
  amp:i = p4                                              // amplitude
  fqc:i = cpspch(p5)                                      // convert pitch to frequency
  itable:i = p6                                           // waveform number
  ienv:i = p7                                             // envelope shape number
  klfo:k = oscil:k(0.2, 8, 2)                             // low frequency oscillator for pitch sweep
  lfo2:k = oscil:k(0.5, 2, 3)                             // low frequency oscillator for autopanning
  sigl:a = oscil:a(amp, fqc * 0.998 * (1 + klfo), itable) // left audio signal
  sigr:a = oscil:a(amp, fqc * 1.002 * (1 + klfo), itable) // right audio signal
  kenv:k = oscili:k(1, 1 / dur, ienv)                     // generate the envelope
  outs sigl * kenv * (lfo2 + 0.4), sigr * kenv * (0.4 - lfo2) // shape with the envelope and pan
endin
</CsInstruments>
<CsScore>
// BEGINNERS OSCILLATOR DEMO
// BY HANS MIKELSON MARCH 1999
// Detuned band-limited oscilators with vibrato
//  Sta Dur Amp Pitch Table Env
i 1 0   .5  .61 8.00  1     6
i 1 +   .5  .   8.03  1     .
i 1 .   .5  .   8.05  1     .
i 1 .   .5  .   8.00  1     .
i 1 .   .5  .   7.00  2     .
i 1 .   .5  .   8.00  2     .
i 1 .   1   .   7.07  2     .
i 1 .   .5  .   7.00  3     .
i 1 .   .5  .   8.03  3     .
i 1 .   .5  .   8.05  3     .
i 1 .   .5  .   8.00  3     .
i 1 .   .5  .   7.00  2     .
i 1 .   .5  .   7.07  2     .
i 1 .   1   .   7.00  2     .
// ALGEBRAIC SAW AND SQUARE WAVES
//  Sta Dur Amp Pitch Table Env
i 1 9   1   .   7.00  4     .
i 1 +   .   .   8.00  4     .
i 1 .   .   .   7.00  5     .
i 1 .   .   .   8.00  5     .
//  Sci Fi sound;    Sta  Dur  Amp    Pitch  Table  Env
i 2 14 2 .61 8.00 2 7
i 3 16 2 .61 7.07 3 7
// Panning sound effect
i 4 18 2 .61 7.07 2 7
</CsScore>
</CsoundSynthesizer>
