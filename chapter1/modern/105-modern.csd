<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// 105-modern.csd - Simple Granular
// from Introduction to Sound Design in Csound by Dr. Richard Boulanger
// The Csound Book, Chapter 1 - MODERN STYLE (Csound 7)

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables, built once when the orchestra is loaded
Sine@global:i       = ftgen(1, 0, 4096, 10, 1)
Hanning@global:i    = ftgen(3, 0, 4097, 20, 2, 1)

instr 105
  sig:a = grain(0.15, 440, 55, 0.15, 10, 0.05, Sine, Hanning, 1)
  outall(sig)
endin

</CsInstruments>
<CsScore>
//ins  strt  dur
i 105  0     3

</CsScore>
</CsoundSynthesizer>
