<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// 3019-modern.csd: Guitar Body Resonances
// Hans Mikelson. From The Csound Book, chapter 30. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables, built once when the orchestra is loaded
BodyFreqs@global:i  = ftgen(7, 0, 4, -2, 100, 200, 400, 1400)  // resonant frequencies
BodyLevels@global:i = ftgen(8, 0, 4, -2, 59, 64, 62, 59)  // their levels

zakinit 30, 30

instr 3002                                   // pluck physical model
  freq:i = cpspch(p5)
  amp:k = linseg(0, 0.002, p4, p3 - 0.004, p4, 0.002, 0)
  zawm pluck:a(amp, freq, freq, p6, p7), p8   // adds the string to a channel
endin

opcode bodyMode(x:a, n:i, freqs:i, levels:i):(a)  // one resonance of the body
  freq:i = table:i(n, freqs)
  xout(balance(reson(x, freq, freq / 8), x) * dbamp(table:i(n, levels)) / 300)
endop

instr 3019                                    // guitar body resonances
  input:a = zar(p6)
  body:a = bodyMode(input, 1, p4, p5) + bodyMode(input, 2, p4, p5)
  body += bodyMode(input, 3, p4, p5) + bodyMode(input, 4, p4, p5)
  zaw body, p7
endin

instr 3099                                   // zak-based mixer: channel, gain, pan, four times
  one:a = zar(p4) * p5
  two:a = zar(p7) * p8
  three:a = zar(p10) * p11
  four:a = zar(p13) * p14
  outch 1, one * p6 + two * p9 + three * p12 + four * p15
  outch 2, one * (1 - p6) + two * (1 - p9) + three * (1 - p12) + four * (1 - p15)
  zacl 0, 30
endin
</CsInstruments>
<CsScore>
// PLUCK
//ins   strt  dur  amp    pch   func  meth  outch
i 3002  0     1.6  0.48   7.00  0     1     1
i 3002  0.2   1.4  0.36   7.05  0     1     1
i 3002  0.4   1.2  0.312  8.00  0     1     1
i 3002  0.6   1    0.36   8.05  0     1     1
i 3002  0.8   0.8  0.48   7.00  0     1     1
i 3002  1     0.6  0.36   7.05  0     1     1
i 3002  1.2   0.4  0.312  8.00  0     1     1
i 3002  1.4   0.2  0.36   8.05  0     1     1

// BODY RESONANCES
//ins   strt  dur  freqs  dbs  inch  outch
i 3019  0     2    7      8    1     2

// MIXER
//ins   strt  dur  ch1  gain  pan  ch2  gain  pan  ch3  gain  pan  ch4  gain  pan
i 3099  0     2    2    1.5   1    2    1.5   0    1    1     1    1    1     0
</CsScore>
</CsoundSynthesizer>
