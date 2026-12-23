<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// 101-modern.csd - Simple Oscil
// from Introduction to Sound Design in Csound by Dr. Richard Boulanger
// The Csound Book, Chapter 1 - MODERN STYLE (Csound 7)

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

instr 101
  sig:a = poscil(0.3, 440)
  outall(sig)
endin

</CsInstruments>
<CsScore>
//ins  strt  dur
i 101  0     3

</CsScore>
</CsoundSynthesizer>
