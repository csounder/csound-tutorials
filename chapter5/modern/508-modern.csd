<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// 508-modern.csd: A Section Played Four Times
// John ffitch. From The Csound Book, chapter 5. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables, built once when the orchestra is loaded
Sine@global:i = ftgen(1, 0, 4096, 10, 1)  // sine

instr 508
  amp:i = p4
  freq:i = cpspch(p5)
  index:i = p6

  env:k = expon(amp, p3, 0.0000003)
  outall(foscil(env, freq, 1, 0.5, index, Sine))
endin
</CsInstruments>
<CsScore>
r4 NN
// ins  strt  dur   amp  pch   index
i 508  0     0.25  0.3  8.00  2
i 508  +     .     >    8.04  3
i 508  +     .     >    8.02  5
i 508  +     .     0.6  7.07  8
s
</CsScore>
</CsoundSynthesizer>
