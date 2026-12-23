<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// 1809-modern.csd: A Simple FM Instrument
// Martin Dupras. From The Csound Book, chapter 18. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables, built once when the orchestra is loaded
Sine@global:i = ftgen(1, 0, 8193, 10, 1)  // sine

instr 1820                                   // simple FM
  index:k = line(3, p3, 0)
  fm:a = foscil(1, p5, 1, p5 * 1.618, index, Sine)
  outall(linen:a(fm, 0.01, p3, 0.04) * p4)
endin
</CsInstruments>
<CsScore>
//ins   strt  dur  amp  freq
i 1820  0     3    0.6  125
</CsScore>
</CsoundSynthesizer>
