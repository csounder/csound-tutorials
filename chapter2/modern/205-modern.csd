<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// 205-modern.csd: A Simple Waveshaper with Normalization
// Jon Christopher Nelson. From The Csound Book, chapter 2. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables, built once when the orchestra is loaded
Sine@global:i     = ftgen(2, 0, 8192, 10, 1)  // sine
Clip@global:i     = ftgen(26, 0, 1025, 7, -1, 256, -1, 513, 1, 256, 1)  // waveshaping function
ClipNorm@global:i = ftgen(27, 0, 513, 4, 26, 1)  // its amplitude normalizer

instr 205
  amp:i = p4
  freq:i = p5

  sweep:k = linseg(0, p3 * 0.5, 0.49, p3 * 0.5, 0)
  index:a = poscil(sweep, freq, Sine)        // the sound to waveshape
  shaped:a = tablei(index, Clip, 1, 0.5)
  norm:k = tablei(sweep * 2, ClipNorm, 1)    // keeps the peak level steady
  env:k = linen(amp, 0.01, p3, 0.02)
  outall(shaped * norm * env)
endin
</CsInstruments>
<CsScore>
//ins  strt  dur  amp  frq
i 205  0     3    0.6  440
i 205  4     .    .    220
i 205  8     .    .    110
</CsScore>
</CsoundSynthesizer>
