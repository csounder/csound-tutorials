<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// 104-modern.csd - Simple Waveguide
// from Introduction to Sound Design in Csound by Dr. Richard Boulanger
// The Csound Book, Chapter 1 - MODERN STYLE (Csound 7)

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables, built once when the orchestra is loaded
Saw@global:i        = ftgen(2, 0, 4096, 10, 1, .5, .333, .25, .2, .166, .142, .125, .111, .1, .09, .083, .076, .071, .066, .062)

instr 104
  sig:a = pluck(0.3, 440, 440, Saw, 1)
  outall(sig)
endin

</CsInstruments>
<CsScore>
//ins  strt  dur
i 104  0     3

</CsScore>
</CsoundSynthesizer>
