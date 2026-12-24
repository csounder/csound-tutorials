<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// man-pdclip-modern.csd: Phase Distortion Clip
// Csound Reference Manual. From The Csound Catalog: Csound Reference Manual. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 16385, 10, 1)
Tab2@global:i = ftgen(2, 0, 16385, 10, 1, .5, .3333, .25, .5)

// test instrument for pdclip opcode
instr 3

  dur:i = p3
  amp:i = p4
  freq:i = p5
  ifn:i = p6

  env:k = linseg:k(0, 0.05, 1.0, dur - 0.1, 1.0, 0.05, 0)
  osc:a = oscil:a(1.0, freq, ifn)

  mod:k = expseg:k(0.00001, dur, 1.0)
  aout:a = pdclip(osc, mod, 0.0, 1.0)

  outall env * aout * amp
endin
</CsInstruments>
<CsScore>
// pdclipped sine wave
i 3 0 3 .458 440 1
i 3 + 3 .458 330 1
i 3 + 3 .458 220 1
s

// pdclipped composite wave
i 3 0 3 .458 440 2
i 3 + 3 .458 330 2
i 3 + 3 .458 220 2
e
</CsScore>
</CsoundSynthesizer>
