<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// rst-pwm-saws-modern.csd: Pulse Width from Two Sawtooths
// Unknown author. From The Csound Catalog: Csoundy Days: Pieces, Effects and Experiments. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 512, 7, -1, 512, 1)
Tab2@global:i = ftgen(2, 0, 512, 7, 0, 128, 1, 128, 0, 128, -1, 128, 0)

instr 1
  dur:i = p3
  amp:i = p4
  freq:i = cpspch(p5)
  itable:i = p6
  LFOfreq:i = p7
  LFOdepth:i = p8

  // Envelope
  env:k = madsr:k(0.02, 0.02, 0.8, 1)

  // LFO for PWM
  klfo:k = oscili:k(LFOdepth, LFOfreq, 2)  // Triangle wave
  klfo = klfo / 2.5 + 0.5                  // 0.1 - 0.9 0ã¯åºåã0ã¨ããã®ã§é¿ãã

  sig1:a = oscili:a(1, freq, itable)
  sig2:a = oscili:a(1, freq + klfo, itable)
  sig3:a = sig1 - sig2

  aout:a = (sig3 / 2) * amp * env

  // å¿è¦ã«å¿ãDC offsetãé¤å»
  // aout dcblock2 aout

  outs aout, aout
endin
</CsInstruments>
<CsScore>
// saw wave

// Triangle wave for LFO

//   start dur   amp  freq  fnum LFOfreq LFOdepth(0:no PMW - 1:full PWM)
i 1 0 0.2 0.3 6.00 1 0.2 0.9
i 1 + 0.2 0.3 6.04 1 0.2 0.9
i 1 + 0.2 0.3 6.07 1 0.2 0.9
i 1 + 2   0.3 7.00 1 0.2 0.9
// LFOdepth : 0(no PMW) - 1(full PWM)
</CsScore>
</CsoundSynthesizer>
