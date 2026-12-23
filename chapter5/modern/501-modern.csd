<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// 501-modern.csd: A Macro for Three P-Fields
// John ffitch. From The Csound Book, chapter 5. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables, built once when the orchestra is loaded
WaveA@global:i = ftgen(1, 0, 4096, 10, 1, 0, 1, 0, 1, 0, 1, 0, 1, 0, 1)  // odd harmonics, all equal
WaveB@global:i = ftgen(2, 0, 4096, 10, 1, 0, .1, 0, .2, 0, .3)  // odd harmonics, growing
WaveC@global:i = ftgen(3, 0, 4096, 10, 1, 0, .3, .6, .3, 0, 1)  // a brighter mixture

instr 501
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
#define ARGS #1.01 1.99 138#

// ins  strt  dur  amp   pch   rat2 rat3 band
i 501  0     1    0.09  7.00  $ARGS.
i 501  1     1    0.14  7.02  $ARGS.
i 501  2     1    0.16  7.04  $ARGS.
i 501  3     1    0.22  7.05  $ARGS.
</CsScore>
</CsoundSynthesizer>
