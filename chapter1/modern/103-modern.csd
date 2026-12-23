<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// 103-modern.csd - Simple Buzz
// from Introduction to Sound Design in Csound by Dr. Richard Boulanger
// The Csound Book, Chapter 1 - MODERN STYLE (Csound 7)

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables, built once when the orchestra is loaded
Sine@global:i       = ftgen(1, 0, 4096, 10, 1)

instr 103
  sig:a = buzz(0.3, 440, 10, Sine)              // 10 harmonics
  outall(sig)
endin

</CsInstruments>
<CsScore>
//ins  strt  dur
i 103  0     3

</CsScore>
</CsoundSynthesizer>
