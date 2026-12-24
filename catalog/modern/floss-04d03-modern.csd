<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// floss-04d03-modern.csd: When Vibrato Turns into Timbre
// Alex Hofmann. From The Csound Catalog: Csound FLOSS Manual. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 1024, 10, 1)  // Sine wave for table 1

// written by Alex Hofmann (Mar. 2011

instr 1
  Raise:a = linseg:a(2, 10, 100)  // increase modulation from 2Hz to 100Hz
  Mod:a = poscil:a(10, Raise, 1)
  Car:a = poscil:a(0.3, 440 + Mod, 1)
  outs Car * 2.8, Car * 2.8
endin
</CsInstruments>
<CsScore>
i 1 0 12
</CsScore>
</CsoundSynthesizer>
