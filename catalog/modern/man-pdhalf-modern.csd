<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// man-pdhalf-modern.csd: Phase Distortion, Half and Half
// Csound Reference Manual. From The Csound Catalog: Csound Reference Manual. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 16385, 10, 1)
Tab2@global:i = ftgen(2, 0, 16385, 10, 1, .5, .3333, .25, .5)
Tab3@global:i = ftgen(3, 0, 16385, 9, 1, 1, 270)  // inverted cosine

instr 4

  dur:i = p3
  amp:i = p4
  freq:i = p5
  itable:i = p6

  env:a = linseg:a(0, 0.001, 1.0, dur - 0.051, 1.0, 0.05, 0)
  osc:a = phasor:a(freq)
  amount:k = linseg:k(0.0, 0.02, -0.99, 0.05, -0.9, dur - 0.06, 0.0)
  apd:a = pdhalf(osc, amount)
  aout:a = tablei:a(apd, itable, 1)

  outs env * aout * amp, env * aout * amp
endin
</CsInstruments>
<CsScore>
// descending "just blues" scale

// pdhalf with cosine table
// (imitates the CZ-101 "sawtooth waveform")
t 0 100
i 4 0 3 .6 512    3
i . + . .  448
i . + . .  384
i . + . .  358.4
i . + . .  341.33
i . + . .  298.67
i . + 5 .  256
s
// pdhalf with a sine table
t 0 120
i 4 0 3 .6 512    1
i . + . .  448
i . + . .  384
i . + . .  358.4
i . + . .  341.33
i . + . .  298.67
i . + 5 .  256
s
// pdhalf with a sawtooth-like table
t 0 150
i 4 0 3 .6 512 2
i . + . .  448
e
</CsScore>
</CsoundSynthesizer>
