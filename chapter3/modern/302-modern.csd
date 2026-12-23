<CsoundSynthesizer>
<CsOptions>
-odac -d
</CsOptions>
<CsInstruments>
// 302-modern.csd: A Clarinet in Four Sections
// John ffitch. From The Csound Book, chapter 3. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables, built once when the orchestra is loaded
Sine@global:i = ftgen(1, 0, 8192, 10, 1)  // sine

instr 303
  amp:i = p4
  freq:i = cpspch(p5)
  vibFreq:i = p6
  vibAmt:i = p7
  stiff:i = p8

  vib:k = linseg(0, 0.5, 0, 1, 1, p3 - 0.5, 1)
  sig:a = wgclar(amp, freq, stiff, 0.1, 0.1, 0.2, vibFreq, vib * vibAmt, Sine, 50)
  outall(sig)
endin
</CsInstruments>
<CsScore>
//ins  strt  dur  amp   pch   vfrq  vamt  stiff
i 303  0     2    0.46  7.00  4     0.3   1
i 303  2     1    0.61  7.04  5     0.4   2
i 303  3     1    0.76  7.07  6     0.5   3
s
//ins  strt  dur  amp   pch   vfrq  vamt  stiff
i 303  0     4    0.92  8.00  7     0.6   4
s
//ins  strt  dur  amp   pch   vfrq  vamt  stiff
i 303  0     2    0.46  8.00  4     0.3   1
i 303  2     1    0.61  7.07  5     0.4   2
i 303  3     1    0.76  7.04  6     0.5   3
s
//ins  strt  dur  amp   pch   vfrq  vamt  stiff
i 303  0     4    0.92  7.00  7     0.6   4
</CsScore>
</CsoundSynthesizer>
