<CsoundSynthesizer>
<CsOptions>
-odac -d
</CsOptions>
<CsInstruments>
// 303-modern.csd: Bells and Electric Pianos, a Little Too Loud
// John ffitch. From The Csound Book, chapter 3. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables, built once when the orchestra is loaded
Sine@global:i = ftgen(1, 0, 8192, 10, 1)  // sine

instr 304
  amp:i = p4
  freq:i = cpspch(p5)
  vibFreq:i = p6
  vibAmt:i = p7

  vib:k = linseg(0, 0.5, 0, 1, 1, p3 - 0.5, 1)
  sig:a = fmbell(amp, freq, 1, 1.2, vib * vibAmt, vibFreq, Sine, Sine, Sine, Sine, Sine)
  outall(sig)
endin

instr 305
  amp:i = p4
  freq:i = cpspch(p5)
  vibFreq:i = p6
  vibAmt:i = p7

  vib:k = linseg(0, 0.5, 0, 1, 1, p3 - 0.5, 1)
  sig:a = fmrhode(amp, freq, 1, 1.2, vib * vibAmt, vibFreq, Sine, Sine, Sine, Sine, Sine)
  outall(sig)
endin
</CsInstruments>
<CsScore>
t 0 120
//ins  strt  dur  amp   pch   vfrq  vamt
i 304  0     9    0.46  7.00  5     0.5
i 304  1     7    0.4   7.04  4     0.6
i 304  2     6    0.37  7.07  6     0.7
i 304  3     5    0.34  8.00  7     0.8
//ins  strt  dur  amp   pch   vfrq  vamt
i 305  .5    5    0.46  9.00  5     0.8
i 305  1.5   6    0.4   8.07  4     0.7
i 305  2.5   7    0.37  8.04  6     0.6
i 305  3.5   9    0.34  8.00  7     0.9
</CsScore>
</CsoundSynthesizer>
