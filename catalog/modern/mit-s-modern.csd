<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// mit-s-modern.csd: Almost Speech
// Kopyc. From The Csound Catalog: MIT, students of Barry Vercoe. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 8192, 10, 1)

gmaxamp@global:i = 29.3

instr 1
  // an experiment with speech-like sound synthesis

  // p3            =         duration
  // p4            =         amplitude (1 = full-volume)
  // p5            =         pitch (in cps) of driving buzz

  ihn:i = int(sr / (2 * p5))
  print ihn

  abuzz:a = buzz(p4 * gmaxamp, p5, ihn, 1)                // ihn = # of harmonics

  form1:k = linseg:k(0, p3 / 3, 0, p3 / 3, 220, p3 / 3, 220) // sweep for formant 1
  form1 = linseg:k(0, p3 / 3, 0, p3 / 3, 940, p3 / 3, 940) // sweep for formant 2
  form1 = linseg:k(0, p3 / 3, 0, p3 / 3, 1320, p3 / 3, 1320) // sweep for formant 3

  // all filters have bandwidth = 150
  // and output power is not normalized

  filt1:a = reson(abuzz, form1 + 270, 150, 1)             // resonant filter 1
  filt2:a = reson(abuzz, -form1 + 2290, 150, 1)           // resonant filter 2
  filt3:a = reson(abuzz, -form1 + 3020, 150, 1)           // resonant filter 3

  sig:a = (filt1 + filt2 + filt3) / 3
  outall sig
endin
</CsInstruments>
<CsScore>
// TEST SCORE FOR SPEECH EXPERIMENTS

// SINE TABLE

//Instr Time Dur Amp Pitch
i 1     0    3   1   100
i 1     3    3   1   200
e
</CsScore>
</CsoundSynthesizer>
