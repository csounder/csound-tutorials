<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// floss-04a02-modern.csd: The Score Adds the Partials
// Joachim Heintz and Andrés Cabrera. From The Csound Catalog: Csound FLOSS Manual. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// example by AndrÃÂ©s Cabrera and Joachim Heintz

gSine@global:i = ftgen(0, 0, 2^10, 10, 1)

instr 1
  BaseFreq:i = cpspch(p4)
  FreqMult:i = p5  // frequency multiplier
  BaseAmp:i = ampdbfs(p6)
  AmpMult:i = p7   // amplitude multiplier
  Freq:i = BaseFreq * FreqMult
  Amp:i = BaseAmp * AmpMult
  Env:k = linen:k(Amp, p3 / 4, p3, p3 / 4)
  Osc:a = poscil:a(Env, Freq, gSine)
  outs Osc, Osc
endin
</CsInstruments>
<CsScore>
//           freq      freqmult  amp       ampmult
i 1 0 7 8.09 1 -10 1
i . . 6 .    2 .   [1/2]
i . . 5 .    3 .   [1/3]
i . . 4 .    4 .   [1/4]
i . . 3 .    5 .   [1/5]
i . . 3 .    6 .   [1/6]
i . . 3 .    7 .   [1/7]
s
i 1 0 6 8.09 1.5 -10 1
i . . 4 .    3.1 .   [1/3]
i . . 3 .    3.4 .   [1/6]
i . . 4 .    4.2 .   [1/9]
i . . 5 .    6.1 .   [1/12]
i . . 6 .    6.3 .   [1/15]
</CsScore>
</CsoundSynthesizer>
