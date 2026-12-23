<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// 109-modern.csd - P-Field Buzz
// from Introduction to Sound Design in Csound by Dr. Richard Boulanger
// The Csound Book, Chapter 1 - MODERN STYLE (Csound 7)

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables, built once when the orchestra is loaded
Sine@global:i       = ftgen(1, 0, 4096, 10, 1)

instr 109
  amp:i       = p4
  freq:i      = p5
  harmonics:i = p6
  wave:i      = p7

  sig:a = buzz(amp, freq, harmonics, wave)
  outall(sig)
endin

</CsInstruments>
<CsScore>
//ins  strt  dur  amp   frq    #harm  wave
i 109  0     1    0.3   440    10     1
i 109  1.5   1    0.6   220    20     1
i 109  3     3    0.3   110    30     1
i 109  3.5   2.5  0.3   130.8  5      1
i 109  4     2    0.15  311.1  9      1
i 109  4.5   1.5  0.18  440    2      1

</CsScore>
</CsoundSynthesizer>
