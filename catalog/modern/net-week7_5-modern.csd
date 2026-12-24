<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// net-week7_5-modern.csd: Lesson 7: Noise Becomes a Tone
// Keith Hamel. From The Csound Catalog: Internet Collections. Modern (Csound 7) style.

sr = 44100
ksmps = 10
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 512, 10, 1)  // A SINE WAVE

instr 1

  env:k = linseg:k(0, p3 * 0.5, 1, p3 * 0.5, 0)  // up-down ramp envelope
  band:k = line:k(50, p3, 5)                     // ramp bandwidth from 100 to 10
  ran:k = randh:k(band, kr)                      // PRODUCE VALUES BETWEEN - AND + kband
  ran = ran + 200                                // shift values to centre of 200
  sig:a = oscil:a(env * p4, ran, 1)              // generate a band of noise
  outall sig

endin
</CsInstruments>
<CsScore>
//       st      dur     amp

i 1 0 2 .854
</CsScore>
</CsoundSynthesizer>
