<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// floss-04c02-modern.csd: From Ring to Amplitude Modulation
// Alex Hofmann. From The Csound Catalog: Csound FLOSS Manual. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 1024, 10, 1)

// written by Alex Hofmann (Mar. 2011)

instr 1
  Offset:a = linseg:a(0, 1, 0, 5, 0.6, 3, 0)
  Sine1:a = poscil:a(0.3, 40, 1)
  Sine2:a = poscil:a(0.3, 440, 1)
  outall ((Sine1 + Offset) * Sine2) * 3.2
endin
</CsInstruments>
<CsScore>
i 1 0 10
e
</CsScore>
</CsoundSynthesizer>
