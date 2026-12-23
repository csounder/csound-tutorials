<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// 1111-modern.csd: Dynamic Ring Modulation
// Rajmil Fischman, 1997. From The Csound Book, chapter 11. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables, built once when the orchestra is loaded
AmpA@global:i     = ftgen(1, 0, 512, 7, 0, 32, 1, 64, 0.3, 384, 0)  // overall amplitude
CarA@global:i     = ftgen(2, 0, 512, 7, 1, 512, 1)  // carrier frequency
RatioA@global:i   = ftgen(3, 0, 512, 7, 0.6799, 32, 0.6799, 160, 1, 384, 0.9808)  // carrier-to-modulator ratio
Fraction@global:i = ftgen(4, 0, 512, 7, 1, 32, 0.1, 414, 0.11)  // fraction of the carrier that is modulated
AmpB@global:i     = ftgen(5, 0, 512, 7, 0, 16, 0.4, 16, 1, 192, 1, 96, 0.3, 160, 0)  // overall amplitude, last sounds
CarB@global:i     = ftgen(6, 0, 512, 7, 1, 512, 0.9)  // carrier frequency, last sounds
RatioB@global:i   = ftgen(7, 0, 512, 7, 0.6799, 32, 0.6799, 100, 1, 124, 0.9808, 300, 0.707)  // c/m ratio, last sounds
CarWave@global:i  = ftgen(10, 0, 4096, 10, 1)  // carrier
ModWave@global:i  = ftgen(11, 0, 4096, 10, 1, .9, .8, .7, .6, .5, .6, .7, .8)  // modulator

instr 1111
  amp:i = p4
  freq:i = cpspch(p5)                  // highest carrier frequency
  maxRatio:i = p6                      // highest carrier-to-modulator ratio
  ampTable:i = p7
  freqTable:i = p8
  ratioTable:i = p9
  mixTable:i = p10

  env:k = oscil1(0, amp, p3, ampTable)
  carFreq:k = oscil1(0, freq, p3, freqTable)
  ratio:k = oscil1(0, maxRatio, p3, ratioTable)
  wet:k = oscil1(0, 1, p3, mixTable)         // how much of the carrier is modulated

  carrier:a = poscil(1, carFreq, CarWave)
  modulator:a = poscil(1, carFreq / ratio, ModWave)
  sig:a = carrier * modulator * wet + carrier * (1 - wet)
  outall(env * sig)
endin
</CsInstruments>
<CsScore>
// type 1: longer and longer, with a rising ratio
//ins   strt    dur  amp   pch      c/m    afun  cfun  rfun  mfun
i 1111  0       0.1  0.3   8.00     3      1     2     3     4
i 1111  +       0.1  >     .        3      .     .     .     .
i 1111  +       0.1  >     .        3      .     .     .     .
i 1111  +       0.2  >     .        4      .     .     .     .
i 1111  +       0.3  >     .        5      .     .     .     .
i 1111  +       0.4  >     .        6      .     .     .     .
i 1111  +       0.5  0.45  .        7      .     .     .     .
i 1111  +       0.6  >     .        8      .     .     .     .
i 1111  +       0.7  >     .        9      .     .     .     .
i 1111  +       4.7  >     .        9      .     .     .     .

// type 2: short sounds, each with a new ratio
//ins   strt    dur  amp   pch      c/m    afun  cfun  rfun  mfun
i 1111  5.2     0.1  0.18  8.11     3      1     2     3     4
i 1111  5.53    .    >     9.03     .      .     .     .     .
i 1111  5.86    .    >     10.02    .      .     .     .     .
i 1111  6.16    .    >     9.06     .      .     .     .     .
i 1111  6.42    .    0.3   8.10     .      .     .     .     .
i 1111  6.66    .    >     9.09     .      .     .     .     .
i 1111  6.86    .    >     9.09     .      .     .     .     .
i 1111  5.53    .08  >     9.09     .      .     .     .     .
i 1111  +       .08  >     9.09     .      .     .     .     .
i 1111  +       .08  >     9.09     .      .     .     .     .
i 1111  +       .08  >     9.09     .      .     .     .     .
i 1111  +       .08  >     9.09     .      .     .     .     .
i 1111  +       .08  >     9.09     .      .     .     .     .
i 1111  +       .08  >     9.09     .      .     .     .     .
i 1111  +       .08  >     9.09     .      .     .     .     .
i 1111  +       .08  >     9.09     .      .     .     .     .
i 1111  +       .08  >     9.09     .      .     .     .     .
i 1111  +       .08  >     9.09     .      .     .     .     .
i 1111  +       .08  >     9.09     .      .     .     .     .
i 1111  +       .08  >     9.09     3      .     .     .     .
i 1111  +       .08  >     9.09     >      .     .     .     .
i 1111  +       .08  >     9.09     >      .     .     .     .
i 1111  +       .08  >     9.09     >      .     .     .     .
i 1111  +       .08  0.24  9.09     >      .     .     .     .
i 1111  +       .08  >     9.09     >      .     .     .     .
i 1111  +       .08  >     9.09     >      .     .     .     .
i 1111  +       .08  >     9.09     >      .     .     .     .
i 1111  +       .08  >     9.09     >      .     .     .     .
i 1111  +       .08  >     9.09     >      .     .     .     .
i 1111  +       .08  >     9.09     >      .     .     .     .
i 1111  +       .08  >     9.09     >      .     .     .     .
i 1111  +       .08  >     9.09     0.34   .     .     .     .
i 1111  +       .08  >     9.09     >      .     .     .     .
i 1111  +       .08  >     9.09     >      .     .     .     .
i 1111  +       .08  >     9.09     >      .     .     .     .
i 1111  +       .08  >     9.09     >      .     .     .     .
i 1111  +       .08  >     9.09     >      .     .     .     .
i 1111  +       .08  >     9.09     >      .     .     .     .
i 1111  +       .08  >     9.09     >      .     .     .     .
i 1111  +       .08  >     9.09     >      .     .     .     .
i 1111  +       .08  >     9.09     >      .     .     .     .
i 1111  +       .08  >     9.09     >      .     .     .     .
i 1111  +       .08  >     9.09     >      .     .     .     .
i 1111  +       .08  >     9.09     >      .     .     .     .
i 1111  +       .08  >     9.09     >      .     .     .     .
i 1111  +       .08  >     9.09     >      .     .     .     .
i 1111  +       .08  >     9.09     >      .     .     .     .
i 1111  +       .08  >     9.09     >      .     .     .     .
i 1111  +       .08  >     9.09     >      .     .     .     .
i 1111  +       .08  >     9.09     >      .     .     .     .
i 1111  +       .08  0.3   9.09     1.5    .     .     .     .
i 1111  +       .08  >     9.090    >      .     .     .     .
i 1111  +       .08  >     9.089    >      .     .     .     .
i 1111  +       .08  >     9.0910   >      .     .     .     .
i 1111  +       .08  >     9.0890   >      .     .     .     .
i 1111  +       .08  >     9.0915   >      .     .     .     .
i 1111  +       .08  >     9.0885   >      .     .     .     .
i 1111  +       .08  >     9.0920   >      .     .     .     .
i 1111  +       .08  0.42  9.0880   >      .     .     .     .
i 1111  +       .08  >     9.0925   >      .     .     .     .
i 1111  +       .08  >     9.0875   >      .     .     .     .
i 1111  +       .08  >     9.0930   >      .     .     .     .
i 1111  +       .08  >     9.0870   >      .     .     .     .
i 1111  +       .08  >     9.0935   >      .     .     .     .
i 1111  +       .08  >     9.0865   >      .     .     .     .
i 1111  +       .08  >     9.0940   >      .     .     .     .
i 1111  +       .08  >     9.0860   >      .     .     .     .
i 1111  +       .08  >     9.0945   >      .     .     .     .
i 1111  +       .08  >     9.0855   >      .     .     .     .
i 1111  +       .08  >     9.0950   >      .     .     .     .
i 1111  +       .08  >     9.0850   >      .     .     .     .
i 1111  +       .08  >     9.0955   >      .     .     .     .
i 1111  +       .08  >     9.0845   >      .     .     .     .
i 1111  +       .08  >     9.0960   >      .     .     .     .
i 1111  +       .08  >     9.0840   >      .     .     .     .
i 1111  +       .08  >     9.0965   >      .     .     .     .
i 1111  +       .08  >     9.0835   >      .     .     .     .
i 1111  +       .08  >     9.0970   4.43   .     .     .     .
i 1111  +       .08  >     9.08     >      .     .     .     .
i 1111  +       .08  >     9.0980   >      .     .     .     .
i 1111  +       .08  >     9.0730   >      .     .     .     .
i 1111  +       .08  >     9.10     >      .     .     .     .
i 1111  +       .08  >     9.0590   >      .     .     .     .
i 1111  +       .08  >     9.1040   >      .     .     .     .
i 1111  +       .08  >     9.0310   >      .     .     .     .
i 1111  +       .08  >     9.1120   >      .     .     .     .
i 1111  +       .08  >     8.0950   >      .     .     .     .
i 1111  +       .08  >     10.0060  >      .     .     .     .
i 1111  +       .08  0.6   10.0824  2.3    .     .     .     .
i 1111  12.015  2    0.09  10.0899  1.001  5     6     7     .
i 1111  12.024  2.7  0.12  11       9      .     .     .     .
</CsScore>
</CsoundSynthesizer>
