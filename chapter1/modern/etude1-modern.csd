<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// etude1-modern.csd - A Six Instrument Orchestra
// from Introduction to Sound Design in Csound by Dr. Richard Boulanger
// The Csound Book, Chapter 1 - MODERN STYLE (Csound 7)

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables, built once when the orchestra is loaded
Sine@global:i       = ftgen(1, 0, 4096, 10, 1)
Saw@global:i        = ftgen(2, 0, 4096, 10, 1, .5, .333, .25, .2, .166, .142, .125, .111, .1, .09, .083, .076, .071, .066, .062)
Hanning@global:i    = ftgen(3, 0, 4097, 20, 2, 1)
Sing@global:i       = ftgen(4, 0, 0, 1, "sing.aif", 0, 0, 0)

instr 101
  sig:a = poscil(0.3, 440)
  outall(sig)
endin

instr 102
  sig:a = foscili(0.3, 440, 1, 2, 3, Sine)      // carrier 1, modulator 2, index 3
  outall(sig)
endin

instr 103
  sig:a = buzz(0.3, 440, 10, Sine)              // 10 harmonics
  outall(sig)
endin

instr 104
  sig:a = pluck(0.3, 440, 440, Saw, 1)
  outall(sig)
endin

instr 105
  sig:a = grain(0.15, 440, 55, 0.15, 10, 0.05, Sine, Hanning, 1)
  outall(sig)
endin

instr 106
  sig:a = loscil:a(0.3, 440, Sing, 440)         // the sample was sung at A440
  outall(sig)
endin

</CsInstruments>
<CsScore>
// instr 101: Simple Oscil
//ins  strt  dur
i 101  0     3

// instr 102: Simple FM
//ins  strt  dur
i 102  4     3

// instr 103: Simple Buzz
//ins  strt  dur
i 103  8     3

// instr 104: Simple Waveguide
//ins  strt  dur
i 104  12    3

// instr 105: Simple Granular
//ins  strt  dur
i 105  16    3

// instr 106: Simple Wavetable
//ins  strt  dur
i 106  20    2.3

</CsScore>
</CsoundSynthesizer>
