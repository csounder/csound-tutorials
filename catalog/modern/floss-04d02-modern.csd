<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// floss-04d02-modern.csd: Ninety Hertz of Vibrato
// Alex Hofmann. From The Csound Catalog: Csound FLOSS Manual. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 1024, 10, 1)  // Sine wave for table 1

// written by Alex Hofmann (Mar. 2011)

instr 1
  Mod:a = poscil:a(90, 5, 1)  // modulate 90Hz ->vibrato from 350 to 530 hz
  Car:a = poscil:a(0.3, 440 + Mod, 1)
  outs Car * 2.8, Car * 2.8
endin
</CsInstruments>
<CsScore>
i 1 0 2
</CsScore>
</CsoundSynthesizer>
