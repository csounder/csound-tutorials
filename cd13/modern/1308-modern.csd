<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// 1308-modern.csd: Range
// Stephen Barrass. From The Csound Book, CD-ROM chapter 13. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables, built once when the orchestra is loaded
Sine@global:i = ftgen(1, 0, 8192, 10, 1)  // sine wave

instr 1  // 40, 60 and 80 decibels
  amp:k = linen:k(ampdb(20 + p4 * 20 - 90) * 1.2, 0.01, p3, 0.01)
  krand:k = rand:k(1600)
  aout:a = oscili:a(amp, 400 + krand, 1)
  outall aout
endin
</CsInstruments>
<CsScore>
// LIGHT, MEDIUM AND HEAVY RAIN
//ins  strt  dur  rain
i 1    0     1    1
i 1    1     1    2
i 1    2     1    3
i 1    3     1    1
i 1    4     1    2
i 1    5     1    3
i 1    6     1    1
i 1    7     1    2
i 1    8     1    3
</CsScore>
</CsoundSynthesizer>
