<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// rst-pwm-comparator-modern.csd: Pulse Width from a Comparator
// Unknown author. From The Csound Catalog: Csoundy Days: Pieces, Effects and Experiments. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 512, 7, -1, 517, 1)
Tab2@global:i = ftgen(2, 0, 512, 7, 0, 128, 1, 128, 0, 128, -1, 128, 0)
Tab3@global:i = ftgen(3, 0, 512, 7, -1, 256, -1, 0, 1, 256, 1)

instr 1
  dur:i = p3
  amp:i = p4
  freq:i = cpspch(p5)
  wave:i = p6
  LFOfreq:i = p7
  LFOdepth:i = p8

  // Envelope
  env:k = madsr:k(0.02, 0.02, 0.8, 1)

  // Saw up wave
  saw:a = oscili:a(1, freq, wave)

  // LFO for PWM: æå¤§ã®æ¯ãå¹ã¯-1ã+1
  ref:a = oscili:a(LFOdepth, LFOfreq, 2)

  // asawã¯-1ã+1ãarefã¯-1ã+1ã®å¤ãåãã®ã§ãasaw - arefã¯-2ã+2ã¨ãã
  // å·®ã-0.5ã+0.5ã¨ããããå¤æãã
  // asaw>arefããadiff>0, asaw<arefããadiff<0
  adiff:a = (saw - ref) / 4

  // Comparator: adiffãè² (-0.5ã0)ããã°-1ãæ­£(0ã0.5)ããã°1ãåºå
  // ixoff=0.5ï¼adiff+0.5ãindexã¨ãã
  sig:a = tablei:a(adiff, 3, 1, 0.5)

  aout:a = sig * amp * env

  outs aout, aout
endin
</CsInstruments>
<CsScore>
// Saw up wave

// Triangle wave for LFO

// Comparator table

//   start dur   amp  freq  wave LFOfreq LFOdepth(0:no PMW - 1:full PWM)
i 1 0 0.2 0.3 6.00 1 0.2 0.9
i 1 + 0.2 0.3 6.04 1 0.2 0.9
i 1 + 0.2 0.3 6.07 1 0.2 0.9
i 1 + 2   0.3 7.00 1 0.2 0.9
</CsScore>
</CsoundSynthesizer>
