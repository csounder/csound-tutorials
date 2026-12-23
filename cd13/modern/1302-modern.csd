<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// 1302-modern.csd: A Conventional Representation: Morse Code
// Stephen Barrass. From The Csound Book, CD-ROM chapter 13. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables, built once when the orchestra is loaded
Sine@global:i = ftgen(1, 0, 8192, 10, 1)  // sine wave

instr 1
  ion:i = (p4 > 0 ? 0.9 * p3 : 0.1 * p3)  // a dash or a dot
  iof:i = p3 - ion
  amp:k = linseg:k(0, 0.01, 0.3, ion, 0.24, 0.01, 0, 0.1, 0)
  aout:a = buzz(amp, 440, 5, 1)
  outall aout
endin
</CsInstruments>
<CsScore>
// 0 = -----
//ins  strt  dur  bit
i 1    0     .2   1
i 1    0.2   .2   1
i 1    0.4   .2   1
i 1    0.6   .2   1
i 1    0.8   .2   1

// 2 = ..---
//ins  strt  dur  bit
i 1    1.2   .2   0
i 1    1.4   .2   0
i 1    1.6   .2   1
i 1    1.8   .2   1
i 1    2     .2   1

// 4 = ....-
//ins  strt  dur  bit
i 1    2.4   .2   0
i 1    2.6   .2   0
i 1    2.8   .2   0
i 1    3     .2   0
i 1    3.2   .2   1

// 5 = .....
//ins  strt  dur  bit
i 1    3.6   .2   0
i 1    3.8   .2   0
i 1    4     .2   0
i 1    4.2   .2   0
i 1    4.4   .2   0

// 3 = ...--
//ins  strt  dur  bit
i 1    4.8   .2   0
i 1    5     .2   0
i 1    5.2   .2   0
i 1    5.4   .2   1
i 1    5.6   .2   1

// 7 = --...
//ins  strt  dur  bit
i 1    6     .2   1
i 1    6.2   .2   1
i 1    6.4   .2   0
i 1    6.6   .2   0
i 1    6.8   .2   0

// 8 = ---..
//ins  strt  dur  bit
i 1    7.2   .2   1
i 1    7.4   .2   1
i 1    7.6   .2   1
i 1    7.8   .2   0
i 1    8     .2   0
</CsScore>
</CsoundSynthesizer>
