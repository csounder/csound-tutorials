<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// mikelson-rick-modern.csd: Sample and Hold on a Four-Pole Filter
// Hans Mikelson. From The Csound Catalog: Mikelson Collection. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 8192, 10, 1)
Tab2@global:i = ftgen(2, 0, 1024, -7, 1, 1024, 0)
Tab3@global:i = ftgen(3, 0, 1024, -7, 1, 512, 1, 0, 512, 0)

instr 1

  p3 = p3 + p9
  dur:i = p3
  iamp:i = p4
  fqc:i = cpspch(p5)
  atk:i = p6
  dec:i = p7
  sus:i = p8
  rel:i = p9
  lfowv:i = p10
  lfort:i = p11

  rez:k = 8

  // LFO
  if (lfowv == 0) goto next1
  lfo1:a = oscil:a(1, lfort, lfowv)
  goto cont1

next1:
  lfo2:a = randh:a(0.5, lfort)
  lfo1 = lfo2 + 0.5

cont1:
  alfo:a = butterlp(lfo1, 1000)
  fco:k = downsamp(alfo * 2000 + 200)

  // VCA
  kamp:k = linseg:k(0, atk, iamp, dec, sus * iamp, dur - atk - dec - rel, sus * iamp, rel, 0)

  pulse:a = buzz(1, fqc, sr / 2 / fqc, 1)  // avoid aliasing
  saw:a = integ:a(pulse)
  axn:a = saw - 0.5

  // resonant lowpass filter (4 pole)
  fqcadj:i = 0.149659863 * sr
  kc:k = fqcadj / fco
  rez2:k = rez / (1 + exp(fco / 11000))
  ka1:k = kc / rez2 - 1
  asq:k = kc * kc
  kb:k = 1 + ka1 + asq

  ayn:a = nlfilt(axn / kb, (ka1 + 2 * asq) / kb, -asq / kb, 0, 0, 1)
  yn2:a = nlfilt(ayn / kb, (ka1 + 2 * asq) / kb, -asq / kb, 0, 0, 1)

  outs yn2 * kamp, alfo * 0.061 + 0.0061

endin
</CsInstruments>
<CsScore>
//  STA DUR AMP PITCH ATKTIME DECTIME SUSLEVEL RELTIME LFOWAVE LFORATE
i 1 0.0 4   .61 7.00  .1      .1      .7       1       0       4
i 1 +   .   .61 7.03  .       .       .        .       0       .
i 1 .   .   .61 7.06  .       .       .        .       2       .
i 1 .   .   .61 6.09  .       .       .        .       2       .
i 1 .   .   .61 6.10  .       .       .        .       3       .
</CsScore>
</CsoundSynthesizer>
