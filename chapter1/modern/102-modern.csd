<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// 102-modern.csd - Simple FM
// from Introduction to Sound Design in Csound by Dr. Richard Boulanger
// The Csound Book, Chapter 1 - MODERN STYLE (Csound 7)

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables, built once when the orchestra is loaded
Sine@global:i       = ftgen(1, 0, 4096, 10, 1)

instr 102
  sig:a = foscili(0.3, 440, 1, 2, 3, Sine)      // carrier 1, modulator 2, index 3
  outall(sig)
endin

</CsInstruments>
<CsScore>
//ins  strt  dur
i 102  0     3

</CsScore>
</CsoundSynthesizer>
