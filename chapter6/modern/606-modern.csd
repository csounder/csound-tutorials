<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// 606-modern.csd: A Brighter FM for a Louder Note
// Stephen David Beck. From The Csound Book, chapter 6. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables, built once when the orchestra is loaded
Sine@global:i = ftgen(1, 0, 8192, 10, 1)  // sine

instr 606                                    // FM with modulation index mapped to amplitude
  level:i = p4                                 // in dB, where 96 is full scale
  freq:i = cpspch(p5)
  maxIndex:i = level / 20                      // 0 to 5
  indexAttack:i = 1 / (maxIndex + 1)           // louder is faster

  env:k = linen(ampdbfs(level - 96), 0.1, p3, 0.1)
  index:k = linen(maxIndex, indexAttack, p3, 0.1)
  outall(foscil(env, freq, 1, 1, index, Sine))
endin
</CsInstruments>
<CsScore>
//ins  strt  dur  dB  pch
i 606  0     1    80  8.00
i 606  +     .    <   .
i 606  +     .    <   .
i 606  +     .    <   .
i 606  +     .    <   .
i 606  +     .    <   .
i 606  +     .    <   .
i 606  +     .    <   .
i 606  +     .    <   .
i 606  +     .    90  .
</CsScore>
</CsoundSynthesizer>
