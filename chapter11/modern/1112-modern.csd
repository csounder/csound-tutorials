<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// 1112-modern.csd: A Simple Waveshaper
// Rajmil Fischman, 1997. From The Csound Book, chapter 11. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables, built once when the orchestra is loaded
Sine@global:i         = ftgen(1, 0, 8192, 10, 1)  // sine wave
Linear@global:i       = ftgen(2, 0, 8192, 7, -1, 8192, 1)  // no distortion
AlmostLinear@global:i = ftgen(3, 0, 8192, 9, 0.5, 1, 270)  // close to linear
Steps@global:i        = ftgen(4, 0, 8192, 7, -1, 2048, -1, 0, 0.3, 2048, 0, 0, -0.5, 2048, 0, 0, 0.8, 2048, 0.8)  // heavy distortion

instr 1112
  amp:i = p4
  freq:i = p5
  attack:i = p6
  decay:i = p7
  oscTable:i = p8
  shapeTable:i = p9

  offset:i = ftlen(shapeTable) / 2 - 1       // the middle of the table
  env:k = linen(amp, attack, p3, decay)
  input:a = poscil(offset, freq, oscTable)
  shaped:a = tablei(input, shapeTable, 0, offset)
  outall(env * shaped)
endin
</CsInstruments>
<CsScore>
// linear
//ins   strt  dur  amp  frq  atk  dec  ofun  wfun
i 1112  0     1    0.6  440  .1   .1   1     2

// close to linear
//ins   strt  dur  amp  frq  atk  dec  ofun  wfun
i 1112  1.5   1    .    .    .1   .1   1     3

// heavy distortion
//ins   strt  dur  amp  frq  atk  dec  ofun  wfun
i 1112  3     1    .    .    .1   .1   1     4
</CsScore>
</CsoundSynthesizer>
