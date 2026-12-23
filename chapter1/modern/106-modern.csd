<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// 106-modern.csd - Simple Wavetable
// from Introduction to Sound Design in Csound by Dr. Richard Boulanger
// The Csound Book, Chapter 1 - MODERN STYLE (Csound 7)

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables, built once when the orchestra is loaded
Sing@global:i       = ftgen(4, 0, 0, 1, "sing.aif", 0, 0, 0)

instr 106
  sig:a = loscil:a(0.3, 440, Sing, 440)         // the sample was sung at A440
  outall(sig)
endin

</CsInstruments>
<CsScore>
//ins  strt  dur
i 106  0     2.3

</CsScore>
</CsoundSynthesizer>
