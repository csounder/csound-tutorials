<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// book-fm_example-modern.csd: FM Science Fiction Voice
// Erik Spjut. From The Csound Catalog: Csound Book Authors. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 4096, 10, 1)  // SINE TABLE

instr 11                                   // FM sci-fi voice example
  a1:a = soundin("hamlet.aif")
  a1 = a1 * 32768
  a3:a = line:a(0, p3, 0.4)                // modulation index
  a2:a = oscil:a(10000, 256 - a3 * a1, 1)  // modulate
  outall a2 / 11703
endin
</CsInstruments>
<CsScore>
i 11 0 22
</CsScore>
</CsoundSynthesizer>
