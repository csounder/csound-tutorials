<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// mdm-transpose-three-modern.csd: Four Oscillators on Two Wheels
// Gabriel Maldonado. From The Csound Catalog: Dr.B's Models: MIDI. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 512, 10, 1)  // SINE TABLE
Tab2@global:i = ftgen(2, 0, 513, 7, 0.0625, 256, 1, 256, 16)

instr 1

  freq:i = cpsmidinn(p4)
  amp:i = 0.0854 * p5 / 127
  oct:i = 16                              // 4 octaves transposition factor
  oneup3:i = 1 / 3
  twoup3:i = 2 / 3

  fratio:k = midic14:k(1, 2, 1 / oct - 1, oct - 1, 2) // mod.wheel controls msb and
  // breath con. controls lsb
  // tranposition range: -4 up to +4 octaves
  freq1:i = freq                          // base freq
  freq2:k = freq * (1 + fratio * oneup3)  // freq transposed 1/3 of kfratio
  freq3:k = freq * (1 + fratio * twoup3)  // freq transposed 2/3 of kfratio
  freq4:k = freq * (1 + fratio)           // freq transposed 3/3 of kfratio
  a1:a = oscili:a(amp, freq1, 1)          // 1st oscil with base freq
  a2:a = oscili:a(amp, freq2, 1)          // 2nd oscil is transposed 1/3 of kratio
  a3:a = oscili:a(amp, freq3, 1)          // 3rd oscil is transposed 2/3 of kratio
  a4:a = oscili:a(amp, freq4, 1)          // 4th oscil is transposed by kfratio amount
  outall a1 + a2 + a3 + a4

endin
</CsInstruments>
<CsScore>
// Simple use of midic14 controlling oscili frequency
// Use table indexing for best covering of slider-center range

//  table indexed by midic14 from 1/16    to   1    to   16

// a phrase for the keyboard: p4 = MIDI key, p5 = velocity
i 1 0   0.66 48 100
i 1 0.6 0.66 55 80
i 1 1.2 0.66 60 90
i 1 1.8 0.66 63 85
i 1 2.4 0.66 67 95
i 1 3   0.66 72 110
i 1 3.6 0.66 70 90
i 1 4.2 1.32 67 80
i 1 5.4 3    48 85
i 1 5.4 3    60 85
i 1 5.4 3    63 85
i 1 5.4 3    67 85
e
</CsScore>
</CsoundSynthesizer>
