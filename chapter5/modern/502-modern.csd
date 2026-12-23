<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// 502-modern.csd: Two Macros, Taking Turns
// John ffitch. From The Csound Book, chapter 5. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables, built once when the orchestra is loaded
WaveA@global:i = ftgen(1, 0, 4096, 10, 1, 0, 1, 0, 1, 0, 1, 0, 1, 0, 1)  // odd harmonics, all equal
WaveB@global:i = ftgen(2, 0, 4096, 10, 1, 0, .1, 0, .2, 0, .3)  // odd harmonics, growing
WaveC@global:i = ftgen(3, 0, 4096, 10, 1, 0, .3, .6, .3, 0, 1)  // a brighter mixture

instr 502
  amp:i = p4
  freq:i = cpspch(p5)
  ratio2:i = p6
  ratio3:i = p7
  band:i = p8

  env:k = linen(amp, 0.2, p3, 0.1)
  osc1:a = oscil(env, freq, WaveA)
  osc2:a = oscil(env, freq * ratio2, WaveB)
  osc3:a = oscil(env, freq * ratio3, WaveC)
  mix:a = osc1 + osc2 + osc3
  filtered:a = butterbp(mix, 8000, band)
  outall(balance(filtered, mix))
endin
</CsInstruments>
<CsScore>
#define ARGSA #1.01 1.99 138#
#define ARGSB #2.02 3.99 838#

// ins  strt  dur  amp   pch   rat2 rat3 band
i 502  0     1    0.12  6.01  $ARGSA.
i 502  1     1    0.15  6.02  $ARGSB.
i 502  2     1    0.18  6.03  $ARGSA.
i 502  3     1    0.21  6.04  $ARGSB.
</CsScore>
</CsoundSynthesizer>
