<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// 1417-modern.csd: Five Vowels
// Michael Clarke. From The Csound Book, chapter 14. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables, built once when the orchestra is loaded
Sine@global:i    = ftgen(1, 0, 4096, 10, 1)  // sine
Sigmoid@global:i = ftgen(2, 0, 1024, 19, .5, .5, 270, .5)  // the rise and decay of a grain
VowelA@global:i  = ftgen(11, 0, 16, -2, 650, 1080, 2650, 2900, 3250, 0, -6, -7, -8, -22, 80, 90, 120, 130, 140)  // tenor "a": 5 formants, 5 levels in dB, 5 bandwidths
VowelE@global:i  = ftgen(12, 0, 16, -2, 400, 1700, 2600, 3200, 3580, 0, -14, -12, -14, -20, 70, 80, 100, 120, 120)  // tenor "e": 5 formants, 5 levels in dB, 5 bandwidths
VowelI@global:i  = ftgen(13, 0, 16, -2, 290, 1870, 2800, 3250, 3540, 0, -15, -18, -20, -30, 40, 90, 100, 120, 120)  // tenor "i": 5 formants, 5 levels in dB, 5 bandwidths
VowelO@global:i  = ftgen(14, 0, 16, -2, 400, 800, 2600, 2800, 3000, 0, -10, -12, -12, -26, 40, 80, 100, 120, 120)  // tenor "o": 5 formants, 5 levels in dB, 5 bandwidths
VowelU@global:i  = ftgen(15, 0, 16, -2, 350, 600, 2700, 2900, 3300, 0, -20, -17, -14, -26, 40, 60, 100, 120, 120)  // tenor "u": 5 formants, 5 levels in dB, 5 bandwidths

// one formant of the voice; n is 0 to 4
opcode formant(fund:a, vowel:i, n:i, laps:i):(a)
  freq:i = table(n, vowel)
  level:i = ampdb(table(n + 5, vowel))
  band:i = table(n + 10, vowel)
  out:a = fof(level, fund, freq, 0, band, 0.003, 0.02, 0.007, laps, Sine, Sigmoid, p3)
  xout(out)
endop

instr 1417                                   // five formants make a vowel
  amp:i = p4
  pitch:i = cpspch(p5)
  vowel:i = p6                                 // the table with the formant data
  laps:i = ceil(pitch * 0.03) + 1

  // vibrato that grows, and a little random motion
  depth:k = linseg(0, 0.3, 0, 0.4, 0.012, p3, 0.012)
  fund:a = interp(pitch * (1 + oscili:k(depth, 5.4, Sine) + randi:k(0.006, 7)))
  voice:a = formant(fund, vowel, 0, laps) + formant(fund, vowel, 1, laps) +
            formant(fund, vowel, 2, laps) + formant(fund, vowel, 3, laps) +
            formant(fund, vowel, 4, laps)
  outall(voice * amp * linseg:a(0, 0.08, 1, p3 - 0.23, 0.8, 0.15, 0))
endin
</CsInstruments>
<CsScore>
//ins   strt  dur  amp  pch   vowel
i 1417  0     1.4  .3   7.05  11
i 1417  1.4   1.4  .3   7.07  12
i 1417  2.8   1.4  .3   7.09  13
i 1417  4.2   1.4  .3   7.07  14
i 1417  5.6   2.8  .3   7.05  15
</CsScore>
</CsoundSynthesizer>
